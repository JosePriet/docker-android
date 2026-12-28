#!/usr/bin/env python3
"""Tests for sc_hooks.py: release guards (release.sh, pushes to `releases`, gh/API/MCP paths), the subagent
model guard and the long-thread alert. Builds throwaway git repos in a temp dir; touches nothing else.
Run: python3 .claude/hooks/test_sc_hooks.py   (prints PASS/FAIL per case, exit 1 on any failure)"""
import hashlib, json, os, subprocess, sys, tempfile, time

HOOK = os.path.join(os.path.dirname(os.path.abspath(__file__)), "sc_hooks.py")
T = tempfile.mkdtemp(prefix="sc-hook-test-")
AUD, ALERTS = os.path.join(T, "audits"), os.path.join(T, "alerts")
ENV = dict(os.environ, SC_HOOK_AUDITS=AUD, SC_HOOK_ALERTS=ALERTS, SC_HOOK_EXEMPT=os.path.join(T, "exempt.txt"),
           TMPDIR=T, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@t", GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@t")
fails = []


def sh(*a, cwd=None):
    subprocess.run(list(a), cwd=cwd, check=True, capture_output=True, env=ENV)


def run(mode, data):
    r = subprocess.run([sys.executable, HOOK, mode], input=json.dumps(data), capture_output=True, text=True, env=ENV)
    if not r.stdout.strip():
        return "allow", ""
    o = json.loads(r.stdout)
    h = o.get("hookSpecificOutput") or {}
    if h.get("permissionDecision") == "deny":
        return "deny", h.get("permissionDecisionReason", "")
    if o.get("decision") == "block":
        return "block", o.get("reason", "")
    return "allow", ""


def case(name, mode, data, want, needle=""):
    got, why = run(mode, data)
    ok = got == want and needle.lower() in why.lower()
    print("%s  %s%s" % ("PASS" if ok else "FAIL", name, "" if ok else "  -> %s: %s" % (got, why[:300])))
    if not ok:
        fails.append(name)


def bash(cmd, cwd):
    return {"tool_input": {"command": cmd}, "cwd": cwd}


def write(path, text, mode="w"):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, mode) as fh:
        fh.write(text)


# --- fixture: origin (bare) with `releases` = workflow + v45 published; a clone with a v46 bump ready to push ---
origin, repo = os.path.join(T, "origin.git"), os.path.join(T, "repo")
sh("git", "init", "-q", "--bare", origin)
sh("git", "init", "-q", "-b", "sc-mod-workspace", repo)
write(os.path.join(repo, "README.md"), "x\n")
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "init", cwd=repo)
sh("git", "remote", "add", "origin", origin, cwd=repo)
sh("git", "push", "-q", "origin", "sc-mod-workspace", cwd=repo)
sh("git", "checkout", "-q", "--orphan", "releases", cwd=repo)
sh("git", "rm", "-rqf", ".", cwd=repo)
write(os.path.join(repo, ".github/workflows/release.yml"), "name: release\n")
write(os.path.join(repo, "release/VERSION"), "v45\n")
write(os.path.join(repo, "release/NOTES.md"), "v45\n")
write(os.path.join(repo, "updates/spec-stable.json"), '{"seq": 1}\n')
write(os.path.join(repo, "apk/space-corsair-mod-signed-v45.apk"), "APK45")
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "v45", cwd=repo)
sh("git", "push", "-q", "origin", "releases", cwd=repo)
apk46 = b"APK46-bytes"
write(os.path.join(repo, "apk/space-corsair-mod-signed-v46.apk"), apk46.decode())
write(os.path.join(repo, "release/VERSION"), "v46\n")
write(os.path.join(repo, "updates/spec-stable.json"), '{"seq": 2}\n')
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "v46", cwd=repo)
SHA46 = hashlib.sha256(apk46).hexdigest()
apkfile = os.path.join(T, "out", "sc-v46.apk")
write(apkfile, apk46.decode())
os.makedirs(AUD)

# --- release.sh ---
rs = "scripts/release.sh v46 %s \"v46 notes\"" % apkfile
case("release.sh, no audits", "pre-bash", bash(rs, T), "deny", "v46-*changes.md")
write(os.path.join(AUD, "v46-changes.md"), "everything\n")
write(os.path.join(AUD, "v46-directive-audit.md"), "stale audit from 2026-11-14, no sha\n")
write(os.path.join(AUD, "v46-test1-two-agent-check.md"), "test build check\n")
case("release.sh, stale v46 files (no sha, only a test two-agent file)", "pre-bash", bash(rs, T), "deny",
     "two-agent-check.md")
