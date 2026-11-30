#!/usr/bin/env python3
"""Claude Code hooks for the game-restoration project (Space Corsair, Blastron, Global Assault).

Usage (from settings.json):  python3 sc_hooks.py <mode>
  pre-bash   PreToolUse on Bash: rule guards + trims noisy build/diff output
  pre-read   PreToolUse on Read: blocks binaries and whole reads of huge files
  pre-mcp    PreToolUse on GitHub MCP tools: no writes to GitHub Releases or the `releases` branch
  pre-agent  PreToolUse on Agent/Task: every subagent names its model
  stop       Stop: once-per-session reminders (two-agent check on big code changes; long threads)
  start      SessionStart: a few lines of rules

Fails open: any internal error lets the tool call run unchanged.
Bypass for the soft guards: put SC_HOOK_OK=1 in the command (key and Downloads guards cannot be bypassed).
"""
import hashlib, json, os, re, shlex, subprocess, sys, time

AUDITS = os.environ.get("SC_HOOK_AUDITS", "/mnt/project-files/audits")  # env override: tests only
BIG_READ_BYTES = 256 * 1024
BIN_EXT = {".apk", ".aab", ".obb", ".dex", ".jar", ".class", ".so", ".arsc", ".p12", ".jks",
           ".keystore", ".zip", ".gz", ".tgz", ".tar", ".7z", ".rar", ".bin", ".dll", ".exe",
           ".mp4", ".mkv", ".webm", ".mp3", ".ogg", ".wav", ".unity3d", ".assets", ".bundle"}
VIEWABLE_EXT = {".png", ".jpg", ".jpeg", ".gif", ".webp", ".pdf", ".ipynb"}
KEY_RE = re.compile(r"(\.p12|\.jks|\.keystore|\.key)$|(^|/)keys/|(key|priv)[^/]*\.pem$", re.I)  # work/cert.pem is public
NOISY_RE = re.compile(r"^(?:bash\s+(?:\./)?build\.sh|\./build\.sh|\./gradlew|apktool\s|"
                      r"java\s+-jar\s+tools/[\w./-]*(?:apktool|smali|baksmali|uber-apk-signer|dex2jar)[\w.-]*\.jar|"
                      r"jadx\s|adb\s+(?:logcat\s+-d|install)|dotnet\s+(?:build|publish))")
# Commands rewritten (and auto-allowed) must be one plain command: optional `cd <path> &&`, optional plain
# MODVER_NAME/DEV_KEY_FILE prefixes, then only safe characters: no $ ` ; | & < > # quotes, newlines or "..".
UNSAFE_ARG_RE = re.compile(r"\.\.|--init-script|\s-I\b|javaagent|--settings-file|--output|--ext-diff")
SAFE_CMD_RE = re.compile(r"^(?:cd\s+[\w./~-]+\s+&&\s+)?(?:(?:MODVER_NAME|DEV_KEY_FILE)=[\w./:,-]*\s+)*"
                         r"([\w./:=,@+~^ -]+)$")
GIT_OPTS = r"\bgit\s+(?:(?:-C|-c)\s+\S+\s+|--?[\w-]+(?:=\S+)?\s+)*"
COMMIT_RE = re.compile(GIT_OPTS + r"commit\b")
PUSH_RE = re.compile(GIT_OPTS + r"push\b")
BYPASS_RE = re.compile(r"^\s*(?:cd\s+\S+\s*&&\s*)?SC_HOOK_OK=1\s")
DOWNLOADS = r"(?:Users[\\/][^\\/\s]+|home/[^/\s]+|root|~|\$HOME|\$\{HOME\}|mnt)[\\/]+Downloads\b"
DEL_VERB = r"(?:\b(?:rm|rmdir|del|erase|rd|unlink|shred|mv|move)\b|Remove-Item|rmtree|os\.remove|-delete\b)"
DEL_RE = re.compile(r"(?:\b(?:rm|rmdir|del|erase|rd|unlink|shred|mv|move)\b|Remove-Item|rmtree|os\.remove)[^;&|\n]*" + DOWNLOADS
                    + r"|\bfind\b[^;&|\n]*" + DOWNLOADS + r"[^;&|\n]*-delete"
                    + r"|\b(?:cd|pushd|Set-Location)\s+[\"']?" + DOWNLOADS + r".*" + DEL_VERB, re.I | re.S)
