# v78 FX item 4: moving parts (2026-12-15)
Owner picks saved on the "Moving parts review per hull" page (db partspicks) for 10 hulls; FINAL-PLAN.md item 4 (Batch 1, built last because it waited for the per-hull review). Branch claude/project-thread-zsuwjf, from sc-mod-workspace c82f1108. Visual only, no new art: every moving part is a sub-rectangle of the hull's own texture drawn over itself and moved (new class ModParts).

| Hull (art) | Moves (owner pick A) | Trigger |
|---|---|---|
| Monolith (monolith) | 3 turrets recoil; 2 side hangar hatches slide open; 5 nozzles gimbal | shot; boost or skill; turning |
| Tempest (tempest) | 3 turrets; central vent grille opens; 6 nozzles | shot; boost or shot; turning |
| Imperator (imperator) | 3 turrets; wing plates hinge open; forward missile pod hatches open; 4 nozzles | shot; boost; shot; turning |
| Wraith (wraith) | 3 turrets; canopy shutter; side wing blades hinge; 6 nozzles | shot; high speed; boost; turning |
| Bastille (bastille) | 3 turrets; canopy shutter; 2 square hatches open; 6 nozzles | shot; high speed; shot; turning |
| Pillager's Due (secret_reaver) | 6 turrets; nose claws spread; maw glow swells; 6 nozzles | shot; shot; shot; turning |
| Leviathan (leviathan, form I) | nose prongs spread; 6 gun rings recoil; rear hatch opens | player doomsday charge/fire/overcharge; shot; doomsday |
| Nebula Moth (moth) | 6 wing louvres open like gills; wing tips flutter; 3 spine guns recoil; 6 nozzles | boost; always (slow); shot; turning |
| Spartan flagship (cap_spartan) | 8 turrets; command module shutter; side panels flick open; 6 nozzles | shot; high speed; skill or shield recharging; turning |
| Citadel (spartan_capital_1 + _stage2) | 3 turrets; 4 amber bay doors open; 2 engine pads gimbal | shot; drone wing launch (doors only); turning |

Police copies (pol_*) share the parts. Low quality: none; skipped while ModVfx.largeOk() is false or under 250 sprites of frame budget remain; glows are ModFx.cosmetic.
Hotspots: page coordinates are fractions of the page's cropped image; converted to the 1024 canvas from each art's opaque bounding box, nozzle positions measured from the art (the page marked 3 of 6 on several hulls). Citadel: the page image is not the shipped art, so its parts were placed by hand on form I and s2 (the only kept stage).
Static by owner pick (B): Monolith feather plates, Tempest side slabs, Leviathan anchor rings.

Not built (owner notes that add gameplay; feature freeze): extra drones on Leviathan / Monolith / Citadel / Moth, missiles launched from the Bastille hatches, Imperator missile-rod reload. Not built (no saved picks yet): Crimson Throne (base, s1, s5), Foundry Sentinel, 6 other flagships, Helion titan, Warden titan, Kre'tari Carapace. Refit stages: none except Citadel s2 (their art differs from the page; needs their own hotspots).

Numbers I picked (tell owner): recoil 170 ms (staggered 45 ms per mount), open 0.18 s / shut 0.5 s, plates 7 degrees, claws 9 degrees, flutter 3 degrees, nozzles up to 8 degrees, hatches held open 0.65 s after a shot, 1.8 s after a drone launch.

## Hooks
- ModLive.layers: ModParts.draw before the hull light layer. ModLive.fired: ModParts.fired. ModSkill.cast: ModParts.skill. ModAegisDrones refill: ModParts.launch. ModTitan.overcharged (read only).

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS, new JVM test VParts (VPARTS VALUES-OK). Test APK 73.35 MB, sha256 e7fecb3339cd08a3a6bc9aa1fe8021e716ab8b157be36e151a1f6cd0f4fd9ad6, copy space-corsair/v78-moving-parts/space-corsair-v78-moving-parts-test.apk (not a release).
- Two-agent check: verifier (Sonnet) found no blocking bugs; applied its fixes (no turn spike after an off-screen gap, NPC canopy shutter only while speeding up past cruise, flatNext reset). Cross-check (Sonnet) matched code to this table, found no gameplay or crash path; applied its budget guard. Report: audits/v78-moving-parts-two-agent-check.md.
- Needs in-game: every part's alignment over the hull (copies must sit exactly on the art), feel of each trigger, NPC boost detection (speed surge).
