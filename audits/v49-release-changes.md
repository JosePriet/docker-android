# v49 release: changes (X-0 forms release, 2026-12-16)

Owner 2026-12-16 20:06 UTC: tapped "Release now" on "Release v49 now so phones get the X-0 forms art?", then "have astra
help you speed this up" (Astra 6.3 High runs the directive audit).

Build: v49, build 56 (versionCode 1056), public APK (no DEV key), source `sc-mod-workspace` 87bbbee5.
Candidate `space-corsair-mod-signed-v56.apk` (staged as `space-corsair-mod-signed-v49.apk`), 74,431,008 bytes
(limit 90,000,000), sha256 c37e34a16ad051fff67ad39eece873c9ba136255001dbdc5eda3c31e4e9cb25d, signer pin 19f4639f...
`MODVER_NAME=v49 bash scripts/check.sh 56` PASS. Previous public release: v48 (build 55, c369913d / merged 4fc71707).

## What is in v49 (merged into sc-mod-workspace since v48 4fc71707)
| PR | Change | Record |
|---|---|---|
| #89 | X-0 doomsday lance is a cone that widens from a thin muzzle to ~90% of the ship span; doomsdays destroy uncapped ships, asteroids, mines and solid wrecks (caps on titans/capitals/flagships/bosses unchanged) | `audits/v90-x0-beam-doomsday-changes.md`, `-two-agent-check.md` |
| #90 | Private DEV twin build is a release step (`scripts/dev-build.sh`); no game code | `audits/v94-dev-build-process-changes.md` |
| #91 | DEV Prototype X-0 forms I-V (Genesis..Thanatos): free docked switching at no cost, per-form stat profiles, pads 6/6/6/7/8, swivelling skull on IV/V that turns forward while the doomsday charges/fires, green power sparks on IV/V, refit-bay form cards, stage lore EN/ES | `audits/v91-x0-forms-changes.md`, `-two-agent-check.md` |

All three were merged by the owner's tap. #89 and #91 are explicit owner requests (outside the feature freeze; X-0 is the
DEV ship, unlocked by gift code CORSAIRDEV, which works offline/LAN in every build including the public one; internet co-op
accepts it only from an APK with assets/corsair_dev.key, i.e. the private DEV build).

## Fixes after the Astra directive audit (round 1), not in the APK
- `scripts/dev-build.sh`: PRIVATE_DIR is resolved to an absolute path before the outside-the-repo check (a relative
  `private` passed it); a trap restores the public APK and records and removes the temporary copies on every exit,
  failed builds included. `.gitignore`: `*DEV-PRIVATE*.apk`. Tag: fix (Astra #2, #3).

## What this thread changed for the release
| # | Change | Tag |
|---|---|---|
| 1 | Built v49 b56 from 87bbbee5 (no source change) | asked |
| 2 | Packs and patches below | asked (needed for the art to reach phones) |
| 3 | This file, the directive audit, the final two-agent check, docs/RELEASES.md, approval record | asked (release process) |

## Asset packs and patches (releases branch, channel-stable seq 5)
Chain kept: art-1, wrecks-2, wrecks-54-1 (build 54), art-2, stages-2, stages-3, art-3, wrecks-55-1 (build 55), stages-4. New:
- `stages-5` (build 0): the 8 X-0 stage files (dev_prototype_stage2..5 + stage4/5 _hull and _skull), 2,602,864 bytes.
  Nothing else in work/packart_stages changed since stages-4.
- `wrecks-56-1` (build 56): Crimson Throne v2 overlay re-shipped for build 56 (`--wreck-overlay`; same 4 files and bytes as
  wrecks-55-1), 2,050,744 bytes.
- Patches: v48->v49 1,941,391, v47->v49 6,371,198, v46->v49 10,860,940 bytes.

## Download sizes for players
- v48 phone with its packs: game patch ~1.9 MB, then stages-5 + wrecks-56-1 = ~4.7 MB.

## Pack notes shown in game
- stages-5: "DEV Prototype X-0 forms" / "Formas del Prototipo DEV X-0"
- wrecks-56-1: "Crimson Throne wreck redraw" / "Restos redibujados del Crimson Throne"

## Rules the directive audit checks (additions to audits/v48-directive-sources.md)
- Doomsday caps since #89: titans / bosses-capitals-flagships unchanged (alien titan 15/20, Spartan 10/15, other titans
  7/10, CCEF half); every other ship takes a lethal hit (was 100k dmg/s). Never the player, co-op allies or stand-ins.
- X-0 forms (owner 2026-12-16): Astra designs the stages; s5 skull around the doomsday weapon; free switching with no
  resources; balance and details left to Astra. Art kept exactly as approved (nose up, skull at the stern, never flipped);
  on IV/V the skull swivels 180 degrees quickly to face forward when the doomsday fires and swings back; IV/V get looping
  green electric sparks (IV fainter than V). Stage art in the stages pack, not the APK.
- DEV build every release, owner-only, never staged, published or put on the update channel.

## Open items (not fixed in v49)
Carried from v48: see `audits/v48-release-changes.md` "Open items". New from #91 (accepted nits): the skull can be missing
for a few frames until its texture uploads; the fifth form card overlaps slightly on landscape screens under ~350 dp tall.

## Emulator
REL9 on branch claude/project-thread-ndninu (6f7a2050): released v48 + v48 packs (test channel rel48, seq 5003) -> test
channel rel49 (seq 5004, same files as the release) -> in-game update to v49 (versionCode 1056) -> packs -> chain live,
wrecks-55-1 pruned for build 56. Result: PASS, run https://github.com/JosePriet/docker-android/actions/runs/49894756148
("EMULATOR REL9 OK", scenario exited 0).
REL9 binaries (v49 APK, packs, patch) were removed from the branch after the run and the workflow pin restored to REL7;
the run's evidence is in the run log and on emulator-results. To rerun REL9, restore them from 6f7a2050.
