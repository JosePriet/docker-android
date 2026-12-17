# Launch covers, redo round 1 (owner review 2026-12-17)

Model: GPT-6.3 Astra, effort Low (owner pick). Image tool as before. Read ART-BRIEF-1.md first; everything there still holds
(no text, landscape, left 40% calm and dark, style reference = style only). Previous outputs and prompts: branch gpt-results,
31-launch-covers/ (cover_*.png, NOTES.md). Write redo outputs to 31-launch-covers/redo1/ with the same names and a NOTES.md;
commit each image as soon as it is done.

## The main fix: weapons
Owner: "the weapons are all... the same". Every hero carried a generic triple-barrel block. Use the FACTION turret, not the
hull-specific turret (hw_turret_<ship>.webp are near-identical triple-barrel blocks; ignore them). Load these from
docker-android branch claude/project-thread-vc8jch, work/modart/:

| Faction | Ships in this batch | Main turret | Missile/pod art |
|---|---|---|---|
| Crimson Reavers | Bloodforge (cap_reaver), Crimson Throne, Pillager's Due (secret_reaver) | hw_turret_cap_reaver.webp | hw_missile_crimson_throne.webp, hw_missile_secret_reaver.webp |
| Spartan Republic | Leviathan, Monolith | hw_turret_cap_spartan.webp | hw_missile_leviathan.webp, hw_missile_monolith.webp |
| Ironclad Militia | Imperator, Tempest, Ironclad enemies | hw_turret_cap_ironclad.webp + sub-turrets | hw_missile_imperator.webp, hw_missile_tempest.webp |
| Varn Syndicate | Wraith, Bastille, Nebula Moth | hw_turret_cap_varn.webp | hw_missile_wraith.webp, hw_missile_bastille.webp, hw_missile_moth.webp |
| Helion Combine | Helion enemies | hw_turret_cap_helion.webp | |
| Kre'tari Brood | Kre'tari enemies | hw_turret_cap_kretari.webp | |
| Frontier Authority | Warden enemies | hw_turret_cap_warden.webp | |

Rules for every cover:
- Each turret on the hero tracks and fires at a DIFFERENT target (no parallel barrels all pointing the same way).
- Ironclad ships (Imperator, Tempest, the Ironclads fighting the Wraith) show their small sub-turrets, about 45% of a main
  turret, visible and shooting: 4 on cruisers and smaller, 6 on Tempest / battleships, 8 above battleship
  (source: src/java/fr/testudo/spacecorsair/mod/ModIronclad.java). Sub-turrets chip at small craft and shoot down missiles.
- Enemy ships carry their own faction turret from the table.
- Every ship in frame must be a recognisable in-game design (owner could not recognise some ships in the Bloodforge cover).
  Use in-game sprites only: work/modart/<name>.webp and work/packart_stages/modart/<name>_stage5.webp.
- Stations: do NOT use the in-game outposts (poi_*.webp) as reference. Design original, much cooler stations: large
  orbital fortresses, shipyards with gantries, ring habitats, armoured citadels. EVE Online stations / citadels and
  similar concept art may be studied for scale and pose only (owner OK); never copy a specific design.

## Per cover

1. **cover_bloodforge** (owner: "looks slick, I like it"). Keep the composition. Change: Reaver faction turrets; give it
   the Reaver blood aura (refs work/packart/modart/fx_reaver_aura_violent.webp, fx_reaver_aura_build.webp): a dark red
   bloody haze around the hull. It is taking damage and repairing itself by pulling torn parts from the ships it has
   destroyed in frame: streams of wreck fragments drawn toward damaged hull sections, glowing red seams where they fuse.
   Bloodforge has no refit stages; cap_reaver.webp is its final form. Make every other ship a recognisable in-game ship.
2. **cover_leviathan** (owner: "looks good"). Keep the shield-tanking idea. Change: Spartan faction turrets, each aiming at a
   different Reaver. Add many SMALL Spartan missile pods along the hull (cover-only addition; much smaller than the main
   turrets but recognisable), some launching interceptor missiles at the small craft the big turrets cannot track.
3. **cover_throne**. Reaver faction turrets and the blood aura (as Bloodforge). Replace the station with a much bigger
   original station design that fills more of the right side, being torn apart, to show the Throne's destructive power.
4. **cover_monolith** (Phoenix). Owner thinks the render shows the s4 look. Use monolith_stage5.webp (mechanical phoenix,
   feathered wings) and show the wings FULLY OPEN, flames raring to go, the hull turned golden from the heat, with the s5
   heat aura (refs work/packart_stages/modart/monolith_stage4_hull_aura.webp, _wingL_aura, _wingR_aura, _hot; s5 is the
   stronger version). Spartan faction turrets.
