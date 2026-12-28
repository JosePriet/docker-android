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


# ---------------------------------------------------------------------------------------------------------------
# A0 OWNER APPROVAL FIRST (owner 2026-12-28, option B): every change waits for a yes the owner writes after
# Claude has shown the change. Reading, searching, answering, drafts and messages to the owner pass. A change is
# allowed once Claude runs `python3 <this file> approve <owner message id>`: the hook checks the session
# transcript holds that message written by the owner (human, principal), after a reply or card from Claude. The
# approval lapses when a newer owner message arrives. Every approval and every change it lets through is logged.
# SC_HOOK_OK=1 does not pass this guard. Rule text: owner-rules.md (read live).
A0_RULES = os.environ.get("SC_HOOK_OWNER_RULES", "/mnt/project-files/claude-hooks/owner-rules.md")
A0_STATE = os.environ.get("SC_HOOK_A0_STATE", "/mnt/project-files/claude-hooks/state")
A0_LOG = os.environ.get("SC_HOOK_A0_LOG", "/mnt/project-files/claude-hooks/alerts/approvals.md")
A0_OFF = os.environ.get("SC_HOOK_A0_OFF") == "1"  # tests of the other guards only; set in the hook's env, not a command
A0_READ_CMDS = {
    "cat", "head", "tail", "less", "more", "wc", "ls", "tree", "find", "grep", "egrep", "fgrep", "rg", "sed", "awk",
    "sort", "uniq", "cut", "tr", "paste", "column", "nl", "diff", "cmp", "comm", "file", "stat", "du", "df", "pwd",
    "echo", "printf", "true", "false", "test", "[", "[[", "which", "type", "date", "whoami", "id", "uname", "hostname",
    "printenv", "basename", "dirname", "realpath", "readlink", "jq", "xxd", "od", "hexdump", "strings", "md5sum",
    "sha1sum", "sha256sum", "sha512sum", "shasum", "cksum", "b2sum", "base64", "zipinfo", "zcat", "zgrep", "bzcat",
    "xzcat", "sleep", "cd", "pushd", "popd", "ps", "free", "uptime", "nproc", "ffprobe", "identify", "git", "gh",
    "curl", "unzip", "tar", "tee", "mkdir", "touch", "cp", "mv", "rm", "rmdir", "ln", "export", "set", "read",
    "command", "env", "lsof", "locale", "getconf", "seq", "rev", "fold", "expand", "fmt", "look", "join"}
A0_FILE_OPS = {"mkdir", "touch", "mv", "rm", "rmdir", "ln", "tee"}  # every path argument must be scratch/drafts
A0_GIT_READ = {"status", "log", "diff", "show", "rev-parse", "ls-files", "ls-tree", "cat-file", "blame", "describe",
               "shortlog", "grep", "fetch", "rev-list", "merge-base", "show-ref", "for-each-ref", "name-rev",
               "whatchanged", "ls-remote", "check-ignore", "check-attr", "count-objects", "var", "help", "version",
               "cherry", "range-diff", "verify-commit", "verify-tag", "diff-tree", "diff-files", "diff-index"}
A0_BAD_ENV = re.compile(r"PAGER|EDITOR|EXTERNAL|SSH|^LD_|BASH_ENV|^ENV$|^PATH$|GIT_DIR|GIT_WORK_TREE|PYTHONSTARTUP|"
                        r"PROMPT_COMMAND|GIT_CONFIG|ASKPASS|^IFS$")
# MCP tools that change nothing (or only talk to the owner/other sessions). Everything else that matches
# A0_MCP_CHANGE is a change.
A0_MCP_PASS = re.compile(
    r"^(?:post_message|react|unreact|update_progress_checklist|request_decision|close_decision|message_coordinator|"
    r"message_thread|edit_message|no_reply_needed|post_widget|mark_draft_sent|suggest_connectors|connect_device|"
    r"send_message|send_later|subscribe_pr_activity|memory_append|device_request_folder_access|device_stage_files|"
    r"request_access|guide|answer_question|tabs_\w+|show_helpline_card|tabs_context_mcp|read_page|find|navigate|"
    r"resize_window|zoom|screenshot|cursor_position|wait)$")
# Reads by name, checked before A0_MCP_CHANGE so `list_commits` or `read_comments` is not taken for a write.
A0_MCP_READ = re.compile(r"^(?:db_|computer_|preview_|browser_)?(?:get|list|search|read|describe|query|fetch|download|view|show|find|"
                         r"check|suggest|preview_get|whoami|profiles|usage)(?:_\w+)?$", re.I)