# Inline scripts that rewrite files (the Edit tool is safer: no quoting breakage, no wiped files).
SCRIPT_EDIT_RE = re.compile(r"\bsed\s+(?:-[a-zA-Z]*\s+)*-[a-zA-Z]*i|\bperl\s+-[a-zA-Z]*i|"
                            r"\bpython3?\s+(?:-I\s+)?(?:-c\b|-\s*<<)[\s\S]*(?:\.write\(|write_text\(|open\([^)]*['\"][wa]['\"])")
DIFF_RE = re.compile(r"^git\s+(?:-C\s+\S+\s+)?(?:diff|show|log\s+.*-p)\b")


def out(obj):
    print(json.dumps(obj))
    sys.exit(0)


def deny(reason):
    out({"hookSpecificOutput": {"hookEventName": "PreToolUse", "permissionDecision": "deny",
                                "permissionDecisionReason": "[project hook] " + reason}})


def git(args, cwd):
    try:
        r = subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True, timeout=10)
        return r.stdout if r.returncode == 0 else ""
    except Exception:
        return ""


def repo_dir(cmd, cwd):
    m = re.match(r"\s*cd\s+(\"[^\"]+\"|'[^']+'|\S+)\s*&&", cmd) or re.search(r"git\s+-C\s+(\S+)", cmd)
    d = cwd
    if m:
        d = os.path.join(cwd, os.path.expanduser(m.group(1).strip("\"'")))
    top = git(["rev-parse", "--show-toplevel"], d).strip()
    return top or None


def segments(cmd):
    """Each simple command, without leading env assignments and wrappers (bash/sh/python/exec/env/npx).
    Heredoc bodies and quoted strings are blanked first, so commit messages and file text never count."""
    cmd = re.sub(r"<<-?\s*['\"]?(\w+)['\"]?[^\n]*\n[\s\S]*?\n\s*\1\s*(?=\n|$)", "<<H", cmd)
    cmd = re.sub(r"'[^']*'|\"(?:[^\"\\]|\\.)*\"", "Q", cmd)
    for seg in re.split(r"&&|\|\||[;|\n(){}]", cmd):
        seg = seg.strip()
        while True:
            n = re.sub(r"^(?:[A-Za-z_]\w*=\S*\s+|(?:exec|env|command|time|nohup|npx|sudo|bash|sh|python3?|then|do|else)\s+(?:-[A-Za-z]+\s+)*|timeout\s+\S+\s+)", "", seg)
            if n == seg:
                break
            seg = n
        if seg:
            yield seg


def lossy_webp(path):
    """True if the WebP file has a lossy 'VP8 ' bitstream chunk (walks RIFF chunks, not a byte search)."""
    with open(path, "rb") as fh:
        d = fh.read()
    if d[:4] != b"RIFF" or d[8:12] != b"WEBP":
        return False
    i = 12
    while i + 8 <= len(d):
        tag, size = d[i:i + 4], int.from_bytes(d[i + 4:i + 8], "little")
        if tag == b"VP8 ":
            return True
        i += 8 + size + (size & 1)
    return False


def simple_body(cmd):
    """The command body if cmd is one plain command (see SAFE_CMD_RE), else None."""
    if UNSAFE_ARG_RE.search(cmd):
        return None
    m = SAFE_CMD_RE.match(cmd.strip())
    return m.group(1).strip() if m else None


def cmd_dir(cmd, cwd):
    """The directory the command runs in after a leading `cd <dir> &&`."""
    m = re.match(r"\s*cd\s+(\"[^\"]+\"|'[^']+'|\S+)\s*&&", cmd)
    return os.path.join(cwd, os.path.expanduser(m.group(1).strip("\"'"))) if m else cwd


def _sha256(read):
    h = hashlib.sha256()
    for b in iter(lambda: read(1 << 20), b""):
        h.update(b)
    return h.hexdigest()


def sha256_file(path):
    with open(path, "rb") as fh:
        return _sha256(fh.read)


def sha256_blob(top, spec):
    """SHA-256 of a file in a commit (`<commit>:<path>`), or None if it is not there."""
    try:
        p = subprocess.Popen(["git", "cat-file", "blob", spec], cwd=top, stdout=subprocess.PIPE,
                             stderr=subprocess.DEVNULL)
        sha = _sha256(p.stdout.read)
        return sha if p.wait(timeout=15) == 0 else None
    except Exception:
        return None