write(os.path.join(AUD, "v46-release-two-agent-check.md"), "ok\n")
case("release.sh, directive audit without the APK sha", "pre-bash", bash(rs, T), "deny", SHA46)
write(os.path.join(AUD, "v46-release-directive-audit.md"), "APK sha256 %s\n" % SHA46.upper())
case("release.sh, audits complete, no owner's word", "pre-bash", bash(rs, T), "deny", "owner's word")
case("release.sh, audits complete + SC_HOOK_OK", "pre-bash", bash("SC_HOOK_OK=1 " + rs, T), "allow")
case("release.sh, quoted apk path + SC_HOOK_OK", "pre-bash",
     bash("SC_HOOK_OK=1 bash scripts/release.sh v46 '%s' 'n'" % apkfile, T), "allow")
case("release.sh, other APK than the audited one", "pre-bash",
     bash("SC_HOOK_OK=1 scripts/release.sh v46 %s n" % os.path.join(repo, "apk/space-corsair-mod-signed-v45.apk"), T),
     "deny", "exact APK")
case("release.sh, test version needs only owner's word", "pre-bash",
     bash("scripts/release.sh v47-test1 %s n" % apkfile, T), "deny", "owner's word")
case("release.sh, test version + SC_HOOK_OK", "pre-bash",
     bash("SC_HOOK_OK=1 scripts/release.sh v47-test1 %s n" % apkfile, T), "allow")
case("release.sh named only inside a commit message", "pre-bash",
     bash("git commit -qm 'run scripts/release.sh v99 x y later'", repo), "allow")

# --- pushes to `releases` (v46 audits complete now) ---
os.rename(os.path.join(AUD, "v46-release-directive-audit.md"), os.path.join(T, "hold.md"))
case("push on releases, no audit", "pre-bash", bash("git push", repo), "deny", "not covered by its audits")
case("push -u origin releases, no audit", "pre-bash", bash("git push -u origin releases", repo), "deny", "audits")
sh("git", "checkout", "-q", "sc-mod-workspace", cwd=repo)
case("push releases:releases from another branch", "pre-bash", bash("git push origin releases:releases", repo),
     "deny", "audits")
case("git -C push HEAD:refs/heads/releases", "pre-bash",
     bash("cd %s && git -C %s push origin +releases:refs/heads/releases" % (T, repo), T), "deny", "audits")
case("push --all includes releases", "pre-bash", bash("git push --all origin", repo), "deny", "audits")
case("push of the work branch", "pre-bash", bash("git push origin sc-mod-workspace", repo), "allow")
case("SC_HOOK_OK does not skip the audit check", "pre-bash",
     bash("SC_HOOK_OK=1 git push origin releases", repo), "deny", "audits")
os.rename(os.path.join(T, "hold.md"), os.path.join(AUD, "v46-release-directive-audit.md"))
case("push with audits, no owner's word", "pre-bash", bash("git push origin releases", repo), "deny", "owner's word")
case("push with audits + SC_HOOK_OK", "pre-bash", bash("SC_HOOK_OK=1 git push origin releases", repo), "allow")
case("delete releases branch", "pre-bash", bash("git push origin --delete releases", repo), "deny", "Deleting")
case("delete via :releases", "pre-bash", bash("git push origin :releases", repo), "deny", "Deleting")
# NOTES-only and no-op changes
sh("git", "checkout", "-q", "releases", cwd=repo)
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "release/NOTES.md"), "v45 better notes\n")
sh("git", "commit", "-qam", "notes", cwd=repo)
case("NOTES-only push republishes v45: audit-checked", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny",
     "Release v45 is not covered")
write(os.path.join(AUD, "v45-changes.md"), "x\n")
write(os.path.join(AUD, "v45-two-agent-check.md"), "x\n")
write(os.path.join(AUD, "v45-directive-audit.md"), hashlib.sha256(b"APK45").hexdigest() + "\n")
case("NOTES-only push with v45 audits: owner's word", "pre-bash", bash("git push", repo), "deny", "Release v45")
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "apk/space-corsair-mod-signed-v45.apk"), "SWAPPED")
sh("git", "commit", "-qam", "swap", cwd=repo)
case("swapped APK of the current version: audit-checked", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny",
     "exact APK")
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "updates/channel-stable/manifest.txt"), "m\n")
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "channel", cwd=repo)
case("updates/ push publishes the channel: owner's word", "pre-bash", bash("git push", repo), "deny",
     "in-game update channel")