A0_MCP_CHANGE = re.compile(
    r"publish|edit|create|update|delete|remove|batch|write|replace|copy|move|share|trash|upload|commit|merge|push|"
    r"fork|rename|resolve|reminder|archive|interrupt|stop|start|fire_|switch_|add_repo|unsubscribe|set_|pin|"
    r"declare|reply|comment|import|install|save|register|trust|unwatch|form_input|javascript|computer$|click|"
    r"type$|key$|drag|scroll|open_application|left_mouse|hold_key|press_and_hold|write_clipboard|"
    r"request_full_control|db_|emulator_type|menu|run_|run$|send_|star|assign|request_copilot|request_review|"
    r"approve|dismiss|close|lock|transfer|invite|label|watch|subscribe|enable|disable|cancel|rerun|dispatch|"
    r"release|deploy|post_|apply|execute|respond|add_|clear|pause|resume|insert|drop|reset|restore|grant|revoke|"
    r"kill|terminate|enqueue|schedule|book|accept|decline|mark_|toggle|sync|link|unlink|attach|detach",
    re.I)


def a0_scratch(path, cwd):
    """True for scratch space (/tmp, $TMPDIR) and folders named drafts/ or next/; never the hook's own state.
    Symlinks are resolved, so a link from scratch into a repo does not count as scratch. cwd None = unknown."""
    if not path or re.search(r"[$`{}\x00]", path):
        return False
    if not os.path.isabs(os.path.expanduser(path)) and cwd is None:
        return False
    try:
        p = os.path.realpath(os.path.join(cwd or "/", os.path.expanduser(path)))
    except (ValueError, OSError):
        return False
    if p in ("/dev/null", "/dev/stdout", "/dev/stderr", "/dev/tty"):
        return True
    state = os.path.realpath(A0_STATE)
    if p == state or p.startswith(state + "/"):
        return False
    tmp = os.path.realpath(os.environ.get("TMPDIR", "/tmp"))
    if p == "/tmp" or p.startswith("/tmp/") or p == tmp or p.startswith(tmp + "/"):
        return True
    return any(part in ("drafts", "next") for part in p.split("/")[:-1])


A0_OPS = {"&&", "||", ";", "|", "&", "|&", ";;", "(", ")", "\n"}
A0_REDIR = {">", ">>", ">|", "&>", "&>>", "<>", ">&"}
A0_KEYWORDS = {"if", "then", "else", "elif", "fi", "do", "done", "while", "until", "{", "}", "!", "time", "exec",
               "nohup", "sudo"}
A0_CURL_VAL = set("XodFTHuAemwxbcKrEYyzCPQUD")
A0_PUNCT_RE = re.compile(r"&&|\|\||;;|&>>|>>|&>|>&|>\||<<<|<<-|<<|<&|<>|\|&|[;&|()<>\n]")
Q_MARK = "\x01"


def a0_mask(text):
    """Hide quoted strings and backslash escapes behind placeholders so their contents never read as operators,
    heredoc markers or comments. Returns (masked text, list of literal values)."""
    vals = []

    def keep(v):
        vals.append(v)
        return "%s%d%s" % (Q_MARK, len(vals) - 1, Q_MARK)
    out, i, n = [], 0, len(text)
    while i < n:
        ch = text[i]
        if ch == "\\" and i + 1 < n:
            out.append(keep(text[i + 1]) if text[i + 1] != "\n" else " ")
            i += 2
        elif ch == "'":
            j = text.find("'", i + 1)
            if j < 0:
                raise ValueError("unclosed quote")
            out.append(keep(text[i + 1:j]))
            i = j + 1
        elif ch == '"':
            j, buf = i + 1, []
            while j < n and text[j] != '"':
                if text[j] == "\\" and j + 1 < n:
                    buf.append(text[j + 1])
                    j += 2
                    continue
                buf.append(text[j])
                j += 1
            if j >= n:
                raise ValueError("unclosed quote")
            out.append(keep("".join(buf)))
            i = j + 1
        else:
            out.append(ch)
            i += 1
    return "".join(out), vals


def a0_unmask(tok, vals):
    return re.sub(re.escape(Q_MARK) + r"(\d+)" + re.escape(Q_MARK), lambda m: vals[int(m.group(1))], tok)


def a0_subst(cmd):
    """Bodies of $( ... ) with balanced parentheses (quotes inside are skipped)."""
    found, i = [], cmd.find("$(")
    while i >= 0:
        depth, j, q = 0, i + 1, None
        while j < len(cmd):
            c = cmd[j]
            if q:
                if c == q:
                    q = None
            elif c in "'\"":
                q = c
            elif c == "(":
                depth += 1
            elif c == ")":
                depth -= 1
                if depth == 0:
                    found.append(cmd[i + 2:j])
                    break
            j += 1
        else:
            raise ValueError("unbalanced $(")
        i = cmd.find("$(", j)
    return found