def release_audit_problem(ver, sha):
    """Why the audits do not cover release `ver` (None when they do). Owner 2026-11-21: one directive audit per
    release covering everything in it, plus the final pre-release two-agent check. Audit 2026-11-30: files merely
    named for the version passed even when stale, so the directive audit must name the SHA-256 of the exact APK
    being published. `-test` versions are owner test pre-releases (not the latest release) and need none of it."""
    if "-test" in ver.lower():
        return None
    if not os.path.isdir(AUDITS):
        return "%s is not reachable, so the audits for release %s cannot be checked." % (AUDITS, ver)
    names = os.listdir(AUDITS)

    def files(kind):  # <ver>-<kind> or <ver>-<anything>-<kind>; <ver>-test* files belong to test builds
        found = []
        for n in names:
            if not n.lower().startswith(ver.lower() + "-"):
                continue
            rest = n[len(ver) + 1:].lower()
            if not rest.startswith("test") and (rest == kind or rest.endswith("-" + kind)):
                found.append(n)
        return found

    missing = []
    if not files("changes.md"):
        missing.append("%s-*changes.md listing everything in the release" % ver)
    if not files("two-agent-check.md"):
        missing.append("%s-*two-agent-check.md from the final pre-release two-agent check" % ver)
    audits = files("directive-audit.md")
    if not audits:
        missing.append("%s-*directive-audit.md, the once-per-release directive audit" % ver)
    elif not sha:
        missing.append("a readable APK, so its SHA-256 can be matched against %s" % ", ".join(audits))
    elif not any(sha in open(os.path.join(AUDITS, n), errors="replace").read().lower() for n in audits):
        missing.append("the APK's SHA-256 %s written in %s (the audit must be done on this exact APK; an older "
                       "audit for the same version does not count)" % (sha, " or ".join(sorted(audits))))
    if not missing:
        return None
    return ("Release %s is not covered by its audits. Missing in %s: %s. No bypass: do the audit, then publish."
            % (ver, AUDITS, "; ".join(missing)))


PUSH_OPT_ARG = {"-o", "--push-option", "--repo", "--receive-pack", "--exec"}


def push_sources(seg, top):
    """What a `git push` segment sends to branch `releases`: a list of source refs (None = deletes the branch)."""
    a = seg.split()
    try:
        i = a.index("push")
    except ValueError:
        return []
    opts, pos, skip = [], [], False
    for x in a[i + 1:]:
        if skip:
            skip = False
        elif x.startswith("-"):
            opts.append(x.split("=")[0])
            skip = x in PUSH_OPT_ARG
        else:
            pos.append(x)
    cur = git(["symbolic-ref", "--short", "-q", "HEAD"], top).strip()
    srcs = []
    if set(opts) & {"--all", "--branches", "--mirror"} \
            and git(["rev-parse", "--verify", "-q", "refs/heads/releases"], top).strip():
        srcs.append("refs/heads/releases")
    refspecs = pos[1:]
    if not pos[1:] and not srcs and cur == "releases":
        srcs.append("HEAD")
    deleting = bool(set(opts) & {"-d", "--delete"})
    for r in refspecs:
        r = r.lstrip("+")
        src, dst = r.split(":", 1) if ":" in r else (r, r)
        dst = re.sub(r"^refs/heads/", "", dst)
        if dst in ("HEAD", "@"):
            dst = cur
        if dst == "releases":
            srcs.append(None if deleting or not src else src)
    return srcs


