#!/bin/bash
# Project hooks (rule guards + token savers + owner rule A0). Hook code: /mnt/project-files/claude-hooks/sc_hooks.py
# 2026-12-01: adds pre-agent (subagents name a model) and pre-mcp (GitHub MCP writes to releases).
# 2026-12-28: cloud sessions stopped loading hooks from the folder's .claude/settings.json (checked: sed -i was not
#   blocked), so the hooks now go into the user-level $HOME/.claude/settings.json. Adds A0 (owner approval first):
#   pre-change on Edit/Write/NotebookEdit/MultiEdit and every MCP tool, and prompt on UserPromptSubmit.
F=/mnt/project-files/claude-hooks/sc_hooks.py
R() { echo "{\"type\":\"command\",\"command\":\"[ -f $F ] && exec python3 $F $1; exit 0\",\"timeout\":${2:-20}}"; }
HOOKS=$(cat <<JSON
{"SessionStart":[{"hooks":[$(R start)]}],
"UserPromptSubmit":[{"hooks":[$(R prompt)]}],
"PreToolUse":[{"matcher":"Bash","hooks":[$(R pre-bash 30)]},
{"matcher":"Read","hooks":[$(R pre-read)]},
{"matcher":"Agent|Task","hooks":[$(R pre-agent)]},
{"matcher":"mcp__.*github.*","hooks":[$(R pre-mcp)]},
{"matcher":"Edit|Write|NotebookEdit|MultiEdit|Monitor|mcp__.*","hooks":[$(R pre-change)]}],
"Stop":[{"hooks":[$(R stop)]}]}
JSON
)
mkdir -p "$HOME/.claude"
S="$HOME/.claude/settings.json"
# Keep any other settings already in the user-level file; replace only its "hooks".
python3 - "$S" "$HOOKS" <<'PY'
import json, os, sys
path, hooks = sys.argv[1], json.loads(sys.argv[2])
try:
    cur = json.load(open(path)) if os.path.isfile(path) else {}
except ValueError:
    os.replace(path, path + ".invalid-backup")  # keep the unreadable file instead of wiping it
    print("setup: %s was not valid JSON; kept as .invalid-backup" % path, file=sys.stderr)
    cur = {}
if cur.get("hooks") and cur["hooks"] != hooks:
    json.dump(cur["hooks"], open(path + ".hooks-before", "w"), indent=1)  # earlier user hooks kept for reference
cur["hooks"] = hooks
json.dump(cur, open(path, "w"), indent=1)
PY
echo "setup: project hooks written to $S (rc=$?)" >&2
exit 0