case("updates/ push + SC_HOOK_OK (v45 audited)", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "allow")
# verifier 1 bypasses
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "release/VERSION"), "v49\n")
write(os.path.join(repo, "apk/space-corsair-mod-signed-v49.apk"), "APK49")
sh("git", "add", "-A", cwd=repo)
case("commit + push in one command", "pre-bash", bash('git add -A && git commit -qm "Release v49" && git push', repo),
     "deny", "command of its own")
case("commit -a + push origin releases", "pre-bash", bash("git commit -qam bump && git push origin releases", repo),
     "deny", "command of its own")
sh("git", "commit", "-qm", "v49", cwd=repo)
case('git -C "<quoted path>" push', "pre-bash", bash('git -C "%s" push origin releases' % repo, T), "deny", "v49")
case('cd "$WT" && git push origin releases', "pre-bash", bash('cd "$WT" && git push origin releases', T), "deny",
     "literally")
case('git -C "$WT" push', "pre-bash", bash('git -C "$WT" push origin "$BRANCH"', T), "deny", "literally")
case("quoted refspec", "pre-bash", bash('git push origin "releases"', repo), "deny", "v49")
case("quoted HEAD:releases", "pre-bash", bash("git push origin 'HEAD:releases'", repo), "deny", "v49")
case("push > log 2>&1", "pre-bash", bash("git push origin releases > /tmp/log 2>&1", repo), "deny", "v49")
os.makedirs(os.path.join(AUD, "v49-x-directive-audit.md"))
write(os.path.join(AUD, "v49-changes.md"), "x\n")
write(os.path.join(AUD, "v49-two-agent-check.md"), "x\n")
case("audit name that is a directory: fails closed", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny", "v49")
sh("git", "checkout", "-q", "sc-mod-workspace", cwd=repo)
case("work branch: add + commit + push", "pre-bash", bash('git add -A && git commit -qm "x" && git push', repo), "allow")
case("checkout releases + push from the work branch", "pre-bash", bash("git checkout releases && git push", repo),
     "deny", "command of its own")
sh("git", "checkout", "-q", "releases", cwd=repo)
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "README.md"), "table\n")
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "readme", cwd=repo)
case("push without VERSION change: no publish warning", "pre-bash", bash("git push", repo), "deny", "will not publish")
# a clone that never fetched origin/releases: treated as a new version
sh("git", "update-ref", "-d", "refs/remotes/origin/releases", cwd=repo)
write(os.path.join(repo, "release/VERSION"), "v48\n")
write(os.path.join(repo, "apk/space-corsair-mod-signed-v48.apk"), "APK48")
sh("git", "add", ".", cwd=repo); sh("git", "commit", "-qm", "v48", cwd=repo)
case("no origin/releases ref: still audit-checked", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny", "v48")
# a branch called releases in a repo without the release workflow (another game) is not guarded
other = os.path.join(T, "other")
sh("git", "init", "-q", "-b", "releases", other)
write(os.path.join(other, "a.txt"), "a\n")
sh("git", "add", ".", cwd=other); sh("git", "commit", "-qm", "a", cwd=other)
case("releases branch of another repo (no release workflow)", "pre-bash", bash("git push origin releases", other),
     "allow")

# --- gh / API ---
case("gh api POST release", "pre-bash", bash("gh api -X POST repos/JosePriet/docker-android/releases -f tag_name=v46", T),
     "deny", "skips the audit")
case("gh api list releases (read)", "pre-bash", bash("gh api repos/JosePriet/docker-android/releases", T), "allow")
case("gh api PUT release/VERSION", "pre-bash",
     bash("gh api -X PUT repos/JosePriet/docker-android/contents/release/VERSION -f message=x -f content=eA==", T),
     "deny", "skips the audit")
case("gh api PATCH refs/heads/releases", "pre-bash",
     bash("gh api -X PATCH repos/JosePriet/docker-android/git/refs/heads/releases -f sha=abc", T), "deny", "audit")
case("gh api dispatch release.yml", "pre-bash",
     bash("gh api -X POST repos/JosePriet/docker-android/actions/workflows/release.yml/dispatches -f ref=releases", T),
     "deny", "owner's word")
case("gh api dispatch netgame.yml", "pre-bash",
     bash("gh api -X POST repos/JosePriet/docker-android/actions/workflows/netgame.yml/dispatches -f ref=x", T), "allow")
case("gh api releases of another repo", "pre-bash",
     bash("gh api -X POST repos/JosePriet/global-assault-offline/releases -f tag_name=v1.8", T), "allow")
case("gh release create", "pre-bash", bash("gh release create v46 x.apk", T), "deny", "gh release")
case("gh workflow run release.yml", "pre-bash", bash("gh workflow run release.yml --ref releases", T), "deny",
     "owner's word")
case("gh workflow run -R repo \"release.yml\"", "pre-bash",
     bash('gh workflow run -R JosePriet/docker-android "release.yml" --ref releases', T), "deny", "owner's word")
case("gh run rerun", "pre-bash", bash("gh run rerun 123", T), "deny", "owner's word")
case("gh api :owner/:repo releases", "pre-bash", bash("gh api -X POST repos/:owner/:repo/releases -f tag_name=v46", T),
     "deny", "skips the audit")
case("gh api GET with -f", "pre-bash",
     bash("gh api -X GET repos/JosePriet/docker-android/releases -f per_page=100", T), "allow")
case("gh api comment mentioning /releases", "pre-bash",
     bash('gh api -X POST repos/JosePriet/docker-android/issues/3/comments -f body="see the /releases page"', T), "allow")
case("gh api git/refs create releases", "pre-bash",
     bash("gh api repos/JosePriet/docker-android/git/refs -f ref=refs/heads/releases -f sha=abc", T), "deny", "audit")
case("gh release upload to another repo", "pre-bash",
     bash("gh release upload v2 x.apk -R JosePriet/blastron-offline", T), "allow")
case("gh api rerun of an unknown run", "pre-bash",
     bash("gh api -X POST repos/JosePriet/docker-android/actions/runs/1/rerun", T), "deny", "owner's word")

# --- MCP GitHub tools ---
mcp = lambda tool, **ti: {"tool_name": tool, "tool_input": dict({"owner": "JosePriet", "repo": "docker-android"}, **ti)}
case("MCP file write to releases", "pre-mcp", mcp("mcp__github__create_or_update_file", branch="releases",
                                                    path="release/VERSION"), "deny", "releases")
case("MCP push_files to refs/heads/releases", "pre-mcp", mcp("mcp__plugin_github_github__push_files",
                                                           branch="refs/heads/releases"), "deny", "releases")
case("MCP write to work branch", "pre-mcp", mcp("mcp__github__create_or_update_file", branch="sc-mod-workspace"), "allow")
case("MCP read of releases", "pre-mcp", mcp("mcp__github__get_file_contents", ref="releases"), "allow")
case("MCP create_release", "pre-mcp", mcp("mcp__github__create_release", tag_name="v46"), "deny", "Releases")

# --- subagent model ---
case("Agent without model", "pre-agent", {"tool_input": {"prompt": "x"}}, "deny", "model")
case("Agent with model", "pre-agent", {"tool_input": {"prompt": "x", "model": "sonnet"}}, "allow")
case("fork without model", "pre-agent", {"tool_input": {"prompt": "x", "subagent_type": "fork"}}, "allow")


# --- long-thread alert ---
def transcript(name, thread, minutes, step_min=5, idle_every=0):
    p = os.path.join(T, name + ".jsonl")
    t0 = time.time() - 86400
    with open(p, "w") as fh:
        fh.write(json.dumps({"type": "queue-operation", "content": '<thread ts="%s">' % thread}) + "\n")
        t, n = t0, 0
        while t - t0 < minutes * 60:
            n += 1
            t += (step_min if not idle_every or n % idle_every else 600) * 60
            fh.write(json.dumps({"type": "assistant", "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S.000Z", time.gmtime(t)),
                                 "message": {"model": "claude-opus-5-5", "content": [{"type": "text", "text": "x"}]}}) + "\n")
    return p