def check_publish(top, src, bypass):
    """Pushing `src` to `releases`: a release/VERSION change publishes a GitHub Release (and the APK becomes the
    latest download), so it needs the exact version's audits (no bypass) and the owner's word."""
    if src is None:
        if not bypass:
            deny("Deleting the `releases` branch removes every published APK link: owner's word first. If given, "
                 "rerun with SC_HOOK_OK=1 in front.")
        return
    commit = git(["rev-parse", "--verify", "-q", src + "^{commit}"], top).strip()
    if not commit:
        deny("Cannot resolve %s in %s to check what this push to `releases` publishes." % (src, top))
    if subprocess.run(["git", "cat-file", "-e", commit + ":.github/workflows/release.yml"], cwd=top,
                      capture_output=True).returncode != 0:
        return  # not the release branch layout of this project (no release workflow in it)
    base = git(["rev-parse", "--verify", "-q", "refs/remotes/origin/releases"], top).strip()
    if base == commit:
        return
    changed = git(["diff", "--name-only", base, commit], top).split() if base else None
    ver_changed = changed is None or "release/VERSION" in changed
    if not ver_changed:
        if any(f.startswith("release/") for f in changed):
            if not bypass:
                deny("This push changes release/ on `releases`, which re-runs the release workflow and republishes "
                     "the current version. Owner's word first; if given, rerun with SC_HOOK_OK=1 in front.")
        elif not bypass:
            deny("Pushing to `releases` without a release/VERSION change: the workflow will not publish. Bump "
                 "release/VERSION, or rerun with SC_HOOK_OK=1 if no release is intended.")
        return
    ver = git(["show", commit + ":release/VERSION"], top).strip()
    if not re.match(r"^[A-Za-z0-9._-]+$", ver):
        deny("release/VERSION in %s is missing or malformed (%r)." % (src, ver[:40]))
    sha = sha256_blob(top, "%s:apk/space-corsair-mod-signed-%s.apk" % (commit, ver))
    if sha is None:
        deny("This push publishes %s but %s has no apk/space-corsair-mod-signed-%s.apk (the workflow would fail). "
             "Run scripts/release.sh first." % (ver, src, ver))
    prob = release_audit_problem(ver, sha)
    if prob:
        deny(prob)
    if bypass:
        return
    if changed is not None and "-test" not in ver.lower() and "updates/spec-stable.json" not in changed \
            and git(["ls-tree", "--name-only", base, "updates/spec-stable.json"], top).strip():
        deny("New release without an update-channel bump: raise seq and set apk in updates/spec-stable.json "
             "(tools/updates/manifest_sign.py). Rerun with SC_HOOK_OK=1 if this release skips the channel.")
    deny("This push publishes GitHub Release %s. Releases need the owner's word in this thread. If given, rerun "
         "with SC_HOOK_OK=1 in front." % ver)


GH_API_WRITE_RE = re.compile(r"(?:-X|--method)[\s=]*['\"]?(?:POST|PUT|PATCH|DELETE)\b|"
                             r"\s(?:-f|-F|--field|--raw-field|--input)(?:\s|=)", re.I)
GH_API_RELEASE_RE = re.compile(r"/releases(?:[/?'\"\s]|$)|refs/heads/releases\b|contents/release/|"
                               r"/merges\b[\s\S]*\bbase=['\"]?releases\b|/contents/[\s\S]*\bbranch=['\"]?releases\b|"
                               r"/branches/releases\b", re.I)


def publish_guards(cmd, cwd, segs, bypass):
    """Every path that publishes a Space Corsair release besides release.sh (which is checked above)."""
    # git push to `releases` (current branch, refspec, HEAD:releases, --all/--mirror) from any repo or worktree.
    d = cwd
    for seg in segs:
        m = re.match(r"cd\s+(\S+)$", seg)
        if m:  # quoted dirs are blanked by segments(); fall back to the leading `cd "<dir>" &&`
            d = os.path.join(d, os.path.expanduser(m.group(1))) if m.group(1) != "Q" else cmd_dir(cmd, cwd)
            continue
        if not PUSH_RE.match(seg):
            continue
        mc = re.search(r"\bgit\s+(?:-c\s+\S+\s+)*-C\s+(\S+)", seg)
        top = git(["rev-parse", "--show-toplevel"], os.path.join(d, os.path.expanduser(mc.group(1))) if mc else d).strip()
        if top:
            for src in push_sources(seg, top):
                check_publish(top, src, bypass)
    # gh porcelain and raw API calls cannot be checked against the audits: they are not a way to publish.
    for seg in segs:
        if re.match(r"gh\s+release\s+(?:create|edit|delete|delete-asset|upload)\b", seg):
            deny("GitHub Releases are published only by pushing a release/VERSION bump to `releases` (that push is "
                 "audit-checked). `gh release` cannot be checked, so it is blocked; the owner can edit releases on "
                 "GitHub.")
        if re.match(r"gh\s+workflow\s+run\s+release\b", seg) and not bypass:
            deny("Running the release workflow republishes the version in release/VERSION on `releases`. Owner's "
                 "word first; if given, rerun with SC_HOOK_OK=1 in front.")
    for m in re.finditer(r"\bgh\s+api\b([^;&|\n]*)", cmd):
        s = m.group(1)
        if not GH_API_WRITE_RE.search(s) or not re.search(r"docker-android|\{repo\}", s, re.I):
            continue
        w = re.search(r"actions/workflows/([^/\s'\"]+)/dispatches", s)
        if w:
            if re.match(r"release(?:\.ya?ml)?$", w.group(1)):
                if not bypass:
                    deny("Dispatching the release workflow republishes the version in release/VERSION on `releases`. "
                         "Owner's word first; if given, rerun with SC_HOOK_OK=1 in front.")
            elif re.match(r"\d+$", w.group(1)):
                deny("Name the workflow file (e.g. netgame.yml) instead of its numeric id, so the release workflow "
                     "can be told apart.")
            continue
        if GH_API_RELEASE_RE.search(s):
            deny("This API call writes GitHub Releases, the `releases` branch or release/ files directly, which "
                 "skips the audit check. Publish only by pushing a release/VERSION bump to `releases` (or "
                 "scripts/release.sh); the owner can edit releases on GitHub.")


