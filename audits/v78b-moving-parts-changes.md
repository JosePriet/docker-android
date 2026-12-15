# v78b FX item 4: moving parts, the other 13 hulls (2026-12-15)
Owner finished the parts review for all 23 hulls (page db partspicks; plan space-corsair/proposals/visual-fx/PARTS-PLAN.md). The first 10 are in v78 (PR #47, merged). Branch claude/project-thread-zsuwjf from sc-mod-workspace 0c42fcd9. Visual only. The 10 v78 hulls checked against PARTS-PLAN.md: match.

| Hull (art) | Moves (owner pick A) | Trigger |
|---|---|---|
| Crimson Throne base (crimson_throne) | nose hatch, 6 gun recoil, furnace louvres open with glow | shot or player doomsday; shot; shot or doomsday |
| Crimson Throne s1 (crimson_throne_stage1) | nose hatch, 5 gun recoil, furnace louvres | as base |
| Crimson Throne s4/s5 (crimson_throne_stage4/5, one set) | nose cap, 6 gun recoil, chevron furnace plate opens | as base |
| Reaver flagship (cap_reaver) | the two outer nose spikes spread, centre spike slides out, furnace drum grille opens, 6 turret recoil | shot |
| Foundry Sentinel (secret_ironclad) | 6 barbette recoil, 2 central deck vents open | shot (copies follow the armoured / stripped look) |
| Ironclad flagship (cap_ironclad) | 4 corner towers sweep slowly (15 degrees), 6 barbette recoil | always; shot |
| Kre'tari flagship (cap_kretari) | 6 weapon mouths dilate, heart cluster breathes, side bone blades flex slightly; stern tentacles = the existing 8-frame appendage loop | shot; always; always |
| Kre'tari Carapace (kretari_battleship_1) | 4 maws dilate, claw-legs sway (wider and quicker at boost), rear glow sacs breathe | shot; always; always |
| Varn flagship (cap_varn) | 6 cargo bays slide open, bridge canopy shutter, 6 turret recoil | harvest pull active; high speed; shot |
| Helion flagship (cap_helion) | 2 solar discs turn (one turn per 30 s, counter-rotating, slight tilt), core sun breathes, lower fins hinge, 8 gun recoil | always; always; boost; shot |
| Warden flagship (cap_warden) | 10 turret recoil, central hangar slats open, 7 nozzles gimbal | shot; drone launch or skill; turning |
| Helion titan (helion_titan_1) | stained-glass wings tilt open, amber crystal breathes, 6 gun recoil | boost; always; shot |
| Warden titan (warden_titan_1) | horn prongs spread, 2 ring thrusters spin up with speed, side bay frames open, 4 gun recoil | player doomsday; always; skill or boost; shot |

Static by owner pick (B): Crimson Throne shoulder plates and spines, Reaver flagship hull side spikes, Foundry Sentinel armour slabs and engines, Ironclad flagship command tower and engines, Kre'tari Carapace nose spike, Helion titan tip blades.
Not built: Varn tractor arm (owner: leave it, no arm); gameplay notes (Warden flagship drone ship, Warden titan overcharge; the side bay frames open on skill or boost only as a visual). Monolith / Leviathan / Citadel / Moth drones, Bastille hatch missiles and the Imperator missile rod stay out as in v78.

New motions: SWAY, SPIN (round cutouts), SLIDE, STATIC (the solar-disc spar is redrawn over the turning disc), DILATE is now a scaled copy plus glow (also the v78 Reaver maw). Spinning parts use 8 round cutouts cut from the hulls' own art by scripts/gen_parts78.py (work/modart, 0.4 MB, lossless WebP, APK: flagships and titans stay in the APK); the disc cutouts carry the clean opposite spoke over the spar. Police copies skip the spin (cutouts carry the base colours); everything else is shared with pol_ art.
Hotspots: page coordinates converted through each art's opaque bounding box; the three titans' page images are the whole canvas, so they were mapped against the canvas and checked by overlay; towers, rings, discs and Helion gun mounts measured from the art.
Numbers I picked (tell owner): tower sweep 15 degrees over about 19 s, disc turn 12 degrees/s, rings 25 to 325 degrees/s with speed, sway 3 degrees (7 at boost), breathing 5% swell, shot dilate 18%.

## Hooks
- ModFactionFx.pulling (read only; set while the Varn harvest pull streams motes).

## Checks
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS, VParts extended (23 hulls, cutout names, spin helpers). Test APK 73.77 MB, sha256 e7a84bb5153414307021523f739ff6d2793cf0a4e15d10398c405a75511d22df, copy space-corsair/v78b-moving-parts/space-corsair-v78b-moving-parts-test.apk (not a release).
- Two-agent check: PASS after fixes, audits/v78b-moving-parts-two-agent-check.md.
- Needs in-game: alignment of every part, especially the titans and the spinning cutouts.