def a0_tokens(cmd):
    """[(token, quoted)] with operators split out; heredoc bodies and comments removed."""
    masked, vals = a0_mask(cmd)
    lines, kept, i = masked.split("\n"), [], 0
    while i < len(lines):
        ln = re.sub(r"(^|\s)#.*$", r"\1", lines[i])  # comment (quoted # is masked)
        kept.append(ln)
        tags = re.findall(r"<<-?\s*(" + re.escape(Q_MARK) + r"\d+" + re.escape(Q_MARK) + r"|\w+)", ln)
        i += 1
        for tag in tags:
            tag = a0_unmask(tag, vals)
            while i < len(lines) and a0_unmask(lines[i], vals).strip() != tag:
                i += 1
            i += 1
    toks = []
    for ln in kept:
        for word in re.split(r"[ \t\r]+", ln):
            if not word:
                continue
            pos = 0
            for m in A0_PUNCT_RE.finditer(word):
                if m.start() > pos:
                    toks.append((a0_unmask(word[pos:m.start()], vals), Q_MARK in word[pos:m.start()]))
                toks.append((m.group(0), False))
                pos = m.end()
            if pos < len(word):
                toks.append((a0_unmask(word[pos:], vals), Q_MARK in word[pos:]))
        toks.append(("\n", False))
    return toks