def pre_mcp(data):
    """GitHub MCP tools: no writes to the `releases` branch or to GitHub Releases (they skip the audit check)."""
    name = (data.get("tool_name") or "").lower()
    ti = data.get("tool_input") or {}
    short = name.rsplit("__", 1)[-1]
    if "github" not in name or re.match(r"(?:get|list|search)_", short):
        return
    if ti.get("repo") and "docker-android" not in str(ti.get("repo")).lower():
        return
    vals = {k: str(v) for k, v in ti.items() if k in ("branch", "base", "ref", "head", "target_commitish")}
    if "release" in short or any(re.sub(r"^refs/heads/", "", v) == "releases" for v in vals.values()):
        deny("GitHub tools may not write GitHub Releases or the `releases` branch: that skips the release audit "
             "check. Publish only by pushing a release/VERSION bump to `releases` with git (audit-checked).")


def pre_agent(data):
    """Owner policy 2026-11-21: every subagent names its model (hooks cannot choose a thread's own model)."""
    ti = data.get("tool_input") or {}
    if ti.get("model") or ti.get("subagent_type") == "fork":
        return
    deny("Pass `model` to every subagent (owner policy): opus for coding/debugging, sonnet for docs, audits, "
         "prompts, packaging and verification, haiku for lookups and simple searches. Retry with model set.")


