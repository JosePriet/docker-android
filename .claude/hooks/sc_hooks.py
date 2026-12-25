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
# Owner 2026-12-19: game-design rules (candlesan videos + decisions) must not be ignored. design-rules.md holds one
# "R<n>. ..." line per rule; session start shows them all; a commit whose added game code touches a topic is held
# once per session per rule, showing that rule.
DESIGN_RULES = os.environ.get("SC_HOOK_DESIGN", "/mnt/project-files/claude-hooks/design-rules.md")
DESIGN_CODE_EXT = (".java", ".kt", ".cs", ".py", ".js", ".ts", ".gd", ".lua", ".cpp", ".c", ".h", ".smali")
DESIGN_SKIP_RE = re.compile(r"(^|/)(tests?|dtest|codex|docs|tools|bp-refs|audits|\.claude|\.github)/|(^|/)test_", re.I)
DESIGN_TOPICS = [
    ("R1", re.compile(r"\bloot|rarit|rarety|drop_?(?:chance|rate|table)", re.I)),
    # chance checks only (random < p), not cosmetic jitter (angle = random * 2pi)
    ("R2", re.compile(r"(?:Math\.random\(\)|\.next(?:Float|Double)\(\)|Random\.value|\brandom\.random\(\))\s*<|"
                      r"<=?\s*(?:Math\.random\(\)|Random\.value)|\.nextInt\([^)]*\)\s*<|(?:crit|proc|evade|dodge)\w*\s*=.*random", re.I)),
    ("R3", re.compile(r"armou?r|resist|deflect|mitigat|penetrat", re.I)),
    ("R4", re.compile(r"\bboss|one_?shot|low_?hull|difficult|catch_?up_?xp|progression_?xp", re.I)),
    ("R5", re.compile(r"addShake|slow_?mo\b|hit_?stop|recoil|knockback|push_?in|ease_?out|fullscreen|screen_?flash", re.I)),
    ("R6", re.compile(r"hp_?bar|health_?bar|boss_?bar|damage_?num|dmg_?num|range_?arc", re.I)),
]


def design_rules():
    try:
        with open(DESIGN_RULES) as fh:
            return dict(re.findall(r"^(R\d+)\.\s+(.+)$", fh.read(), re.M))
    except OSError:
        return {}


def design_added(top, cmd):
    """Added lines of game-code files in this commit (staged; plus unstaged/untracked when -a or git add is used)."""
    def keep(path):
        return path.lower().endswith(DESIGN_CODE_EXT) and not DESIGN_SKIP_RE.search(path)
    diffs = [git(["diff", "--cached", "-U0", "--no-color", "--no-ext-diff"], top)]
    late = re.search(r"\bgit\s+add\b", cmd) or re.search(r"commit\b[^\n;&|]*\s(-[a-zA-Z]*a[a-zA-Z]*|--all)\b", cmd)
    if late:
        diffs.append(git(["diff", "-U0", "--no-color", "--no-ext-diff"], top))
    lines, cur = [], ""
    for d in diffs:
        for l in d.splitlines():
            if l.startswith("+++ "):
                cur = l[4:].rstrip("\t").strip('"')  # "a b.py<TAB>" and quoted paths
                cur = cur[2:] if cur.startswith("b/") else ""
            elif l.startswith("+") and keep(cur):
                lines.append(l[1:])
    if late and re.search(r"\bgit\s+add\b", cmd):
        for l in git(["status", "--porcelain", "-uall"], top).splitlines():
            p = l[3:]
            if l.startswith("??") and keep(p):
                try:
                    with open(os.path.join(top, p), errors="replace") as fh:
                        lines.append(fh.read(200000))
                except OSError:
                    pass
    return "\n".join(lines)


