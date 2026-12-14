# v77 FX batch 3: skill cast sequence (2026-12-14)
Owner pick 12 B on the visual FX page (no note), FINAL-PLAN.md Batch 3. Branch claude/project-thread-zsuwjf-b3, based on the batch 2 branch claude/project-thread-zsuwjf-b2 (PR #43, itself on batch 1 PR #42). Visual only; no new art.
Already there since v59 (items 4-5) and kept: Overload Burst charge ring, cast screen flash, Bulwark ring, cooldown sweep ring on the skill button, cut-in banner with the hull's own art and the skill name, Settings switch "cut-in" to turn banners off.

| # | Change | Asked |
|---|---|---|
| 1 | Common charge ring: Lock-On Barrage and Bulwark Field telegraphs now also show the ring closing in on the hull (Burst had it). | 12 B (A part: charge ring) |
| 2 | Ring blast at cast for Lock-On Barrage (Burst and Bulwark already had one). | 12 B (A part: ring blast) |
| 3 | Cut-in banner edges and portrait glow use the hull's faction colour (ModCapitals faction colours) instead of the skill colour; the doomsday banner (ModTitan) too. | 12 B: faction-tinted banner |
| 4 | Skippable: a tap on the skill button while the banner shows sends it straight to its slide-out (that tap does not queue a cast). Settings switch unchanged. | 12 B: skippable + setting |
| 5 | Faction skill: a Large (Battleship+) Kre'tari hull entering its dimension shift gets the same sequence (charge ring, flash, ring blast, banner "DIMENSION SHIFT", existing ES string). Helion cloak is a timed passive (every 14 s in combat), so no banner for it. | 12 B: "faction skills" |

Not picked: slow-motion finish (C). Banner art: the existing drawn banner is used (dark band, coloured edges, hull portrait); no Gemini banner art needed for now.
Numbers I picked (tell owner): faction-cast ring 350 ms, ring blast 520 ms.

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS (all JVM tests incl. VFX1, VFX2). Test APK 73.41 MB, sha256 ccfe305ca91e169a5f299a37a3aaf10654a27d0560dc71cbc3007ba94dedfab0, copy space-corsair/v77-fx-batch3/space-corsair-v77-fx-batch3-test.apk (not a release).
- Two-agent check: skipped (small change, about 70 lines in ModSkill; owner rule: big code changes only).
- Needs in-game: banner tint per faction, skip tap feel, Kre'tari shift cast.