5. **cover_moth**. New concept: seen from below, upside down from a civilian's POV on a space station (or above a city),
   so only the underbelly and sides of the Moth are visible, huge, filling the sky. A swarm of ships pours out of its
   hangar bays (Halo-style fleet deployment within minutes). Varn faction turrets. Moth has no S5 sprite; use moth.webp.
6. **cover_imperator** (owner: "fine"). Keep. Change: Ironclad faction turrets and the visible, firing sub-turrets.
   Replace the mining outpost with an original station design.
7. **cover_bastille**. Darker lighting overall. Varn faction weapons. Camera from the side, from a Reaver ship's POV, as if
   the viewer is part of the Reaver pack closing in to take the Bastille. The portal is visible to the side, with smaller
   Varn ships waiting by it for the Bastille to pass through while also defending it.
8. **cover_tempest**. No more firing at empty space: the Tempest alone with a small escort of Ironclad frigates
   (ironclad_frigate_1.webp), a showcase of its might. Ironclad turrets plus its 6 sub-turrets.
9. **cover_pillager**. Side view. The Pillager's Due rams clean through a Spartan hull that is shown fully wrecked and
   splitting in half (think of the Halo moment where a ship warps in and rams straight through an enemy capital ship). No
   turret shooting the rammed ship. Reaver faction turrets on the Pillager.
10. **cover_wraith** (owner: "hits right"). Keep. Change: Varn faction turrets; its two rear sliding doors are its twin
    missile launchers (ModShips: twinMissiles; ModHardpoints MISSILES pads at the stern): show both doors open with
    missiles (hw_missile_wraith.webp) launching. The Ironclad ships it fights get Ironclad turrets and sub-turrets.

Order: 1, 4, 2, 3, then the rest. After 1 and 4, stop and report the commit SHA for review.

## Owner review of redo1 (2026-12-17 18:10 UTC)

**cover_monolith: keep everything** (pose, open wings, gold heat, fire aura, background) except the weapon:
- Replace the three cannon turrets with the Monolith's unique weapon, the **Phoenix Lance**: ONE turret on the front pad
  (the Lance replaces all other turrets), firing a held, continuous stream of molten plasma (lava orange RGB 255/107/20
  body, white-hot core, crust flecks, flames licking off the sides of the stream, muzzle bloom, molten splash at the
  impact). Refs: work/modart/icon_phoenix_lance.webp (weapon look), work/packart/modart/fx_lance.webp and
  vfx_lance_core.webp (beam look); behaviour in src/java/fr/testudo/spacecorsair/mod/ModLance.java.
- The stream is focused on ONE Kre'tari ship of the same class (battleship) that is attacking it, its hull glowing and
  melting where the stream hits. Use codex/onboarding/ref-kretari-battleships.png (kt_battleship, kretari_battleship_1).
  Smaller Kre'tari ships can stay in the background.

**cover_bloodforge: keep the composition** (owner likes it) with two fixes:
- Turrets did not change enough. Copy work/modart/hw_turret_cap_reaver.webp closely: a big round segmented rust-red
  armour ring with dark iron segments and orange-lit vent slots around its rim, a heavy rectangular central block, and
  TWIN thick long barrels with stacked orange glowing coil bands along them and dark muzzles. Each of the 8 still aims at
  a different target.
- The enemy ships are invented. Use only the real Spartan designs on codex/onboarding/ref-spartan-roster.png
  (spartan_frigate_1, bastion, hornet, mantis, verdant, secret_spartan, spartan_capital_1; S5 art where it exists), each
  carrying hw_turret_cap_spartan.webp. Keep them recognisable at their size.

## Owner review of v2 (2026-12-17 19:00 UTC): turrets are oversized

Owner: "the turrets are way oversized when compared to their in-game counterparts". This applies to EVERY cover.
- In game a turret sits INSIDE its socket ring on the hull: diameter about 9% of the hull's length, never larger than
  the socket. Scale references (sprites with turrets at true in-game size): codex/onboarding/ref-scale-bloodforge.png,
  codex/onboarding/ref-scale-monolith-s5-lance.png. Match these proportions in perspective.
- **cover_monolith_v3**: keep v2 exactly (Lance stream on the Kre'tari battleship), but shrink the Lance turret to fit
  inside the front socket ring as in the scale reference. The molten stream stays big and dramatic; the gun does not.
- **cover_bloodforge_v3**: owner preferred v1. Start from v1 (its composition and its enemy ships), keep the closer
  Reaver turret design from v2, and shrink all 8 turrets to in-game size inside their socket rings.