def design_guard(top, cmd, sid):
    rules = design_rules()
    added = design_added(top, cmd) if rules else ""
    if not added:
        return
    hit = [r for r, rx in DESIGN_TOPICS if r in rules and rx.search(added)]
    if not hit:
        return
    seen_dir = os.path.join(os.environ.get("TMPDIR", "/tmp"), "sc-hook-design")
    seen_f = os.path.join(seen_dir, re.sub(r"[^\w-]", "_", sid or "nosession") + ".txt")
    try:
        seen = set(open(seen_f).read().split())
    except OSError:
        seen = set()
    new = [r for r in hit if r not in seen]
    if not new:
        return
    try:
        os.makedirs(seen_dir, exist_ok=True)
        with open(seen_f, "w") as fh:
            fh.write(" ".join(sorted(seen | set(new))))
    except OSError:
        return  # cannot remember it was shown: do not hold commits forever
    deny("Owner's game-design rules apply to the game code in this commit. Check the change follows them; where "
         "it knowingly doesn't, say why in the commit message. Then rerun the same command (held once per session "
         "per rule). Full rules: %s\n" % DESIGN_RULES + "\n".join("%s. %s" % (r, rules[r]) for r in new))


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


def release_audit_problem(ver, sha, allow_test=True):
    """Why the audits do not cover release `ver` (None when they do). Owner 2026-11-21: one directive audit per
    release covering everything in it, plus the final pre-release two-agent check. Audit 2026-11-30: files merely
    named for the version passed even when stale, so the directive audit must name the SHA-256 of the exact APK
    being published. `-test` versions are owner test pre-releases (not the latest release) and need none of it."""
    if allow_test and "-test" in ver.lower():
        return None
    try:
        names = os.listdir(AUDITS)
    except OSError:
        return "%s is not reachable, so the audits for release %s cannot be checked." % (AUDITS, ver)

    def text(n):
        try:
            with open(os.path.join(AUDITS, n), errors="replace") as fh:
                return fh.read().lower()
        except OSError:
            return ""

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
    elif not any(sha in text(n) for n in audits):
        missing.append("the APK's SHA-256 %s written in %s (the audit must be done on this exact APK; an older "
                       "audit for the same version does not count)" % (sha, " or ".join(sorted(audits))))
    if not missing:
        return None
    return ("Release %s is not covered by its audits. Missing in %s: %s. No bypass: do the audit, then publish."
            % (ver, AUDITS, "; ".join(missing)))


PUSH_OPT_ARG = {"-o", "--push-option", "--repo", "--receive-pack", "--exec"}
WRAPPERS = {"exec", "env", "command", "time", "nohup", "sudo", "then", "do", "else", "if", "while", "!"}
UNRESOLVED = re.compile(r"[$`*?]")


def token_segments(cmd, depth=0):
    """Simple commands as token lists, quotes removed (shlex), heredoc bodies and # comments dropped, leading env
    assignments and wrappers stripped, redirections dropped, `bash -c '<script>'` expanded into its own commands.
    None if the command cannot be parsed."""
    cmd = re.sub(r"<<-?\s*['\"]?(\w+)['\"]?[^\n]*\n[\s\S]*?\n\s*\1\s*(?=\n|$)", "", cmd)
    try:  # newlines doubled: a comment swallows one, the other still ends the command
        lx = shlex.shlex(cmd.replace("\n", "\n\n"), posix=True, punctuation_chars=";&|()<>\n")
        lx.whitespace, lx.whitespace_split, lx.commenters = " \t\r", True, "#"
        toks = list(lx)
    except ValueError:
        return None
    segs, cur = [], []
    for t in toks + [";"]:
        if t and set(t) <= set(";&|()\n"):
            while cur and (cur[0] in WRAPPERS or re.match(r"^[A-Za-z_]\w*=", cur[0])
                           or (cur[0] == "timeout" and len(cur) > 1)):
                cur = cur[2:] if cur[0] == "timeout" else cur[1:]
            if cur:
                segs.append(cur)
            cur = []
        else:
            cur.append(t)
    expanded = []
    for s in segs:  # bash -c / sh -c '<script>': check the script's own commands
        if s[0] in ("bash", "sh") and "-c" in s[1:-1] and depth < 3:
            inner = token_segments(s[s.index("-c") + 1], depth + 1)
            if inner is None:
                return None
            expanded += inner
        else:
            expanded.append(s)
    segs = expanded
    out_ = []
    for s in segs:  # drop redirections (`> log`, `2>&1` leftovers)
        keep, skip = [], False
        for t in s:
            if skip:
                skip = False
            elif t and set(t) <= set("<>"):
                skip = True
            elif not re.match(r"^\d*$", t) or not keep or keep[-1] != "":
                keep.append(t)
        out_.append(keep)
    return out_


