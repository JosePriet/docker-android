# v48 release directive audit (2026-12-16)

APK: space-corsair-mod-signed-v48.apk, sha256 52d5b64d1d330f2035e1b7a4d97da7bd7fb5f3e2bce91753e2ac206cbd432fa7,
74,418,720 bytes, version v48, versionCode 1055, source c369913d.

Auditor: ChatGPT GPT-6.3 Astra (High), read-only, GitHub connector, chat "Release directive audit" (owner's ChatGPT),
as the owner asked on 2026-12-16 ("have chat gpt astra also go through the files to confirm we've adhered to the
things we were working on and in the way we were meant to work on them"). Rules: audits/v48-directive-sources.md,
CLAUDE.md, AGENTS.md, earlier directive audits and every changes file in `git log --first-parent 37b6243e..c8401e6b`.

## Round 1 (branch at c8401e6b, 15 min 45 s): FAIL, 24 findings
| # | Finding (short) | Severity | Disposition |
|---|---|---|---|
| 1 | Test mode reachable in the public APK | blocker | Not a finding: owner-requested hidden feature (v40, 2026-11-03, phone-tested); my compiled rule was wrong, corrected in cee4071c. Astra round 2: #61 test tools need test mode or /data/local/tmp flags. |
| 2 | Monolith burn aura gated by installed s5 art (#54) | blocker | Fixed c369913d (earned stage) |
| 3 | Hornet s5 mechanics gated by installed s5 form (#54) | blocker | Fixed c369913d (earned stage); still need the s5 part files (pre-existing) -> owner |
| 4 | Foundry Sentinel stage art unreachable (no plain stageN) | should-fix | Fixed c369913d |
| 5 | Same for Tempest, Harbinger, secret Kre'tari layered art | should-fix | Harbinger s4/s5 and secret Kre'tari s2-s4 now ship (cee4071c); Tempest -> owner |
| 6 | Comet engine plume/trail at the image bottom (sensor spire) | should-fix | Owner |
| 7 | Player battleship not Large for shards / faction FX | should-fix | Fixed c369913d |
| 8 | Faction arcs / drain signatures ignore the s4 = fainter s5 rule; Throne s4/s5 parts glow equal | should-fix | Owner |
| 9 | 23 stage1 images vs "only s2-s5 art" | should-fix | Not a finding: rule means s1 art is not required; owner kept the s1 art |
| 10 | Ironclad sub-turret mounts not 45% of a slot (mount art deferred) | should-fix | Owner (mount sheets not integrated) |
| 11 | Helion/Warden battleship NPC hulls have no wrecks | should-fix | Owner |
| 12 | Gemini JPEG sources (engine glow, Throne v2) | should-fix | Owner (known: Gemini delivers JPEG) |
| 13 | Old build-0 stage packs keep old art under the same names | should-fix | Covered: stages-4 overrides them in the same update (ModContent later-pack-wins); on-device check = emulator REL8 |
| 14 | 29 of 37 changes files lack per-change asked / not asked / fix tags | should-fix | Owner (process) |
| 15 | Astra wrote code in files the standing rules reserve | should-fix | Not a finding: owner directed the fixes to be done with Astra (2026-12-15 03:14 UTC) |
| 16 | No paired-review record for #24, #25, #27 | should-fix | Owner (evidence gap) |
| 17 | No final APK-bound check yet | blocker | Done for this APK: audits/v48-release-two-agent-check.md, this file, approval file |
| 18 | v48 commits labelled v89, no changes record | should-fix | Fixed: audits/v48-release-changes.md |
| 19 | Economy gate accepts the measured baseline | minor | Owner (known, owner verifies after release) |
| 20 | Updates shortcut from the join mismatch deferred | minor | Owner |
| 21 | Albatros has no s5 art (keeps s4 at s5) | minor | Owner |
| 22 | Throne Low-quality comment describes the old sliced art | minor | Owner |
| 23 | Tracked V60U.class still expects the old Comet forms | minor | Builds recompile it; left |
| 24 | docs/RELEASES.md out of date | minor | Fixed with this release |

## Round 2 (branch at c369913d, 40 s): PASS WITH FINDINGS
"No remaining directive-audit blockers at c369913d, given your dispositions." #1 cleared, #2/#3/#4/#7 verified fixed,
#5 partly resolved, #9/#15 withdrawn. Packaging warning: the whole stages folder is 121.7 MiB, too big for one archive;
v48 ships a 41.3 MB delta pack `stages-4` under a fresh id instead (see audits/v48-release-changes.md).

directive_audit=PASS (Astra round 2, no blockers; open items listed above go to the owner).
