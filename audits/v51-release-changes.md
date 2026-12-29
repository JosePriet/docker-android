# v51 release: changes (story movies, ship angles, doomsdays, stations, police titans, 2026-12-29)

Owner approval to publish: decision cards 2026-12-29 02:39 UTC, "Publish v51 after the checks", and 02:52 UTC, "Fix first, then publish".

Build: v51, build 59 (versionCode 1059), public APK (no DEV key), source 0c48debc (`sc-mod-workspace` 22576f36 plus the fix commit).
`space-corsair-mod-signed-v59.apk` (staged as `space-corsair-mod-signed-v51.apk`), 74,488,352 bytes (limit 90,000,000), sha256
573c7cc1464683375b241732109e4e5082b09cb6961465ad4f6f36b0d7ee0dd7, signer pin 19f4639f...
`MODVER_NAME=v51 bash scripts/check.sh 59` PASS. Previous public release: v50 (build 57, 713677ae; same game code as 808c1a25).

## What is in v51 (merged into sc-mod-workspace since v50; every merge was the owner's tap)
| PR | Change | Record |
|---|---|---|
| #101 | v50 release index; no game code | docs/RELEASES.md |
| #102 | Dev test kit: battle test, test range, damage meter, speed 1-4, crash-safe queue. Only in the hidden test profile | PR #102, `tests/testkit/` |
| #103 | Doomsdays reach hostile flagships and police titans and deliver their full % cap | `audits/v99-doomsday-flagships-changes.md` |
| #104 | Launch flow: clean hand-over to the prologue fight, no white window, steadier story movies | `audits/v99-movie-handover-changes.md`, `audits/v98-cinematics-changes.md` |
| #105 | Covers pack 2: ship angles, Mantis cover, Bloodforge slides, two story movies (pack only) | `audits/v99-covers-pack-2-changes.md` |
| #106 | Claude Code hooks; no game code | `.claude/hooks/` |
| #107 | Other apps' music pauses during movies; leaving the game keeps the movie; two discarded angles removed | `audits/v99-movie-sound-angles-changes.md` |
| #108 | Doomsdays hit everything except allies | `audits/v99-doomsday-targets-changes.md` |
| #109 | Police titans less pushy; dimmer small-ship death flash | `audits/v100-police-titan-deathflash-changes.md` |
| #110 | Station turrets, resistance and doomsday damage by sector danger; repairs after 3 minutes | `audits/v99-station-danger-changes.md` |

#110 replaces the station rows of #108.

## What this release adds
| # | Change | Tag |
|---|---|---|
| 0a | Police titans use one skill at a time, at least 3 s apart, enrage included (`ModPoliceTitan.take`). Build 58 let every ready skill fire in one frame | asked (card 02:52 UTC) |
| 0b | Leviathan doomsday text, EN and ES: hostile ships are destroyed, ships that are not hostile lose 15%, allies are not hurt | asked (same card) |
| 1 | REL11 emulator scenario and its verdict (`tests/run.sh`, `tests/ci/verdict.py`, `tests/rel51/manifest.*`) | release process |
| 2 | This file, two-agent check, directive audit, docs/RELEASES.md, HANDOFF.md | release process |

## Asset packs and patches (releases branch, channel-stable seq 7)
Every seq 6 pack entry is kept. New:
- `covers-59-1` (build 59): all covers, 28 ship angles, slide list and both story movies, 55,813,566 bytes. "Covers, ship angles and story movies" /
  "Portadas, vistas de naves y vídeos de historia".
- `wrecks-59-1` (build 59): Crimson Throne v2 overlay shipped again (content equal to wrecks-57-1), 2,050,744 bytes.
- Patches: v50->v51 2,327,476, v49->v51 2,327,476, v48->v51 2,243,830 bytes, and build 58->59 2,205,560 bytes. v47 is no longer patched
  (last three releases rule); a v47 phone gets the full APK.
- Build 58 (sha256 ba48274b...) was given to the owner privately on 2026-12-29 and never published. It is also named v51; the build number
  makes the game offer 59.
- A v50 phone with its packs downloads about 2.3 MB, then 57.9 MB.

## Rules the directive audit checks (additions to the v48, v49 and v50 lists)
- Owner 2026-12-28: other apps' music pauses during movies and resumes after; Mantis and Pillager's Due views from below are out.
- Owner 2026-12-28/29: doomsday and station rules as listed in the #108 and #110 records; police titan rules in the #109 record.
- Owner 2026-12-25: art and movies ship with v51, not on v50. Both movies: Keep.
- Test kit extras stay and work only in the test profile (owner 2026-12-28 19:04 UTC).

## Known and left open
- Police titan lockdown cooldown stays 25 s; the owner was asked about 30 s.
- No in-game text shows the players' resistance to station turrets.
- Station hull is not synced in co-op.
- After Home and back during the first movie, the rest of it plays slowly in the emulator (30 to 45 s). Not measured on a phone.
- Everything listed as open in `v50-release-changes.md`.
