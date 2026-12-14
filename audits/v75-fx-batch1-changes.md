# v75 FX batch 1: cross-faction systems (2026-12-14)
Owner picks on the visual FX page (db fxpicks; notes win over radio picks), FINAL-PLAN.md Batch 1 items 1-3. Branch claude/project-thread-zsuwjf from sc-mod-workspace d054c844 (batch 0 merged). Visual only: no damage, speed, shield or other number changes. New class ModShipFx; GLES 1 sprites only, no new art, no pack change.

| # | Change | Asked |
|---|---|---|
| 1 | Player shield shell dents at the impact point (up to 7% inward, deeper for heavier hits: 12.5% of capacity in one hit = full dent) while the far side bulges 2%, for the 520 ms ripple. | #1 C note: "solid bubble that can bend on impact" |
| 2 | Player shield break: when the charge hits zero the 12 segments shatter in sequence from the last impact point round both sides to the opposite point (650 ms); each flashes as it breaks. Regen/reboot unchanged (relights behind the pulse, then bubble behaviour again). | #1 note: "breaks sequentially from the point of impact till it disappears from the opposite side" |
| 3 | Shards: 3 shield-tinted shards fly off each breaking segment, only Battleship/Titan/Capital, High quality, Large-only gate (batch 0 load ladder). | plan: "Large tier gets shards" |
| 4 | Big NPC shields (ModV34 bigShield): ripple at the impact point and the same sequential break wave when they collapse. | #1 (cross-faction) |
| 5 | Speed ring: pops ONCE per sector, the moment the player's ship first goes past the top speed it reaches without boosters (learnt in flight, at least 1.5 s of flight first; 8% margin). After that a faint double ring stays behind the engines while above that speed. Boosting below the cap never pops it. | #2 B note |
| 6 | Steering trails: Cruiser and bigger hulls (size class 2+), player and NPC, show thin short side trails at bow and stern thrusters while turning (smoothed turn rate) instead of the vent puffs. Smaller hulls keep the puffs. Kre'tari (alien art) unchanged. | #2 note: "thinner, smaller trail ... bigger ships manoeuvre smoothly" |
| 7 | Red emergency lighting: under 25% hull the hull light layer turns red with a slow pulse (not on alien art). | #3 C |
| 8 | Fault light: under 12% hull a blinking amber-red light near the bridge. | #3 C ("fault light at critical") |
| 9 | Glowing seams: along the hull's own wreck break lines (overlaps of neighbouring pieces in ModWreckData, up to 6 per hull), from 60% hull down, brighter on the side where the damage lands (running average of hit points), coloured by the last damage family (heat orange, arc cyan, spines green, kinetic dull red). Hulls without wreck data get none. | #3 note: seams align to the damage and to the wreck break lines |
| 10 | Burn (scorch) decals only when 25%+ of the recorded damage came from heat families (rail, artillery, blaster, disintegrator, laser, missile, lance). Cracks and ember glows unchanged. | #3 note: burns only for heat damage |
| 11 | Barrel heat: per shooter up to 4 mounts (matched by muzzle position); a shot under 450 ms after the previous one on that mount adds heat, heat decays with a 1.2 s time constant; glow shows from 0.28 heat (red to yellow-white). Guns with 1-2 s pauses never reach it. | #3 note: overheat only for continuous fire |
| 12 | JVM test VFx1 (break order, dent, ring once per sector, seams, heat families, barrel heat); build.sh runs it, check.sh requires VFX1 VALUES-OK for build 53+. | not asked (test) |

Numbers I picked (tell owner): dent 7% / bulge 2%, break 650 ms, ring margin 8% over the learnt cap, emergency under 25%, fault under 12%, seams from 60% hull, burn share 25%, continuous fire = under 450 ms between shots.
Quality: Low = only the emergency tint; Medium = all but shards; High = all. Every new glow is ModFx.cosmetic (batch 0 cap can drop it).
Not in this batch: #4 moving parts (owner has not saved picks on the per-hull parts page yet). Glow pulse on fire already existed (v59 item 7), unchanged.

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS (all JVM tests incl. VFX1 VALUES-OK, VBUD VALUES-OK). Test APK 73.41 MB (under 90), sha256 c6203b77605645018acb7e2dbc95290fe4005ab3a9aae0f4359510d2891c963e, copy space-corsair/v75-fx-batch1/space-corsair-v75-fx-batch1-test.apk (not a release).
- Two-agent check: audits/v75-fx-batch1-two-agent-check.md.
- Needs in-game: the look of the dent and break, whether the ring fires at the right moment on each hull, steering trail positions on big hulls, seam placement on each hull.

## Verify-1 fixes (audits/v75-fx-batch1-verify-1.md)
- Break wave now shows when a reboot starts on the same frame (the normal case); the reboot relight shows behind the wave.
- Speed ring: no cap learning for 3 s after a boost (coasting down no longer raises the learnt cruise speed). VFx1 covers it.
- Barrel heat: a new muzzle no longer inherits another mount's heat. Steering trails have their own catch. Emergency tint and seam colours reuse static arrays.
- Not changed: "killing hit never sets breakDeg": ModLive.hit runs before applyDamage, so the shield is still above 0 on the killing hit and impact() records it.
- Cross-check fix: Low quality now really draws only the emergency tint: no dent, no break wave (v30 fizzle as before), cruiser+ hulls keep the vent puffs, scorch decals as before.