def a0_bash_change(cmd, cwd, depth=0):
    """None if the command only reads (or writes only scratch/drafts), else a short reason. A tripwire against
    unapproved changes, not a sandbox: deliberate shell tricks can still get past it."""
    if depth > 3:
        return "nested too deep"
    if "`" in cmd:
        return "backtick command substitution"
    try:
        for inner in a0_subst(cmd):
            why = a0_bash_change(inner, cwd, depth + 1)
            if why:
                return why
        toks = a0_tokens(cmd)
    except ValueError as e:
        return "could not parse the command (%s)" % e
    if re.search(r"[<>]\(", cmd):
        return "process substitution"
    # cwd stays known only along a plain `cd <dir> && ...` chain; anything else makes relative paths unknown.
    segs, cur, seps = [], [], []
    j = 0
    while j < len(toks):
        t, q = toks[j]
        if not q and (t in A0_REDIR or re.match(r"^\d+$", t) and j + 1 < len(toks) and toks[j + 1][0] in A0_REDIR
                      and not toks[j + 1][1]):
            if re.match(r"^\d+$", t):
                j += 1
                t = toks[j][0]
            tgt = toks[j + 1][0] if j + 1 < len(toks) else ""
            if t == ">&" and re.match(r"^\d+$|^-$", tgt):
                j += 2
                continue
            segs.append(("redir", tgt))
            j += 2
            continue
        if not q and t in ("<", "<<", "<<<", "<<-", "<&"):
            j += 2
            continue
        if not q and t in A0_OPS:
            if cur:
                segs.append(("cmd", cur))
            segs.append(("op", t))
            cur = []
        else:
            cur.append(t)
        j += 1
    if cur:
        segs.append(("cmd", cur))
    known = True
    prev_op = None
    for kind, val in segs:
        if kind == "op":
            prev_op = val
            if val != "&&":
                known = False
            continue
        if kind == "redir":
            if not a0_scratch(val, cwd if known else None):
                return "writes %s" % val
            continue
        tok = list(val)
        while tok:
            if tok[0] in A0_KEYWORDS:
                tok = tok[1:]
            elif re.match(r"^[A-Za-z_]\w*=", tok[0]):
                if A0_BAD_ENV.search(tok[0].split("=", 1)[0]):
                    return "sets %s" % tok[0].split("=", 1)[0]
                tok = tok[1:]
            elif tok[0] == "timeout":
                tok = tok[1:]
                while tok and tok[0].startswith("-"):
                    tok = tok[2:] if tok[0] in ("-s", "-k", "--signal", "--kill-after") else tok[1:]
                tok = tok[1:]  # the duration
            else:
                break
        if not tok:
            continue
        c, args = os.path.basename(tok[0]), tok[1:]
        if c in ("for", "case", "select", "esac", "function"):
            continue  # loop header; the body segments are checked on their own
        if args and all(a in ("--version", "-V", "--help", "-h") for a in args):
            continue
        if c == "command" and args[:1] in (["-v"], ["-V"]):
            continue
        if c == "xargs":
            k = 0
            while k < len(args) and args[k].startswith("-"):
                k += 2 if args[k] in ("-n", "-I", "-P", "-L", "-d", "-s", "-E", "-a") else 1
            if k >= len(args):
                continue
            c, args = os.path.basename(args[k]), args[k + 1:]
            if c in A0_FILE_OPS or c == "cp":
                return "xargs %s (paths come from input)" % c
        if c in ("bash", "sh", "zsh", "dash") and len(args) >= 2 and args[0] == "-c":
            why = a0_bash_change(args[1], cwd if known else "/nonexistent-cwd", depth + 1)
            if why:
                return why
            continue
        if c in ("cd", "pushd"):
            dest = [a for a in args if a not in ("--", "-L", "-P")]
            if prev_op not in (None, "&&", "\n") or not dest or dest[0] == "-" or not known:
                known = False
            else:
                cwd = os.path.join(cwd, os.path.expanduser(dest[0]))
                if not os.path.isdir(cwd):
                    known = False
            continue
        if c == "popd":
            known = False
            continue
        if c not in A0_READ_CMDS:
            return "runs %s" % c
        here = cwd if known else None
        pos = [a for a in args if not a.startswith("-")]
        tdir = []  # -t DIR / --target-directory=DIR (also inside a short-flag cluster such as -rt)
        for k, a in enumerate(args):
            if a.startswith("--target-directory"):
                tdir.append(a.split("=", 1)[1] if "=" in a else (args[k + 1] if k + 1 < len(args) else ""))
            elif re.match(r"^-[a-zA-Z]*t$", a) and c in ("cp", "mv", "ln") and k + 1 < len(args):
                tdir.append(args[k + 1])
        if c in A0_FILE_OPS:
            if not (pos or tdir) or not all(a0_scratch(a, here) for a in pos + tdir):
                return "%s outside scratch/drafts" % c
        elif c == "cp":
            if any(re.match(r"^-[a-zA-Z]*[sl]", a) or a in ("--symbolic-link", "--link") for a in args):
                return "cp -s/-l links"
            dest = tdir[0] if tdir else (pos[-1] if pos else "")
            if not dest or not a0_scratch(dest, here):
                return "cp outside scratch/drafts"
        elif c == "sed":
            if any(re.match(r"^-[a-zA-Z]*[if]|^--in-place|^--file", a) for a in args):
                return "sed -i/-f"
            scripts = pos + [a.split("=", 1)[1] for a in args if a.startswith("--expression=")] + \
                [args[k + 1] for k, a in enumerate(args) if a in ("-e", "--expression") and k + 1 < len(args)]
            if any(re.search(r"(?:^|[;\n}/])\s*[\d,$]*\s*[wWe](?:\s|$)|/[gpIiMm\d]*[we](?:\s|$)", s) for s in scripts):
                return "sed w/e command"
        elif c == "awk":
            if any(re.match(r"^-[a-zA-Z]*[if]|^--(?:include|file|load)", a) for a in args) or \
                    re.search(r"system\s*\(|print[^;}]*>|\|\s*getline|\|\s*\"|fflush\s*\(\s*\"|\bprintf?[^;}]*\|", " ".join(args)):
                return "awk writing or running"
        elif c == "find":
            if any(a in ("-delete", "-exec", "-execdir", "-ok", "-okdir", "-fprint", "-fprint0", "-fprintf", "-fls")
                   for a in args):
                return "find -delete/-exec"
        elif c == "sort":
            if any(re.match(r"^-[a-zA-Z]*o|^--output|^--compress-program", a) for a in args):
                return "sort -o"
        elif c == "uniq" and len(pos) > 1:
            return "uniq writes %s" % pos[1]
        elif c == "xxd" and any(a.startswith("-r") for a in args) and len(pos) > 1:
            return "xxd -r writes"
        elif c == "tree" and any(re.match(r"^-[a-zA-Z]*o", a) for a in args):
            return "tree -o"
        elif c in ("less", "more") and any(re.match(r"^-[a-zA-Z]*[oO]|^--log-file", a) for a in args):
            return "less -o"
        elif c == "date" and any(re.match(r"^-[a-zA-Z]*s|^--set", a) for a in args):
            return "date -s"
        elif c in ("rg", "grep") and any(re.match(r"^--pre|^-O|^--open-files-in-pager", a) for a in args):
            return "%s runs a program" % c
        elif c == "env" and pos:
            return "env runs %s" % pos[0]
        elif c == "git":
            ga, k = [], 0
            while k < len(args):
                if not ga and args[k] in ("-C", "-c", "--git-dir", "--work-tree", "--exec-path"):
                    if args[k] != "-C":
                        return "git %s" % args[k]
                    k += 2
                    continue
                if not ga and args[k].startswith("-"):
                    if args[k] in ("-p", "--paginate") or args[k].startswith(("--exec-path", "--git-dir", "--work-tree", "-c")):
                        return "git %s" % args[k]
                    k += 1
                    continue
                ga.append(args[k])
                k += 1
            s, rest = (ga[0], ga[1:]) if ga else ("", [])
            rpos = [a for a in rest if not a.startswith("-")]
            if any(re.match(r"^--(?:output|ext-diff|upload-pack|exec|textconv|open-files-in-pager)|^-O", a) for a in rest):
                return "git %s %s" % (s, [a for a in rest if a.startswith("-")][0])
            if s == "fetch" and (any(":" in a for a in rpos) or rpos[:1] == ["."]):
                return "git fetch into a local branch"
            if s in A0_GIT_READ:
                continue
            if s == "reflog" and (not rpos or rpos[0] == "show"):
                continue
            if s == "branch":
                bad = any(re.match(r"^-[a-zA-Z]*[dDmMcCuf]|^--(?:delete|move|copy|set-upstream|unset-upstream|"
                                   r"edit-description|force|track)", a) for a in rest)
                listing = any(re.match(r"^-[avr]+$|^--(?:list|show-current|all|remotes|contains|no-contains|merged|"
                                       r"no-merged|points-at|sort|format|column|verbose)", a) for a in rest)
                if not bad and (listing or not rpos):
                    continue
            if s == "remote" and (not rpos or rpos[0] in ("show", "get-url")):
                continue
            if s == "tag" and (not rpos or "-l" in rest or "--list" in rest):
                continue
            if s in ("stash", "worktree") and rpos[:1] in (["list"], ["show"]):
                continue
            if s == "config" and (len(rpos) <= 1 and not any(a in ("--unset", "--add", "--replace-all", "--edit", "-e",
                                                                       "--unset-all", "--rename-section",
                                                                       "--remove-section") for a in rest)):
                continue
            return "git %s" % (s or "?")
        elif c == "gh":
            if args[:1] != ["api"]:
                if len(args) >= 2 and args[0] in ("pr", "issue", "run", "repo", "release", "workflow", "search") and \
                        args[1] in ("view", "list", "diff", "status", "checks"):
                    continue
                return "gh %s" % (" ".join(args[:2]))
            meth = None
            for k, a in enumerate(args):
                if a in ("-X", "--method") and k + 1 < len(args):
                    meth = args[k + 1]
                elif a.startswith("--method="):
                    meth = a.split("=", 1)[1]
                elif re.match(r"^-[a-zA-Z]*X", a) and not a.startswith("--"):
                    rest_ = a[a.index("X") + 1:]
                    meth = rest_ or (args[k + 1] if k + 1 < len(args) else "")
            fields = any(re.match(r"^-[a-zA-Z]*[fF]|^--(?:raw-)?field|^--input", a) and not a.startswith("--f")
                         or a.startswith(("--field", "--raw-field", "--input")) for a in args)
            if (meth and meth.upper() != "GET") or (fields and not meth):
                return "gh api write"
        elif c == "curl":
            k = 0
            while k < len(args):
                a = args[k]
                if a.startswith("--"):
                    name, _, val = a[2:].partition("=")
                    nxt = val or (args[k + 1] if k + 1 < len(args) else "")
                    if name.startswith(("data", "form", "json", "upload-file", "config")) or name in ("post301",):
                        return "curl sends data or reads a config"
                    if name == "request" and nxt.upper() not in ("GET", "HEAD"):
                        return "curl %s" % nxt
                    if name in ("output", "cookie-jar", "dump-header", "trace", "trace-ascii", "libcurl", "stderr",
                                "etag-save", "hsts", "alt-svc") and not a0_scratch(nxt, here):
                        return "curl writes %s" % nxt
                    if name in ("remote-name", "remote-name-all", "output-dir") and not a0_scratch(".", here):
                        return "curl writes a file here"
                elif a.startswith("-") and len(a) > 1:
                    for n_, ch in enumerate(a[1:]):
                        if ch == "O" and not a0_scratch(".", here):
                            return "curl writes a file here"
                        if ch in A0_CURL_VAL:
                            val = a[n_ + 2:] or (args[k + 1] if k + 1 < len(args) else "")
                            if ch in "dFTK":
                                return "curl sends data or reads a config"
                            if ch == "X" and val.upper() not in ("GET", "HEAD"):
                                return "curl %s" % val
                            if ch in "ocD" and not a0_scratch(val, here):
                                return "curl writes %s" % val
                            if not a[n_ + 2:]:
                                k += 1
                            break
                k += 1
        elif c == "unzip" and not any(a in ("-l", "-Z", "-p", "-t", "-v", "-lv", "-Z1") for a in args):
            d = [args[k + 1] for k, a in enumerate(args) if a == "-d" and k + 1 < len(args)]
            if not (d and a0_scratch(d[0], here)):
                return "unzip outside scratch"
        elif c == "tar":
            f = args[0] if args else ""
            if not re.match(r"^-?[a-zA-Z]*t", f) or re.match(r"^-?[a-zA-Z]*[cxru]", f):
                d = [args[k + 1] for k, a in enumerate(args) if a == "-C" and k + 1 < len(args)]
                if not (re.match(r"^-?[a-zA-Z]*x", f) and d and a0_scratch(d[0], here)):
                    return "tar writes"
    return None