stop = lambda sid, p: {"session_id": sid, "transcript_path": p}
case("100 active minutes: alert", "stop", stop("s1", transcript("t1", "cmsg_A1", 100)), "block", "minutes of active work")
case("alert only once per session", "stop", stop("s1", transcript("t1", "cmsg_A1", 100)), "allow")
log = open(os.path.join(ALERTS, "long-threads.md")).read()
ok = "cmsg_A1" in log and "claude-opus-5-5" in log
print("%s  alert line written for the coordinator" % ("PASS" if ok else "FAIL"))
fails += [] if ok else ["alert line"]
case("60 active minutes: no alert", "stop", stop("s2", transcript("t2", "cmsg_A2", 60)), "allow")
case("long wall time but mostly idle: no alert", "stop",
     stop("s3", transcript("t3", "cmsg_A3", 2000, step_min=5, idle_every=3)), "allow")
case("audit thread exempt", "stop",
     stop("s4", transcript("t4", "cmsg_01WsKU1QDf3zp22Jj9g4R6yv1VXBChnoHMyyWkoudSJMu2", 300)), "allow")
write(os.path.join(T, "exempt.txt"), "cmsg_A5\n")
case("thread in exempt file", "stop", stop("s5", transcript("t5", "cmsg_A5", 300)), "allow")