def pre_bash(data):
    cmd = (data.get("tool_input") or {}).get("command", "") or ""
    cwd = data.get("cwd") or os.getcwd()
    bypass = bool(BYPASS_RE.search(cmd))

    # 1. Owner's Downloads folder: never delete there (no bypass).
    if DEL_RE.search(cmd):
        deny("Owner rule: nothing is deleted or moved out of the owner's Downloads folder. Copy instead, or ask the owner.")

    # 1b. Keys never staged (no bypass).
    for m in re.finditer(r"\bgit\s+add\b([^;&|\n]*)", cmd):
        bad = [a.strip("\"'") for a in m.group(1).split() if KEY_RE.search(a.strip("\"'"))]
        if bad:
            deny("Signing keys/credentials never go into git: " + ", ".join(bad[:5]) + ".")
    # 1c. Smali patch scripts are applied once (work/HOOKS_APPLIED.txt); never re-run one (no bypass).
    segs = list(segments(cmd))
    for m in (re.match(r"(?:\S*/)?(hooks\w*)\.py\b", g) for g in segs):
        if not m:
            continue
        top0 = repo_dir(cmd, cwd) or git(["rev-parse", "--show-toplevel"], cwd).strip()
        applied = os.path.join(top0 or cwd, "work", "HOOKS_APPLIED.txt")
        if os.path.isfile(applied) and re.search(r"^" + re.escape(m.group(1)) + r"\s+applied", open(applied).read(), re.M):
            deny("%s is already applied (work/HOOKS_APPLIED.txt). Never run a smali patch twice; write a new "
                 "hooksNN script, run it once, log it." % m.group(1))
    # 1d. Never publish the DEV build (no bypass); releases and production deploys need the owner's word.
    rel = [g for g in segs if re.match(r"(?:\S*/)?release\.sh\b", g)]
    for g in rel:
        a = g.split()
        if len(a) > 2 and re.search(r"(^|[-_.])dev([-_.]|$)|/private/", a[2], re.I):
            deny("Never publish the DEV APK. Release the public build.")
    calls = []  # (version, apk) of each release.sh call; quotes kept so a quoted APK path still resolves
    for m in re.finditer(r"release\.sh\s+([^;&|\n]*)", cmd) if rel else ():
        try:
            a = shlex.split(m.group(1))
        except ValueError:
            a = m.group(1).split()
        if a and re.match(r"[vV]?\d", a[0]):
            calls.append(a)
    if rel and not calls:
        deny("Could not read the version and APK of this release.sh call, so its audits cannot be checked. Run it "
             "as `scripts/release.sh v<ver> <apk> \"<notes>\"` on its own.")
    for a in calls:  # Owner 2026-11-21 + audit 2026-11-30: audits for this exact version and APK (no bypass).
        ver = a[0] if a[0][:1] in ("v", "V") else "v" + a[0]
        apk = os.path.join(cmd_dir(cmd, cwd), os.path.expanduser(a[1])) if len(a) > 1 else ""
        try:
            sha = sha256_file(apk)
        except OSError:
            sha = None
        prob = release_audit_problem(ver, sha)
        if prob:
            deny(prob)
    if rel and not bypass:
        deny("Releases need the owner's word in this thread. If given, rerun with SC_HOOK_OK=1 in front.")
    # 1e. Every other way to publish (owner audit 2026-11-30: v44/v45 went out by pushing `releases` directly).
    publish_guards(cmd, cwd, segs, bypass)
    if not bypass and any(re.match(r"wrangler\s+(?:deploy|publish)\b|npm\s+run\s+deploy\b", g) for g in segs):
        deny("Deploying the rendezvous service changes production: owner's word first. If given, rerun with "
             "SC_HOOK_OK=1 in front.")
    is_commit = COMMIT_RE.search(cmd)
    is_push = PUSH_RE.search(cmd)
    if is_commit or is_push:
        top = repo_dir(cmd, cwd) or git(["rev-parse", "--show-toplevel"], cwd).strip()
        if top:
            files = set()
            if is_commit:
                files |= set(git(["diff", "--cached", "--name-only"], top).split())
                if re.search(r"commit\b[^\n;&|]*\s(-[a-zA-Z]*a|--all)\b", cmd):
                    files |= set(git(["diff", "--name-only"], top).split())
                if re.search(r"\bgit\s+add\b", cmd):  # staged later in the same command: count every change
                    files |= {l[3:].split(" -> ")[-1] for l in git(["status", "--porcelain", "-uall"], top).splitlines()}
            if is_push:
                files |= set(git(["log", "--name-only", "--format=", "HEAD", "--not", "--remotes"], top).split())
            # 2. Signing keys never go into git (no bypass). Modified tracked keys count too (pathspec commits).
            worktree = set(git(["diff", "--name-only"], top).split()) if is_commit else set()
            keys = sorted(f for f in files | worktree if KEY_RE.search(f))
            if keys:
                deny("Signing keys/credentials never go into git: " + ", ".join(keys[:5]) +
                     ". Unstage them (git rm --cached) and keep them in /mnt/project-files/*/keys/.")
            # 3b. Shipped art is lossless WebP only (no bypass).
            lossy = []
            for f in files:
                if f.startswith("work/modart") and f.lower().endswith(".webp") and os.path.isfile(os.path.join(top, f)):
                    if lossy_webp(os.path.join(top, f)):
                        lossy.append(f)
            if lossy:
                deny("Lossy WebP in shipped art: %s. Art is lossless only (scripts/losslessify.py on the "
                     "original, never re-encode a lossy file)." % ", ".join(sorted(lossy)[:5]))

    if bypass:
        return
    # 4b. Soft rule: edit source files with the Edit tool, not inline sed/perl/python rewrites.
    if SCRIPT_EDIT_RE.search(cmd):
        deny("Edit files with the Edit tool, not inline sed -i/perl -i/python writes (they break quoting and can "
             "wipe files). For a bulk mechanical change or a generated file, rerun with SC_HOOK_OK=1 in front.")
    # 5. Token saver: noisy build/install commands -> full log to file, short summary to context.
    body = simple_body(cmd)
    if body is None:
        return
    if NOISY_RE.search(body):
        logdir = os.path.join(os.environ.get("TMPDIR", "/tmp"), "sc-hooklogs")
        log = os.path.join(logdir, time.strftime("%H%M%S") + "-%d.log" % os.getpid())
        logdir, log = shlex.quote(logdir), shlex.quote(log)
        new = ("mkdir -p %s; L=%s; { %s ; } >\"$L\" 2>&1; rc=$?; "
               "grep -niE 'error|fail|exception|fatal|warning: unresolved' \"$L\" | grep -v JAVA_TOOL | tail -n 15 | cut -c1-300; "
               "echo '--- last lines ---'; tail -n 25 \"$L\" | cut -c1-300; "
               "echo \"[project hook: output trimmed; full log $L ($(wc -l <\"$L\") lines); exit $rc]\"; exit $rc"
               % (logdir, log, cmd))
        ti = dict(data.get("tool_input") or {})
        ti["command"] = new
        out({"hookSpecificOutput": {"hookEventName": "PreToolUse", "permissionDecision": "allow",
                                    "permissionDecisionReason": "project hook: build output trimmed to a log",
                                    "updatedInput": ti}})
    # 6. Token saver: unbounded diffs are cut at 400 lines.
    if DIFF_RE.search(body) and not re.search(r"--(stat|name-only|name-status|shortstat|numstat|output|ext-diff)|\s-s\b|--oneline", body):
        new = ("set -o pipefail; %s | awk 'NR<=400{print} END{if(NR>400) print \"[project hook: cut at 400 of \" NR "
               "\" lines; use --stat, a path, or SC_HOOK_OK=1]\"}'" % cmd)
        ti = dict(data.get("tool_input") or {})
        ti["command"] = new
        out({"hookSpecificOutput": {"hookEventName": "PreToolUse", "permissionDecision": "allow",
                                    "permissionDecisionReason": "project hook: diff capped at 400 lines",
                                    "updatedInput": ti}})