def a0_owner_msgs(tp):
    """[(line, kind, id)] for owner-written messages, in order. Only entries the platform marks as typed by a human
    (origin.kind == "human") count, plus `<cited author="user">` copies inside a server relay; never tool results,
    Claude's own text, hook messages, task notifications or subagent reports."""
    found = []
    try:
        fh = open(tp, encoding="utf-8", errors="replace")
    except (OSError, TypeError):
        return found
    with fh:
        for i, line in enumerate(fh):
            if '"origin"' not in line:
                continue
            try:
                o = json.loads(line)
            except ValueError:
                continue
            text, origin = "", None
            if o.get("type") == "user" and isinstance((o.get("message") or {}).get("content"), str):
                text, origin = o["message"]["content"], o.get("origin")
            elif o.get("type") == "attachment" and isinstance(o.get("attachment"), dict) and \
                    o["attachment"].get("type") == "queued_command" and isinstance(o["attachment"].get("prompt"), str):
                text, origin = o["attachment"]["prompt"], o["attachment"].get("origin")
            if not text or not isinstance(origin, dict):
                continue
            kind = origin.get("kind")
            if kind == "human":
                hit = False
                for tag in re.findall(r"<message\b[^>]*>", text):
                    if 'from="human"' in tag and 'trust="principal"' in tag:
                        mid = re.search(r'(?<![\w-])id="([^"]+)"', tag)
                        if mid:
                            found.append((i, "message", mid.group(1)))
                            hit = True
                if 'reason="decision-chosen"' in text:
                    for d in re.findall(r"decision_id=(cmsg_\w+)", text):
                        found.append((i, "decision", d))
                        hit = True
                if not hit and "<wake" not in text:  # a plain session: the typed prompt itself
                    found.append((i, "prompt", str(o.get("uuid") or o.get("promptId") or "prompt-%d" % i)))
            elif kind == "task-notification" and origin.get("subkind") == "projects-relay":
                for tag in re.findall(r"<cited\b[^>]*>", text):
                    if 'author="user"' in tag:
                        mid = re.search(r'(?<![\w-])id="([^"]+)"', tag)
                        if mid:
                            found.append((i, "cited", mid.group(1)))
    return found