def git_parts(tokens):
    """(['-C' dirs], subcommand, args) of a git command, or None."""
    if not tokens or tokens[0] != "git":
        return None
    dirs, i = [], 1
    while i < len(tokens) and tokens[i].startswith("-"):
        if tokens[i] in ("-C", "-c", "--git-dir", "--work-tree", "--namespace") and i + 1 < len(tokens):
            if tokens[i] == "-C":
                dirs.append(tokens[i + 1])
            i += 2
        else:
            i += 1
    return (dirs, tokens[i], tokens[i + 1:]) if i < len(tokens) else None


def push_sources(args, top):
    """What `git push <args>` sends to branch `releases`: a list of source refs (None = deletes the branch)."""
    opts, pos, skip = [], [], False
    for x in args:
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
    if not pos[1:] and not srcs and cur == "releases":
        srcs.append("HEAD")
    deleting = bool(set(opts) & {"-d", "--delete"})
    for r in pos[1:]:
        r = r.lstrip("+")
        src, dst = r.split(":", 1) if ":" in r else (r, r)
        dst = re.sub(r"^refs/heads/", "", dst)
        if dst in ("HEAD", "@"):
            dst = cur
        if dst == "releases":
            srcs.append(None if deleting or not src else src)
    return srcs


def changed_apk_versions(changed):
    return {m.group(1) for f in changed for m in [re.match(r"apk/space-corsair-mod-signed-(.+)\.apk$", f)] if m}


def check_publish(top, src, bypass):
    """Pushing `src` to `releases`. The release workflow runs on any change under release/ and publishes the
    APK of the version in release/VERSION; the channel workflow runs on updates/ and ships to players in game.
    Both need the exact version's audits (no bypass) and the owner's word."""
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
        return  # not this project's release branch layout (no release workflow in it)
    base = git(["rev-parse", "--verify", "-q", "refs/remotes/origin/releases"], top).strip()
    if base == commit:
        return
    changed = git(["diff", "--name-only", base, commit], top).split() if base else None
    ver = git(["show", commit + ":release/VERSION"], top).strip()
    kept = git(["diff", "--name-only", "--diff-filter=d", base, commit], top).split() if base else \
        git(["ls-tree", "-r", "--name-only", commit, "apk/"], top).split()
    workflows = changed is None or any(f.startswith(".github/workflows/") for f in changed)
    apk_path = lambda v: "apk/space-corsair-mod-signed-%s.apk" % v
    # every APK added or changed is a public download (README links), audited like a release
    vers = {v: (apk_path(v), True) for v in changed_apk_versions(kept)}
    release_run = workflows or any(f.startswith("release/") for f in changed) or ver in vers
    channel_run = workflows or any(f.startswith("updates/") for f in changed)
    if release_run:
        if not re.match(r"^[A-Za-z0-9._-]+$", ver):
            deny("release/VERSION in %s is missing or malformed (%r)." % (src, ver[:40]))
        vers[ver] = (apk_path(ver), True)
    if channel_run:
        try:
            spec = json.loads(git(["show", commit + ":updates/spec-stable.json"], top) or "{}")
            sa = spec.get("apk") or {}
            cv, cp = str(sa.get("version") or ""), str(sa.get("path") or "")
        except (ValueError, AttributeError):
            deny("updates/spec-stable.json in %s is not valid; the in-game update channel would break." % src)
        if cv:  # the stable channel goes to every player: no -test exemption
            vers[cv] = (cp or apk_path(cv), False)
    for v in sorted(vers):
        path, allow_test = vers[v]
        sha = sha256_blob(top, "%s:%s" % (commit, path))
        if sha is None:
            deny("This push publishes %s but %s has no %s (the workflow would fail). Run scripts/release.sh "
                 "first." % (v, src, path))
        prob = release_audit_problem(v, sha, allow_test)
        if prob:
            deny(prob)
    if bypass:
        return
    if not release_run and not channel_run:
        deny("Pushing to `releases` without a release/VERSION change: the workflow will not publish. Bump "
             "release/VERSION, or rerun with SC_HOOK_OK=1 if no release is intended.")
    if changed is not None and "release/VERSION" in changed and "-test" not in ver.lower() \
            and "updates/spec-stable.json" not in changed \
            and git(["ls-tree", "--name-only", base, "updates/spec-stable.json"], top).strip():
        deny("New release without an update-channel bump: raise seq and set apk in updates/spec-stable.json "
             "(tools/updates/manifest_sign.py). Rerun with SC_HOOK_OK=1 if this release skips the channel.")
    what = []
    if release_run:
        what.append("GitHub Release %s" % ver)
    if channel_run:
        what.append("the in-game update channel")
    deny("This push publishes %s. Publishing needs the owner's word in this thread. If given, rerun with "
         "SC_HOOK_OK=1 in front." % " and ".join(what))


