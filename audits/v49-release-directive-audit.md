# v49 release directive audit (2026-12-16)

APK: space-corsair-mod-signed-v49.apk (built as space-corsair-mod-signed-v56.apk), sha256
c37e34a16ad051fff67ad39eece873c9ba136255001dbdc5eda3c31e4e9cb25d, 74,431,008 bytes, version v49, versionCode 1056,
source 87bbbee5.
DEV twin (private, never published): /mnt/project-files/space-corsair/private/space-corsair-v49-build56-DEV-PRIVATE.apk,
sha256 d6d9b5d7f830dfadf86d15517e53b0f024329f097506ac832b81adbb000921ba, 74,431,076 bytes, src 87bbbee5, smali identical
to the public APK (DEV-BUILD-OK).

Auditor: ChatGPT 6.3 Astra (High), read-only, GitHub connector, chat "Audit Space Corsair Release" (owner's ChatGPT), as the
owner asked on 2026-12-16 20:06 UTC ("have astra help you speed this up"). Rules: audits/v48-directive-sources.md, the
rules section of audits/v49-release-changes.md, CLAUDE.md, AGENTS.md, the changes/two-agent files of #89, #90, #91.

## Round 1 (branch at d695edf4, 5 min 40 s): FAIL, 9 findings
Astra verified: all eight X-0 WebPs match the approved PNGs pixel for pixel; both pack sizes reproduced; Throne file names
match the game's lookup table; damage caps and ally protections intact.
| # | Finding (short) | Severity | Disposition |
|---|---|---|---|
| 1 | Final two-agent check, directive audit, DEV twin SHA and emulator approval absent at d695edf4 | blocker | Done after that commit: audits/v49-release-two-agent-check.md (6f7a2050), this file, DEV twin above, emulator REL9 (approval record) |
| 2 | dev-build.sh: relative PRIVATE_DIR=private passes the outside-repo check | blocker | Fixed (realpath before the check; .gitignore *DEV-PRIVATE*.apk). The release verifier already rejected an APK with the dev key. |
| 3 | dev-build.sh: a failed DEV build skips restore(); temp copies left | should-fix | Fixed (cleanup trap on every exit) |
| 4 | Lethal doomsday damage inflates damage-dealt achievement progress | should-fix | Owner: next release (code change would need a new APK and emulator run) |
| 5 | X-0 form V card overlaps HISTORY at 320 dp height | should-fix | Owner: DEV-only screen, known nit from #91; next release |
| 6 | Cone hit test also changes Leviathan's end-cap reach | minor | Owner: in-game check; next release |
| 7 | Switching back to Genesis shows STAGE 0 / Form 0 in history | minor | Owner: DEV-only label; next release |
| 8 | X-0 stage lore written by Claude without GPT review | minor | Owner: lore follows Astra's design notes; Astra can review later |
| 9 | Release record called X-0 owner-only, but the gift code works in public builds | minor | Fixed (wording in audits/v49-release-changes.md) |

## Round 2 (branch at f29a2fad, 31 s): PASS WITH FINDINGS
"Verified #2, #3 and #9 fixed at f29a2fad. No remaining directive-audit blockers. #4-#8 deferred as agreed. Release
approval remains conditional on REL9 passing."
