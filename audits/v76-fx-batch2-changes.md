# v76 FX batch 2: faction signatures (2026-12-14)
Owner picks on the visual FX page (db fxpicks; notes win), FINAL-PLAN.md Batch 2 items 5-11. Branch claude/project-thread-zsuwjf-b2, based on the batch 1 branch claude/project-thread-zsuwjf (PR #42, not merged yet). Visual only; GLES 1 sprites (hull light layers drawn as UV bands), no new art, no pack change. New class ModFactionFx; read-only accessors added: ModV34.shieldFrac, ModHelion.veiledAny, ModIronclad.armourFrac.

| # | Change | Asked |
|---|---|---|
| 1 | Spartan A: while a Large Spartan's shield recharges, blue arcs sweep from the bow round both flanks into a soft aura (every 1.1 s at most). Monolith aura hit reaction already exists (v38), kept. | #5 A |
| 2 | Spartan B: running lights = a slow blue-white band runs nose to stern over the hull's own light layer (4.2 s cycle, rest between passes, no flicker), only on hulls with a light layer; plating flashes 120 ms on hits. | #5 B + note (slow, identifiable light segments only) |
| 3 | Reaver A: a deep-red pulse travels along the red-lined light layer, period 2.6 s calm to 1.0 s at full drain ramp. | #6 A + note (through the red-lined segments) |
| 4 | Reaver B: drain return on Large Reavers: thin dark-red tether with 3 packets from the drained target, flare at the ship, 450 ms per drain. | #6 B |
| 5 | Reaver C: Large Reavers leak ember/blood-mist from the stern, the last wound weeps red light under 75% hull, s5 hulls' seams (batch 1) glow red-hot. | #6 C |
| 6 | Kre'tari C: light layer swells and fades (breathing), a violet vein wave runs along it (all sizes). | #7 C |
| 7 | Kre'tari A: Large Kre'tari regrowing: a pale seam closes over the last hit spot, then a violet pulse there. | #7 A |
| 8 | Kre'tari B: as a Large Kre'tari shifts (dimension shift), a violet hull silhouette peels sideways and vanishes (500 ms). D held. | #7 B (D held, owner) |
| 9 | Helion A: a facet light flashes gold at a hull anchor, a second answers 380 ms later, every 2.4-3.6 s (all sizes). | #8 A |
| 10 | Helion B: when a Large Helion's veil/cloak drops, a thin gold arc sweeps nose to stern and the light layer snaps back bright. | #8 B |
| 11 | Ironclad A: on hits (max every 250 ms) an amber edge flash and 2 dark chips thrown toward the impact side; when armour is under half, the hit spot glows hot. | #9 A |
| 12 | Ironclad B: when a Large Ironclad fires, 5 amber deck ports (hull anchors) flash in order, 70 ms apart. | #9 B |
| 13 | Ironclad C: the player's speed aura exists (v68); NPC Large Ironclads now get it too, growing with speed and armour lost. | #9 C |
| 14 | Warden A: twin narrow ribbons behind Warden ships stretch and shorten with thrust; a white tick flashes on the struck flank. | #10 A |
| 15 | Police / CCEF B: pinlights at the hull flanks, police alternate red/blue every 0.4 s (regular, no strobe), CCEF paired cyan double pulses; the near-side light double-pulses on a hit. Existing light bars unchanged. | #10 B |
| 16 | Varn C: gold motes stream from wrecks and loot within 4 hull widths into a Large Varn ship's maw (2 every 160 ms). Loot and wrecks do not move. | #11 C |
| 17 | JVM test VFx2 (faction ids, slow chase, pinlight patterns); build.sh runs it, check.sh requires VFX2 VALUES-OK. | not asked (test) |

Rules: Low quality = none of this; Large items need Battleship/Titan/Capital and the batch 0 Large gate; every glow is ModFx.cosmetic. Police and CCEF ships get only the police look, not their faction's.
Numbers I picked (tell owner): running-light cycle 4.2 s, Reaver pulse 2.6 to 1.0 s, facet answer 380 ms, spall every 250 ms, port step 70 ms, police 0.4 s per colour, CCEF double pulse per 1.2 s, Varn range 4 hull widths.

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS (incl. VFX1, VFX2, VBUD). Test APK 73.41 MB, sha256 3ffe0a14320e4d654dfd1c3004bd9ee0c38fd3a6b5e1d71eb4c99bf638898bc1, copy space-corsair/v76-fx-batch2/space-corsair-v76-fx-batch2-test.apk (not a release).
- Two-agent check: audits/v76-fx-batch2-two-agent-check.md.
- Needs in-game: each faction look, band positions on each hull's light layer, pinlight positions on police hulls.

## Verify-1 fixes (audits/v76-fx-batch2-verify-1.md)
- Every ModFactionFx entry (over, hit, fired, drain) has its own catch; the quality and map checks moved inside it; varn() checks for a null level.
- Bone knit only on a regrowing wound (life rising under 98% within 20 s of a hit), at most every 4 s; no longer fires on passive regen or at hull centre.
- Pooled respawns with another faction start from fresh state (no false heal flash, no stale wound light). A ship first seen already shifted or veiled no longer plays the shed / veil break.
- hit() uses its own temporary vector; the light-layer name is cached and only built for factions that use it.