# --- cross-check (verifier 2) findings ---
sh("git", "checkout", "-q", "releases", cwd=repo)
sh("git", "fetch", "-q", "origin", cwd=repo)
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "release/VERSION"), "v50\n")
write(os.path.join(repo, "apk/space-corsair-mod-signed-v50.apk"), "APK50")
sh("git", "add", "-A", cwd=repo); sh("git", "commit", "-qm", "v50", cwd=repo)
case("comment with an apostrophe, then push", "pre-bash", bash("# push the bump, it's ready\ngit push", repo),
     "deny", "v50")
case("pushd <repo> && git push", "pre-bash", bash("pushd %s && git push origin releases" % repo, T), "deny", "v50")
case("GIT_DIR=... git push", "pre-bash", bash("GIT_DIR=%s/.git git push origin releases" % repo, T), "deny", "git -C")
case("bash -c 'git push'", "pre-bash", bash("bash -c 'cd %s && git push origin releases'" % repo, T), "deny", "v50")
case("bash -c 'scripts/release.sh ...'", "pre-bash", bash("bash -c 'scripts/release.sh v50 /x/y.apk n'", T), "deny",
     "v50")
case("bash -x scripts/release.sh", "pre-bash", bash("bash -x scripts/release.sh v50 /x/y.apk n", T), "deny", "v50")
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "apk/space-corsair-mod-signed-v51.apk"), "APK51")
write(os.path.join(repo, "README.md"), "row v51\n")
sh("git", "add", "-A", cwd=repo); sh("git", "commit", "-qm", "raw apk", cwd=repo)
case("raw APK added without VERSION change: audit-checked", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny",
     "v51")
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, "apk/space-corsair-mod-signed-v47-test1.apk"), "T")
write(os.path.join(repo, "updates/spec-stable.json"), '{"seq": 3, "apk": {"version": "v47-test1"}}\n')
sh("git", "add", "-A", cwd=repo); sh("git", "commit", "-qm", "chan", cwd=repo)
case("test APK on the stable channel: audit-checked", "pre-bash", bash("SC_HOOK_OK=1 git push", repo), "deny",
     "v47-test1")
sh("git", "reset", "-q", "--hard", "origin/releases", cwd=repo)
write(os.path.join(repo, ".github/workflows/release.yml"), "name: release\n# changed\n")
sh("git", "commit", "-qam", "wf", cwd=repo)
case("workflow change: owner's word", "pre-bash", bash("git push", repo), "deny", "owner's word")
sh("git", "checkout", "-q", "sc-mod-workspace", cwd=repo)
case("work branch push, message mentions releases", "pre-bash",
     bash('git add -A && git commit -qm "explain how releases work" && git push origin sc-mod-workspace', repo), "allow")
case("fetch releases then push work branch", "pre-bash",
     bash("git fetch origin releases && git push origin sc-mod-workspace", repo), "allow")
case("gh pr list with apostrophe comment", "pre-bash", bash("gh pr list # what's open", T), "allow")
case("gh workflow run <numeric id>", "pre-bash", bash("gh workflow run 12345 --ref releases", T), "deny", "numeric")
case("commit message with #12 then push work branch", "pre-bash",
     bash('git commit -qm "fix #12" && git push origin sc-mod-workspace', repo), "allow")