A0_SHOWN = re.compile(r'"name"\s*:\s*"mcp__hearthbot__(?:post_message|request_decision|post_widget)"')


def a0_shown_between(tp, lo, hi):
    """True if Claude posted to the owner (or, outside project threads, replied in text) between lines lo and hi."""
    try:
        with open(tp, encoding="utf-8", errors="replace") as fh:
            for i, line in enumerate(fh):
                if i >= hi:
                    return False
                if i <= lo or '"assistant"' not in line:
                    continue
                if A0_SHOWN.search(line):
                    return True
                try:
                    o = json.loads(line)
                except ValueError:
                    continue
                if o.get("isSidechain"):
                    continue
                for b in (o.get("message") or {}).get("content") or []:
                    if isinstance(b, dict) and b.get("type") == "text" and b.get("text", "").strip():
                        return True
    except (OSError, TypeError):
        pass
    return False


def a0_log(text):
    try:
        os.makedirs(os.path.dirname(A0_LOG), exist_ok=True)
        with open(A0_LOG, "a") as fh:
            fh.write("- %s %s\n" % (time.strftime("%Y-%m-%d %H:%M:%S UTC", time.gmtime()), text))
    except OSError:
        pass


def a0_state_path(sid):
    return os.path.join(A0_STATE, "approval-%s.json" % re.sub(r"[^\w-]", "_", sid or "nosid"))


def a0_approve(data, mid):
    """Record an approval (pre-bash sees the exact command `python3 <hook> approve <id>`); deny if invalid.
    Owner pick B: the yes must come after Claude showed the change, i.e. Claude posted between the owner's previous
    message and this one. `last` names the owner's latest message (plain sessions have no message ids)."""
    tp = data.get("transcript_path") or ""
    sid = str(data.get("session_id") or "")
    msgs = a0_owner_msgs(tp)
    if mid == "last" and msgs:
        mid = msgs[-1][2]
    hit = [k for k, m in enumerate(msgs) if m[2] == mid]
    if not hit:
        deny("A0: %s is not a message the owner wrote in this session's transcript. Only the owner's own message "
             "(their reply, a card they tapped, or one the coordinator attached) can approve a change." % mid)
    k = hit[-1]
    line = msgs[k][0]
    prev = max([m[0] for m in msgs[:k] if m[0] < line] or [-1])
    if prev < 0 or not a0_shown_between(tp, prev, line):
        deny("A0 (owner pick B): the approval must be the owner's yes to a change you showed them. %s was not "
             "written after a reply or card from you (or it is the first owner message). Show the change, then "
             "wait for their yes." % mid)
    later = [m for m in msgs if m[0] > line and m[2] != mid]
    if later:
        deny("A0: the owner wrote again after %s (latest %s); an approval lapses when the owner writes again "
             "(owner pick). Ask again if needed." % (mid, later[-1][2]))
    try:
        os.makedirs(A0_STATE, exist_ok=True)
        with open(a0_state_path(sid), "w") as fh:
            json.dump({"msg": mid, "line": line, "at": time.time()}, fh)
    except OSError as e:
        deny("A0: could not record the approval (%s)." % e)
    a0_log("APPROVED session %s by owner message %s" % (sid[:12], mid))
    out({"hookSpecificOutput": {"hookEventName": "PreToolUse", "permissionDecision": "allow",
                                "permissionDecisionReason": "A0 approval recorded: %s" % mid}})


def a0_approved(data):
    """The approving message id if this session holds an approval with no newer owner message, else None."""
    sid = str(data.get("session_id") or "")
    try:
        with open(a0_state_path(sid)) as fh:
            st = json.load(fh)
    except (OSError, ValueError):
        return None
    msgs = a0_owner_msgs(data.get("transcript_path") or "")
    at = [m[0] for m in msgs if m[2] == st.get("msg")]
    if msgs and (not at or any(m[0] > at[-1] and m[2] != st.get("msg") for m in msgs)):
        return None  # owner wrote again: approval lapses (a subagent transcript holds no owner messages: kept)
    return st.get("msg")


