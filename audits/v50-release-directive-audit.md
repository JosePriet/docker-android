# v50 release directive audit (2026-12-25)

APK: space-corsair-mod-signed-v50.apk (built as space-corsair-mod-signed-v57.apk), sha256
f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2, 74,476,064 bytes, version v50, versionCode 1057,
source 713677ae.
DEV twin (private, never published): /mnt/project-files/space-corsair/private/space-corsair-v50-build57-DEV-PRIVATE.apk,
sha256 68d49e7bcd08ee5566f36b4ff8f895ae7750e95bb98ac39472dd7d4348aa36e3, 74,476,132 bytes, src 713677ae, smali identical
to the public APK (DEV-BUILD-OK).

Auditor: ChatGPT 6.3 Astra (High), read-only, GitHub connector, chat "Release audit" (owner's ChatGPT). Rules:
audits/v48-directive-sources.md, the rules sections of the v49 and v50 changes files, CLAUDE.md. Round 1 covered the whole
release (87bbbee5..f4b4a16b and the packs); each later round covered the diff since the previous one.

| Round | Source | Verdict | Findings | Disposition |
|---|---|---|---|---|
| 1 | f4b4a16b | FAIL | Blockers: activation accepts a failed save; destructive prologue restore; activation stuck in the map view. Also: double-wallet alien purchase, watchdog acceptance after 6 s, pack-off notice missing, refit tip wording, slide faction colours | Blockers, notice and tip fixed; the other three left open (see changes file) |
| 2 | 7ea3e598 | FAIL | Blockers: an old save passes the check; a failed restore retry is swallowed; level conversion can lose a refund. Should-fix: mobile-data consent, changed quote on retry | All fixed |
| 3 | 577eb394 | FAIL | Blocker: a clean inventory was rewritten. Should-fix: two-second tolerance; restore marker needs free space | All fixed |
| 4 | 5a487989 | PASS WITH FINDINGS | Should-fix: clean inventory marked dirty after a pilot-only failure | Fixed |
| 5 | edf57010 | FAIL | Blocker: an early return leaves the inventory file dated back, which wallet recovery compares | Fixed |
| 6 | 6b6a83d6 | FAIL | Blocker: the same after a kill between two calls | Fixed (no activation while a wallet image waits) |
| 7 | 713677ae | PASS | "The Round 6 blocker is resolved. No new regression relative to v49 identified in this diff." | - |

All rounds were static reviews. The REL10 emulator run on this APK passed
(run 51733218768, see the two-agent check).