# --- owner's game-design rules (2026-12-19): session start digest + commit hold once per session per rule ---
rules_f = os.path.join(T, "design-rules.md")
write(rules_f, "# rules\nR1. LOOT rule text.\nR2. FAIR RANDOM rule text.\nR5. GAME FEEL rule text.\n")
ENV["SC_HOOK_DESIGN"] = rules_f
r = subprocess.run([sys.executable, HOOK, "start"], input="{}", capture_output=True, text=True, env=ENV)
ok = "R2. FAIR RANDOM" in r.stdout and "R5. GAME FEEL" in r.stdout
print("%s  session start shows design rules" % ("PASS" if ok else "FAIL"))
if not ok:
    fails.append("session start shows design rules")
game = os.path.join(T, "game")
sh("git", "init", "-q", "-b", "main", game)
write(os.path.join(game, "README.md"), "x\n")
sh("git", "add", ".", cwd=game); sh("git", "commit", "-qm", "init", cwd=game)
write(os.path.join(game, "src/Mod.java"), "class Mod { boolean crit() { return Math.random() < 0.25; } }\n")
sh("git", "add", ".", cwd=game)
def bsid(cmd, cwd, sid):
    d = bash(cmd, cwd); d["session_id"] = sid; return d
case("design: staged Math.random held with R2", "pre-bash", bsid('git commit -qm "crit"', game, "s1"), "deny", "R2. FAIR RANDOM")
case("design: same rule again in session passes", "pre-bash", bsid('git commit -qm "crit"', game, "s1"), "allow")
case("design: other session held again", "pre-bash", bsid('git commit -qm "crit"', game, "s2"), "deny", "R2.")
case("design: SC_HOOK_OK=1 skips", "pre-bash", bsid('SC_HOOK_OK=1 git commit -qm "crit"', game, "s3"), "allow")
sh("git", "commit", "-qm", "c", cwd=game)
write(os.path.join(game, "src/Fx.java"), "class Fx { void f() { ModQol.addShake(0.2f); } }\n")
case("design: untracked file + git add in same command (R5)", "pre-bash",
     bsid('git add -A && git commit -qm "fx"', game, "s4"), "deny", "R5. GAME FEEL")
write(os.path.join(game, "tests/T.java"), "class T { double r = Math.random(); }\n")
write(os.path.join(game, "notes.md"), "Math.random loot\n")
sh("git", "add", "tests", "notes.md", cwd=game)
case("design: tests/ and .md are not game code", "pre-bash", bsid('git commit -qm "t"', game, "s5"), "allow")
case("design: a rule missing from the file is not shown (R3)", "pre-bash", bsid('git commit -qm "t"', game, "s5"), "allow")
write(os.path.join(game, "src/Jit.java"), "class J { float a = (float) (Math.random() * 6.28); }\n")
sh("git", "add", "src/Jit.java", cwd=game)
case("design: cosmetic random jitter is not R2", "pre-bash", bsid('git commit -qm "j"', game, "s7"), "allow")
sh("git", "commit", "-qm", "j", cwd=game)
write(os.path.join(game, "src/Jit.java"), "class J { boolean d = Math.random() < 0.1; }\n")
case("design: git commit -am counts unstaged edits", "pre-bash", bsid('git commit -am "d"', game, "s8"), "deny", "R2.")
write(os.path.join(game, "src/a b.java"), "class AB { boolean d = Math.random() < 0.1; }\n")
sh("git", "add", "src/a b.java", cwd=game)
case("design: path with a space is scanned", "pre-bash", bsid('git commit -qm "ab"', game, "s9"), "deny", "R2.")
ENV["SC_HOOK_DESIGN"] = os.path.join(T, "missing.md")
sh("git", "reset", "-q", cwd=game)
write(os.path.join(game, "src/L.java"), "class L { boolean loot = Math.random() < 0.5; }\n")
sh("git", "add", "src/L.java", cwd=game)
case("design: rules file missing fails open", "pre-bash", bsid('git commit -qm "l"', game, "s6"), "allow")

print("\n%d failed" % len(fails) if fails else "\nall passed")
sys.exit(1 if fails else 0)