A0_EXEMPT = os.environ.get("SC_HOOK_A0_EXEMPT", "/mnt/project-files/claude-hooks/a0-exempt.txt")


def a0_exempt(data):
    """True for a thread the owner exempted (claude-hooks/a0-exempt.txt: one thread id per line, # comments)."""
    try:
        ids = {l.split("#", 1)[0].strip() for l in open(A0_EXEMPT)} - {""}
    except OSError:
        return False
    if not ids:
        return False
    try:
        with open(data.get("transcript_path") or "", errors="replace") as fh:
            head = fh.read(60000)
    except (OSError, TypeError):
        return False
    tm = re.search(r'<thread ts=\\*"(cmsg_[A-Za-z0-9]+)', head)  # transcript JSON escapes the quotes
    return bool(tm and tm.group(1) in ids)


def a0_gate(data, what):
    """Deny `what` unless approved or exempt; log it when it goes through."""
    sid = str(data.get("session_id") or "")[:12]
    if a0_exempt(data):
        a0_log("change by session %s (exempt thread): %s" % (sid, what[:200]))
        return
    mid = a0_approved(data)
    if mid:
        a0_log("change by session %s under %s: %s" % (sid, mid, what[:200]))
        return
    deny("A0 OWNER APPROVAL FIRST: this is a change (%s). Show the owner exactly what will change, wait for "
         "their yes, then run exactly `python3 /mnt/project-files/claude-hooks/sc_hooks.py approve <their message "
         "id>` (or `approve last` outside project threads) and retry. The approval lapses when the owner writes "
         "again. Drafts in /tmp, $TMPDIR, or a folder named drafts/ or next/ need no approval. SC_HOOK_OK=1 does "
         "not pass this." % what[:200])


A0_APPROVE_CMD = re.compile(r"^\s*python3\s+/mnt/project-files/claude-hooks/sc_hooks\.py\s+approve\s+(cmsg_\w+|last)\s*$")


def a0_bash(data):
    if A0_OFF:
        return
    cmd = (data.get("tool_input") or {}).get("command", "") or ""
    cwd = data.get("cwd") or os.getcwd()
    m = A0_APPROVE_CMD.match(cmd)
    if m:
        a0_approve(data, m.group(1))
    try:
        why = a0_bash_change(cmd, cwd)
    except Exception as e:  # A0 fails closed: an unchecked call counts as a change
        why = "could not be checked (%s)" % type(e).__name__
    if why:
        a0_gate(data, "Bash: %s: %s" % (why, cmd.strip().splitlines()[0] if cmd.strip() else ""))


def a0_change_of(name, ti, cwd, gate_only=False):
    """A short description if this tool call changes something, else None. gate_only: leave out what passes the
    gate by rule (new memory notes, additions to a note) but still belongs in the end-of-turn list."""
    if name in ("Edit", "Write", "NotebookEdit", "MultiEdit"):
        p = ti.get("file_path") or ti.get("notebook_path") or ""
        return None if a0_scratch(p, cwd) else "%s %s" % (name, p)
    if name in ("Bash", "Monitor"):
        cmd = ti.get("command") or ""
        if A0_APPROVE_CMD.match(cmd):
            return None
        why = a0_bash_change(cmd, cwd)
        return "%s (%s): %s" % (name, why, (cmd.strip().splitlines() or [""])[0][:120]) if why else None
    if not name.startswith("mcp__"):
        return None
    short = name.rsplit("__", 1)[-1]
    if short.startswith("memory_"):
        if short in ("memory_read", "memory_list", "memory_search"):
            return None
        new = (short == "memory_append" or (short == "memory_write" and str(ti.get("if_version", "")).strip() == "new")
               or (short == "memory_str_replace" and ti.get("old_str") and ti.get("old_str") in str(ti.get("new_str") or "")))
        if new and gate_only:
            return None
        return "%s %s" % (short, ti.get("path", ""))
    if A0_MCP_PASS.match(short) or (A0_MCP_READ.match(short) and not re.search(
            r"_or_|_and_|create|update|delete|set_|write|insert|apply|execute|clear|pause|reset|add_", short)):
        return None
    if short == "computer" and str(ti.get("action", "")) in ("screenshot", "zoom", "cursor_position", "wait", "scroll"):
        return None
    if A0_MCP_CHANGE.search(short):
        return "%s %s" % (name.replace("mcp__", ""), json.dumps(ti)[:100])
    return None