def gh_api_parts(args):
    """(endpoint, method, fields) of `gh api <args>`."""
    endpoint, method, fields, i = "", "", [], 0
    val_opts = {"-X", "--method", "-f", "-F", "--field", "--raw-field", "-H", "--header", "--input", "-q", "--jq",
                "-t", "--template", "--hostname", "--cache", "-p", "--preview"}
    while i < len(args):
        a = args[i]
        k, eq, v = a.partition("=") if a.startswith("--") else (a, "", "")
        if k in val_opts:
            if not eq:
                v = args[i + 1] if i + 1 < len(args) else ""
                i += 1
            if k in ("-X", "--method"):
                method = v.upper()
            elif k in ("-f", "-F", "--field", "--raw-field"):
                fields.append(v)
            elif k == "--input":
                fields.append("<input>")
        elif re.match(r"-[XfF].", a):  # -XPOST, -fkey=val
            if a[1] == "X":
                method = a[2:].upper()
            else:
                fields.append(a[2:])
        elif not a.startswith("-") and not endpoint:
            endpoint = a
        i += 1
    return endpoint, method or ("POST" if fields else "GET"), fields


def run_workflow_path(endpoint):
    """Workflow file of an Actions run (`.../actions/runs/<id>/...`), '' if it cannot be looked up."""
    m = re.search(r"(repos/[^/]+/[^/]+)/actions/runs/(\d+)", endpoint)
    if not m or ":" in m.group(1) or "{" in m.group(1):
        return ""
    try:
        r = subprocess.run(["gh", "api", "%s/actions/runs/%s" % m.groups(), "--jq", ".path"], capture_output=True,
                           text=True, timeout=10)
        return r.stdout.strip() if r.returncode == 0 else ""
    except Exception:
        return ""


OWNERS_WORD = " Owner's word first; if given, rerun with SC_HOOK_OK=1 in front."


