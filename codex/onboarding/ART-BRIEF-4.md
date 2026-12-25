# Art brief 4: cover-picker angles for the other nine ships (owner picks 2026-12-25)

The owner compared the Bloodforge sets and chose **v3** for angles 1 and 2 ("looked cleaner and better"). The transparent
studio look of v4 is dropped. All nine ships follow the v3 look: gpt-results `32-cover-angles/cap_reaver_1_v3.png` and
`cap_reaver_2_v3.png` are the style references.

## Look
- Square 1024x1024 RGB PNG, one complete ship, about 80% of the width, 10% margin, nothing cropped.
- Painted volumetric 2.5D, worn metal, warm rim light, nearly black space with a faint diffuse glow in the faction colour:
  Reaver red, Spartan blue, Varn violet, Ironclad amber. No scenery, debris, other ships, trails, firing or text.
- No red or green navigation lights, even where the sprite has them.
- Engine faces glow only in `_2`, where the camera sees the stern.

## Angles
1. `_1` high 3/4 front: camera above and ahead, near bow toward the lower right, whole deck and near flank visible.
2. `_2` high 3/4 rear: camera above and behind, stern nearest at the lower right, bow receding to the upper left.
3. `_3` low 3/4 from below and ahead of the bow, looking up along the belly. Bow upper right, engines hidden. The visible
   flank uses the exact plates of the sprite, the belly is dark ribs and keel, no guns on the belly. Not a side profile.

## Inputs, for every generation
`codex/onboarding/angle-refs/<ship>.png`: the in-game sprite with its turrets already placed at game scale (left) and the
turret close-up (right; Ironclad also has the small rotary sub-turret under it). It is the authority for silhouette, colours,
turret count, position and size. Then the v3 style reference. For `_2` and `_3` also attach the finished `_1` of the ship.

| Ship file id | Name | Faction | Main turrets | Must be recognisable |
|---|---|---|---|---|
| leviathan | Leviathan | Spartan | 6, three per side | long dark hull, gold frame, amber spine, outer side rails, 3 blue engines |
| monolith | Monolith | Spartan | 3 across the front | white and gold phoenix, two feathered wings, feathered tail, blue seams |
| crimson_throne | Crimson Throne | Reaver | 6, three per side | black and blood red, claw bow, bristling side spines, red chevron core, 4 engines |
| secret_reaver | Pillager's Due | Reaver | 6, three per side | wide oval hull, two long pincers at the bow, red scale plates, 6 engines |
| moth | Nebula Moth | Varn | 3 along the spine | violet and gold moth, three open hangar bays per wing, glowing spine, slender tail, 6 engines |
| bastille | Bastille | Varn | 3: one front, two aft | broad violet and grey camouflage hull, amber canopy, 2 engines |
| wraith | Wraith | Varn | 3: one front, two aft | spade-shaped violet and grey hull, long needle bow, two square rear doors, 2 engines |
| imperator | Imperator | Ironclad | 3: one front, two behind it, plus 6 sub-turrets | olive slab armour, antenna crown at the bow, ragged side plates, 4 engine grilles |
| tempest | Tempest | Ironclad | 3: one front, two aft, plus 6 sub-turrets | olive wedge, open amber lattice spine, amber side lamps, 6 engine vents |

## Check before commit
Compare side by side with the reference. Count turrets and engines. Regenerate anything under roughly 75% match in
silhouette, layout, colours and signature parts. In `_3` the deck guns may be hidden.

## Output
gpt-results `32-cover-angles/<ship>_<n>.png`, prompts and known gaps appended to NOTES.md. Commit after each ship.
Order: leviathan, crimson_throne, then monolith, secret_reaver, moth, bastille, wraith, imperator, tempest.

## Added 2026-12-25: Mantis (the cover index and loading slides already list it, its art is missing)
- Angles `mantis_1.png`, `mantis_2.png`, `mantis_3.png`: same look and rules as above. Reference
  `codex/onboarding/angle-refs/mantis.png`. Spartan, 3 main turrets: one front, two aft. Compact ship, dense gold-edged blade
  wings around a blue spine, count the engines on the sheet.
- Scene cover `cover_mantis.png`, same format, size and painted 3D look as the other ten finals (gpt-results
  `31-launch-covers/redo1/`): the Mantis slips through a tight gap in an enemy formation, two blue drive scars across the
  dark behind it, turrets on different targets. Lore: "Two blue scars across the dark mark the last course of a missing
  patrol." Match the sheet, no pure side view, all Spartan fire blue, no fire toward its own side.