def pre_change(data):
    """PreToolUse on Edit/Write/NotebookEdit/MultiEdit, Monitor and MCP tools: A0 owner approval first."""
    if A0_OFF:
        return
    name = data.get("tool_name") or ""
    ti = data.get("tool_input") or {}
    if name in ("Edit", "Write", "NotebookEdit", "MultiEdit"):
        p = os.path.realpath(ti.get("file_path") or ti.get("notebook_path") or "/")
        st = os.path.realpath(A0_STATE)
        if p == st or p.startswith(st + "/"):
            deny("A0: the approval state is written only by the hook.")
    try:
        what = a0_change_of(name, ti, data.get("cwd") or "/", gate_only=True)
    except Exception as e:  # A0 fails closed: an unchecked call counts as a change
        what = "%s could not be checked (%s)" % (name, type(e).__name__)
    if what:
        a0_gate(data, what)


def a0_turn_rows(tp):
    """Tool calls Claude made since the owner's latest message (origin human), main thread only."""
    rows = []
    with open(tp, encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if '"origin"' in line and '"human"' in line:
                try:
                    o = json.loads(line)
                except ValueError:
                    o = {}
                org = o.get("origin") or (o.get("attachment") or {}).get("origin") or {}
                if isinstance(org, dict) and org.get("kind") == "human":
                    rows = []
                    continue
            if '"assistant"' not in line or '"tool_use"' not in line:
                continue
            try:
                o = json.loads(line)
            except ValueError:
                continue
            if o.get("type") != "assistant" or o.get("isSidechain"):
                continue
            for b in (o.get("message") or {}).get("content") or []:
                if isinstance(b, dict) and b.get("type") == "tool_use":
                    rows.append((b.get("name") or "", b.get("input") or {}))
    return rows


def a0_hidden_changes(tp, cwd, sid):
    """Owner 2026-12-28 (hidden updates): changes made since the owner last wrote must be followed by a message to
    the owner. Blocks the stop once with the list (Claude must post it); logs the changes."""
    rows = a0_turn_rows(tp)
    changes, last_post = [], -1
    for i, (n, ti) in enumerate(rows):
        if n in ("mcp__hearthbot__post_message", "mcp__hearthbot__request_decision", "mcp__hearthbot__post_widget"):
            last_post = i
            continue
        try:
            c = a0_change_of(n, ti, cwd)
        except Exception:
            c = None
        if c:
            changes.append((i, c))
    unreported = [c for i, c in changes if i > last_post]
    if not unreported:
        return
    for c in unreported:
        a0_log("unreported change, session %s: %s" % (sid[:12], c[:200]))
    safe = [re.sub(r"[<>]", "", c)[:200] for c in unreported[:30]]  # never echo tag-like text back
    out({"decision": "block", "reason":
         "[project hook] Owner rule (hidden updates): you changed things after your last message to the owner. "
         "Before ending, post the owner a plain list of every change (in a project thread: "
         "mcp__hearthbot__post_message). Changes the hook saw:\n- " + "\n- ".join(safe)})


def a0_rules_text():
    try:
        with open(A0_RULES, encoding="utf-8") as fh:
            return "\n".join(l.rstrip() for l in fh if re.match(r"A\d+\.\s", l))
    except OSError:
        return ""


def prompt(data):
    """UserPromptSubmit: the owner's A0 rule on every incoming message."""
    t = a0_rules_text()
    if t:
        out({"hookSpecificOutput": {"hookEventName": "UserPromptSubmit", "additionalContext": "[owner rule] " + t}})


def pre_bash(data):
    cmd = (data.get("tool_input") or {}).get("command", "") or ""
    cwd = data.get("cwd") or os.getcwd()
    bypass = bool(BYPASS_RE.search(cmd))

    # 0. A0 owner approval first (no bypass).
    a0_bash(data)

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
    if not A0_OFF:
        a0_hidden_changes(tp, data.get("cwd") or "/", sid)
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
         + design_start() + ("\n[owner rule] " + a0_rules_text() if a0_rules_text() else "")}})


def design_start():
    rules = design_rules()
    if not rules:
        return ""
    return ("\nOwner's game-design rules (all game projects; apply them in designs, specs, reviews and code; full "
            "text %s):\n" % DESIGN_RULES + "\n".join("%s. %s" % kv for kv in sorted(rules.items(), key=lambda kv: int(kv[0][1:]))))


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    if mode == "approve":  # run by Claude; the pre-bash hook already checked and recorded the approval
        print("A0: approval for %s recorded by the hook (if it was refused, the hook said why)." % " ".join(sys.argv[2:3]))
        sys.exit(0)
    try:
        data = json.load(sys.stdin)
    except Exception:
        data = {}
    try:
        {"pre-bash": pre_bash, "pre-read": pre_read, "pre-mcp": pre_mcp, "pre-agent": pre_agent, "stop": stop,
         "start": start, "pre-change": pre_change, "prompt": prompt}.get(mode, lambda d: None)(data)
    except SystemExit:
        raise
    except Exception as e:  # fail open, but leave a trace the owner can read
        a0_log("HOOK ERROR in %s (call allowed): %s: %s" % (mode, type(e).__name__, str(e)[:150]))
    sys.exit(0)


if __name__ == "__main__":
    main()