def pre_read(data):
    ti = data.get("tool_input") or {}
    p = ti.get("file_path") or ""
    ext = os.path.splitext(p)[1].lower()
    if ext in BIN_EXT:
        deny("%s is binary; reading it wastes tokens. Use `unzip -l`, `file`, `aapt dump`, jadx/baksmali output, "
             "or grep the extracted sources." % os.path.basename(p))
    if ext in VIEWABLE_EXT or ti.get("limit") or ti.get("offset") or ti.get("pages"):
        return
    try:
        size = os.path.getsize(p)
    except OSError:
        return
    if size > BIG_READ_BYTES:
        deny("%s is %d KB. Grep for the symbol first, then Read with offset/limit (CLAUDE.md usage budget)."
             % (os.path.basename(p), size // 1024))


CODE_EXT = {".java", ".py", ".smali", ".js", ".mjs", ".ts", ".sh", ".cs", ".kt", ".gradle", ".c", ".cpp", ".h", ".yml", ".yaml"}
BIG_CODE_LINES = 150
LONG_TRANSCRIPT_BYTES = 3 * 1024 * 1024
LONG_ACTIVE_MIN = 90          # minutes of actual work (gaps over IDLE_GAP_MIN, e.g. waiting for the owner, not counted)
IDLE_GAP_MIN = 10
ALERTS = os.environ.get("SC_HOOK_ALERTS", "/mnt/project-files/claude-hooks/alerts")
EXEMPT_FILE = os.environ.get("SC_HOOK_EXEMPT", "/mnt/project-files/claude-hooks/long-thread-exempt.txt")  # one thread id (cmsg_...) per line
EXEMPT_THREADS = {"cmsg_01WsKU1QDf3zp22Jj9g4R6yv1VXBChnoHMyyWkoudSJMu2"}  # directive-audit thread (owner 2026-11-20)
TS_RE = re.compile(r'"timestamp"\s*:\s*"(\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d)')
MODEL_RE = re.compile(r'"model"\s*:\s*"(claude-[\w.-]+)"')
THREAD_RE = re.compile(r'thread ts=\\*"(cmsg_[A-Za-z0-9]+)')


def active_minutes(stamps):
    """Minutes of work: sum of gaps between transcript entries, leaving out idle gaps (waiting on the owner,
    a PR, a reminder)."""
    total, prev = 0.0, None
    for t in sorted(stamps):
        if prev is not None and t - prev <= IDLE_GAP_MIN * 60:
            total += t - prev
        prev = t
    return int(total // 60)


def long_thread_alert(sid, thread, minutes, mb, model, reasons):
    """Appends one line to the shared alerts file the coordinator reads for the owner's status card."""
    try:
        os.makedirs(ALERTS, exist_ok=True)
        with open(os.path.join(ALERTS, "long-threads.md"), "a") as fh:
            fh.write("- %s thread %s session %s: %s (%d active min, %d MB, model %s)\n"
                     % (time.strftime("%Y-%m-%d %H:%M UTC", time.gmtime()), thread or "-", sid, " and ".join(reasons),
                        minutes, mb, model or "?"))
    except OSError:
        pass


def stop(data):
    """Owner 2026-11-21: two-agent check only for big code changes (>=150 code lines edited this session) and the
    final pre-release check; plus a once-per-session alert when a thread (not the audit thread) runs long: by
    active time (audit 2026-11-30: size alone missed long threads) or by transcript size."""
    if data.get("stop_hook_active"):
        return
    sid = re.sub(r"[^\w-]", "", str(data.get("session_id") or ""))
    tp = data.get("transcript_path") or ""
    if not sid or not os.path.isfile(tp):
        return
    tmp = os.environ.get("TMPDIR", "/tmp")
    m_verify, m_long = os.path.join(tmp, "sc-hooks-stop-" + sid), os.path.join(tmp, "sc-hooks-long-" + sid)
    agents, code_lines, stamps, model = 0, 0, [], ""
    with open(tp, errors="replace") as f:
        head = f.read(20000)
        f.seek(0)
        for line in f:
            t = TS_RE.search(line)
            if t:
                try:
                    stamps.append(time.mktime(time.strptime(t.group(1), "%Y-%m-%dT%H:%M:%S")))
                except ValueError:
                    pass
            if '"assistant"' in line:
                mm = MODEL_RE.search(line)
                model = mm.group(1) if mm else model
            if '"tool_use"' not in line:
                continue
            try:
                msg = json.loads(line).get("message") or {}
            except ValueError:
                continue
            for b in msg.get("content") or []:
                if not isinstance(b, dict) or b.get("type") != "tool_use":
                    continue
                n, inp = b.get("name"), b.get("input") or {}
                if n in ("Agent", "Task"):
                    agents += 1
                elif n in ("Edit", "Write", "MultiEdit") and \
                        os.path.splitext(inp.get("file_path", "") or "")[1].lower() in CODE_EXT:
                    text = inp.get("new_string") or inp.get("content") or \
                        "".join(e.get("new_string", "") for e in inp.get("edits") or [] if isinstance(e, dict))
                    code_lines += text.count("\n") + 1
    if code_lines >= BIG_CODE_LINES and agents < 2 and not os.path.exists(m_verify):
        open(m_verify, "w").close()
        out({"decision": "block", "reason":
             "[project hook, once] Big code change (~%d lines edited) with %d subagent(s). Owner rule: big code "
             "changes get the two-agent check (one verifies, a second cross-checks). Do it now, or say why not."
             % (code_lines, agents)})
    if os.path.exists(m_long):
        return
    tm = THREAD_RE.search(head)
    thread = tm.group(1) if tm else ""
    exempt = set(EXEMPT_THREADS)
    try:
        exempt |= set(open(EXEMPT_FILE).read().split())
    except OSError:
        pass
    if thread in exempt or (not thread and re.search(r"directive audit|Audit each version", head, re.I)):
        return
    minutes, size = active_minutes(stamps), os.path.getsize(tp)
    reasons = []
    if minutes >= LONG_ACTIVE_MIN:
        reasons.append("%d minutes of active work" % minutes)
    if size > LONG_TRANSCRIPT_BYTES:
        reasons.append("%d MB of history re-sent every turn" % (size // 1048576))
    if not reasons:
        return
    open(m_long, "w").close()
    long_thread_alert(sid, thread, minutes, size // 1048576, model, reasons)
    out({"decision": "block", "reason":
         "[project hook, once] This thread has run long (%s). Owner rule: threads are short-lived and the owner is "
         "told when one runs long. Tell the owner now in one line: in a project thread that means "
         "mcp__hearthbot__post_message (plain text is not delivered there), elsewhere your reply. Say what is left, "
         "then finish or hand off (HANDOFF.md). Logged to %s/long-threads.md for the coordinator's status card."
         % (" and ".join(reasons), ALERTS)})


def start(data):
    model = str((data or {}).get("model") or "")
    out({"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext":
         "Project hooks enforce the mechanical rules; a blocked call says why; `SC_HOOK_OK=1 <cmd>` passes soft "
         "guards for real exceptions. Owner policy 2026-11-21: two-agent check only for big code changes and the "
         "final pre-release check; one directive audit per release, done on the exact APK (its SHA-256 in "
         "audits/<ver>-*directive-audit.md). Models: Opus 5.5 for coding; Sonnet 5.5 for "
         "docs, audits, prompts, packaging, subagent verification; Haiku 5.5 for lookups and simple searches. "
         "Subagents: pass `model` accordingly." + (" This session started on %s." % model[:60] if model else "")}})


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    try:
        data = json.load(sys.stdin)
    except Exception:
        data = {}
    try:
        {"pre-bash": pre_bash, "pre-read": pre_read, "pre-mcp": pre_mcp, "pre-agent": pre_agent, "stop": stop,
         "start": start}.get(mode, lambda d: None)(data)
    except SystemExit:
        raise
    except Exception:
        pass
    sys.exit(0)


if __name__ == "__main__":
    main()
