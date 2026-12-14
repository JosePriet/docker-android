# v74 FX batch 0: quality tiers + additive glow cap (2026-12-14)
Owner pick 13 B on the visual FX page (no note), FINAL-PLAN.md Batch 0. Branch claude/project-thread-7m4rcy from sc-mod-workspace 05847a08. Builds on the v59 Visual quality option and frame-time watch (ModVfx); nothing replaced.

| # | Change | Asked |
|---|---|---|
| 1 | Low = one local layer per cue: impact = one small flash, ship death = the flash only. Before: Low drew none of the v59 layers. | pick B (A rules) |
| 2 | Medium = short ribbons and flipbooks: short shot streak (about half the High tail), half-length engine ribbons on up to 7 other ships (before: player only), fireball flipbook on every class at 75% length (before: cruisers up). | pick B |
| 3 | High = second layer (unchanged) + chip burst on the featured Large ship: 3 armour chips (pack art fx_armour_chip_*, sparks if the pack is missing) on hits, every 140 ms, on one hull: the hit Battleship/Titan/Capital s4-s5 nearest the player (held 1.5 s). | pick B |
| 4 | Additive cap: ModFx meters the on-screen area of every additive sprite each frame. Only cosmetic layers (particles, timed flipbooks, ModVfx halos, tails, ribbons, crack glows) can be dropped: soft glows (fx_glow) past 2.1 screen-areas, all cosmetic past 3.0. Shots, shields, hull lights, telegraphs are counted, never dropped. | pick B ("about 3 screen-areas") |
| 5 | Load ladder (1 s fps windows): under 45 fps twice = Large-only layers off; under 30 twice = also cap 2.0 / soft 1.4; 50+ fps three windows = one step back. Large-only layers also go off for 45 frames after any frame past the soft line. Never changes the player's setting; the slow-frame prompt is unchanged. | pick B ("Large-only dropped first") |
| 6 | ModShots size tier uses the same Large-only gate (Medium look under load). | follows 5 |
| 7 | JVM test VBudget (area clip, cap verdicts, ladder); build.sh runs it, check.sh requires VBUD VALUES-OK for build 53+. Emulator log line adds load / additive screens / drop counts. | not asked (test) |

Numbers I picked (tell owner): soft line 2.1 screens, loaded cap 2.0/1.4, fps lines 45/30/50, hold 45 frames, chip gap 140 ms, featured hold 1.5 s.
Known: CCEF/Elite warp-in particles and flipbooks are cosmetic for the cap, so they can drop only when over 3 screens of additive glow are already on screen.

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS (all JVM tests incl. VBUD VALUES-OK). Test APK 73.40 MB (under 90), sha256 4811ec0944a828d3170d8d221a57056eb582d6fd0bd08dbbe72d2da0ed0cbca2, copy space-corsair/v74-fx-budget/space-corsair-v74-fx-budget-test.apk (not a release).
- Two-agent check: audits/v74-fx-budget-two-agent-check.md.
- Needs in-game: feel of each tier, whether the cap ever bites in big fights, chip burst look. No new art, no pack change.
