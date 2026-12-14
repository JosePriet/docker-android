# v73 Crucible stern-vent animation: changes (2026-12-14)

Source: owner note 2026-12-08, Hull Redo Review page, `notes/ironclad-ironclad_capital_1`: "ok, now it looks fine, I like it the propulsion system could have a short animation that shows those vents opening to allow the fuel inside to burn and visually show the effect of the engine's fire." Frozen 2026-12-08 (freeze exception list), unfrozen by the owner 2026-12-14 16:46 UTC.
Branch claude/project-thread-9fsdqm (from sc-mod-workspace c88513ed). No release, no VERSION bump. Visual only: no stats, damage, speed or AI change.

`ironclad_capital_1` (Crucible) flies as the Ironclad police capital (pol_ copy) and wherever the Ironclad roster uses it; it is not a player hull.

## Changes
| # | Change | Tag |
|---|---|---|
| 1 | New `scripts/gen_vent_anim.py`: makes the animation from the hull art itself (no new outside art). Three stern louvre grilles (left, centre, right; measured slat rows 6 / 7 / 6). 6 louvre frames `ironclad_capital_1_vent_01..06`: each slat folds toward its lip (hinge), up to 82% of its face, darkening as it tilts; the opened rows show a dark burner throat. 6 matching additive fire layers `_ventfire_01..06` (fire only in that frame's gaps, hotter at the vent centre line and stern end, flame tongues from a fixed noise). 1 additive bloom `_ventglow`. 13 lossless WebP on the 1024 hull canvas, 119 KB total, in `work/modart` (APK, like the hull and its `_glow_e`). | asked |
| 2 | New `ModVents`: per ship, louvres open when the hull thrusts (thrust >= 0.5; NPCs report 1.0 under thrust, 0.15 idle) in 0.35 s, fold shut in 0.7 s when idle or dead; smoothstep ease, adjacent frames crossfaded. Fire flickers (sine + random); bloom scales with openness. Enemies burn a little redder, like their engine glow. | asked (timings: my pick, "short animation") |
| 3 | Ignition: as the louvres pass half open, one fire puff + sparks at each vent (once per opening). While open past 60%, flame tongues (`fx_flame` particles) trail astern from a random vent, 180-320 u/s. Both skipped on the Low visual quality setting. | asked ("show the effect of the engine's fire"; amounts my pick) |
| 4 | Hook: `ModLive.layers` calls `ModVents.draw` after the light mask and before the engine glow (`_glow_e` lamps stay on top). Missing art draws nothing. | asked |
| 5 | Police copy: `ModPoliceGen.COMPS` gains the 13 names. Police louvres (`pol_..._vent_0N`) are made by laying the frame over the hull and running the same livery as the police hull (`hull` + `accent`), keeping only the frame's pixels, so the louvres match the police paint. Police fire and bloom go through `glow()` (police engine blue, like their `_glow_e`). Generated once and cached like every pol_ asset. | asked (police colours: my pick) |
| 6 | JVM test `VVent` (work/dtest): timing, frame-gap cap, names, police split/make/alpha/colour, listing. build.sh runs it; check.sh requires `VVENT VALUES-OK` for build 53+. | not asked (test) |

## Not changed
- Citadel tank stats (frozen), Ironclad armour, sub-turrets, all balance numbers.
- Other Ironclad hulls: the note is on the Crucible only.

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS (all JVM tests incl. VVENT VALUES-OK). Test APK 73.40 MB, sha256 c4c64901...643a6c, copy space-corsair/v73-vents/space-corsair-v73-vents-test.apk (not a release).
- Frame previews (composited offline: closed / 1/3 / 2/3 / open): space-corsair/v73-vents/crucible-vents-frames.png; police copy rendered through the real ModPoliceGen code: crucible-vents-police.png.
- Two-agent check skipped (small visual change, owner rule).
- Needs the emulator / phone: timing feel, flame tongue amount, police copy look in game.