def publish_guards(cmd, cwd, bypass):
    """Every path that publishes a Space Corsair release or update besides release.sh (checked above)."""
    segs = token_segments(cmd)
    if segs is None:
        if PUSH_RE.search(cmd) or re.search(r"\bgh\s+(?:release|workflow|run|api)\b", cmd):
            deny("This command could not be parsed (unbalanced quotes?), so its release checks cannot run.")
        return
    if PUSH_RE.search(cmd) and re.search(r"\bGIT_DIR=|\bGIT_WORK_TREE=|--git-dir|--work-tree", cmd):
        deny("Push with `git -C <worktree>` (or cd) instead of GIT_DIR/--git-dir, so the release checks can see "
             "which branch is pushed.")
    # an earlier command that switches to `releases` (checkout/switch/worktree/reset) changes what a push sends
    mentions_rel = any(g and g[1] in ("checkout", "switch", "worktree", "reset", "stash")
                       and any(re.sub(r"^(?:\S*:)?(?:refs/heads/|origin/)?", "", a) == "releases" for a in g[2])
                       for g in (git_parts(s) for s in segs))
    d, earlier = cwd, 0
    for s in segs:
        if s[0] in ("cd", "pushd"):
            tgt = s[1] if len(s) > 1 else "~"
            d = os.path.join(d, os.path.expanduser(tgt)) if not UNRESOLVED.search(tgt) else None
            continue
        g = git_parts(s)
        if not g or g[1] != "push":
            earlier += 1
            continue
        dirs, _, args = g
        where = d
        for x in dirs:
            where = os.path.join(where, os.path.expanduser(x)) if where and not UNRESOLVED.search(x) else None
        top = git(["rev-parse", "--show-toplevel"], where).strip() if where else ""
        cur = git(["symbolic-ref", "--short", "-q", "HEAD"], top).strip() if top else ""
        if where is None or any(UNRESOLVED.search(a) for a in args):
            deny("Cannot tell which repo or branch this push goes to (a variable or wildcard in the path or "
                 "refspec). Write them out literally so the release checks can run.")
        if not top:
            earlier += 1
            continue  # not a git repo: the push fails on its own
        srcs = push_sources(args, top)
        if (srcs or cur == "releases" or mentions_rel) and earlier:
            deny("Push to `releases` in a command of its own, after the commit/checkout, so the hook checks what "
                 "is actually pushed (e.g. `cd <worktree> && git push origin releases`).")
        for src in srcs:
            check_publish(top, src, bypass)
        earlier += 1
    for s in segs:
        if s[:2] == ["gh", "release"] and len(s) > 2 and s[2] in ("create", "edit", "delete", "delete-asset", "upload"):
            rr = [s[i + 1] for i in range(len(s) - 1) if s[i] in ("-R", "--repo")] + \
                 [a.split("=", 1)[1] for a in s if a.startswith("--repo=")]
            if rr and not any("docker-android" in r.lower() for r in rr):
                continue
            deny("Space Corsair releases are published only by pushing a release/VERSION bump to `releases` (that "
                 "push is audit-checked). `gh release` cannot be checked, so it is blocked; the owner can edit "
                 "releases on GitHub.")
        if s[:3] == ["gh", "workflow", "run"]:
            name, i = "", 3
            while i < len(s):
                if s[i] in ("-R", "--repo", "-r", "--ref", "-f", "-F", "--raw-field", "--field", "--json"):
                    i += 2
                    continue
                if not s[i].startswith("-"):
                    name = s[i]
                    break
                i += 1
            if re.match(r"\d+$", name):
                deny("Name the workflow file (e.g. netgame.yml) instead of its numeric id, so the release workflow "
                     "can be told apart.")
            if re.match(r"(?:release|channel)(?:\.ya?ml)?$", name) and not bypass:
                deny("Running the release or channel workflow republishes what is on `releases`." + OWNERS_WORD)
        if s[:3] == ["gh", "run", "rerun"] and not bypass:
            deny("Re-running an Actions run can republish a release. Use `gh api -X POST "
                 "repos/JosePriet/docker-android/actions/runs/<id>/rerun` (the hook checks which workflow it is), "
                 "or, for the release/channel workflow, get the owner's word and rerun with SC_HOOK_OK=1 in front.")
        if s[:2] != ["gh", "api"]:
            continue
        endpoint, method, fields = gh_api_parts(s[2:])
        if method == "GET" or not re.search(r"docker-android|\{repo\}|:repo\b", endpoint, re.I):
            continue
        fl = " ".join(fields)
        w = re.search(r"actions/workflows/([^/]+)/dispatches", endpoint)
        if w:
            if re.match(r"\d+$", w.group(1)):
                deny("Name the workflow file (e.g. netgame.yml) instead of its numeric id, so the release workflow "
                     "can be told apart.")
            if re.match(r"(?:release|channel)(?:\.ya?ml)?$", w.group(1)) and not bypass:
                deny("Dispatching the release or channel workflow republishes what is on `releases`." + OWNERS_WORD)
            continue
        if re.search(r"/actions/runs/\d+/rerun", endpoint):
            path = run_workflow_path(endpoint)
            if not bypass and (not path or re.search(r"/(?:release|channel)\.ya?ml$", path)):
                deny("This re-runs %s, which can republish a release." % (path or "a workflow the hook could not "
                     "identify") + OWNERS_WORD)
            continue
        if re.search(r"/releases(?:/|$)|refs/heads/releases$|/contents/(?:release|updates)/|/branches/releases(?:/|$)",
                     endpoint) or (re.search(r"/git/refs$", endpoint) and "refs/heads/releases" in fl) \
                or (re.search(r"/contents/", endpoint) and re.search(r"\bbranch=releases\b", fl)) \
                or (re.search(r"/merges$", endpoint) and re.search(r"\bbase=releases\b", fl)):
            deny("This API call writes GitHub Releases, the `releases` branch or its release/updates files directly, "
                 "which skips the audit check. Publish only by pushing to `releases` with git (or "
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
    tsegs = token_segments(cmd)
    if tsegs is None and "release.sh" in cmd:
        deny("This command could not be parsed (unbalanced quotes?), so its release.sh checks cannot run.")
    rel = []  # arguments of each release.sh call (also via `bash [-x] release.sh` and `bash -c '...'`)
    for t in tsegs or []:
        while t and (t[0] in ("bash", "sh") or (t[0].startswith("-") and len(t) > 1)):
            t = t[1:]
        if t and re.match(r"(?:\S*/)?release\.sh$", t[0]):
            rel.append(t[1:])
    for a in rel:
        if len(a) > 1 and re.search(r"(^|[-_.])dev([-_.]|$)|/private/", a[1], re.I):
            deny("Never publish the DEV APK. Release the public build.")
        if len(a) < 2 or not re.match(r"[vV]?\d", a[0]) or UNRESOLVED.search(a[0] + a[1]):
            deny("Could not read the version and APK of this release.sh call, so its audits cannot be checked. Run "
                 "it as `scripts/release.sh v<ver> <apk> \"<notes>\"` with both written out literally.")
    for a in rel:  # Owner 2026-11-21 + audit 2026-11-30: audits for this exact version and APK (no bypass).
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
    try:
        publish_guards(cmd, cwd, bypass)
    except SystemExit:
        raise
    except Exception as e:  # a release guard must not fail open
        if re.search(r"\breleases?\b|\bgh\s|release\.sh", cmd):
            deny("The release checks failed (%s: %s), so this command is blocked. Fix the cause or ask the owner."
                 % (type(e).__name__, str(e)[:120]))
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
            # 3c. Owner's game-design rules (soft: SC_HOOK_OK=1 skips; shown once per session per rule).
            if is_commit and not bypass:
                try:
                    design_guard(top, cmd, str(data.get("session_id") or ""))
                except SystemExit:
                    raise
                except Exception:
                    pass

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
         "Subagents: pass `model` accordingly." + (" This session started on %s." % model[:60] if model else "")
         + design_start()}})


def design_start():
    rules = design_rules()
    if not rules:
        return ""
    return ("\nOwner's game-design rules (all game projects; apply them in designs, specs, reviews and code; full "
            "text %s):\n" % DESIGN_RULES + "\n".join("%s. %s" % kv for kv in sorted(rules.items(), key=lambda kv: int(kv[0][1:]))))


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
