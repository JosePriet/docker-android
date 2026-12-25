# Art brief 5: real depth for the cover-picker angles (owner review 2026-12-25)

The owner kept the camera angles of ART-BRIEF-4 and asked for one change on **every** ship: the hulls read as a flat
texture on a slab. In the owner's words: "add depth and height to the ship, some parts can stand out or cave in from a 3d
perspective, meaning they don't need to be a flat texture, after all some parts of the ship clearly sit above or extend
beyond visually". ART-BRIEF-4 still holds for look, references, counts, lights and margins.

**Depth reference (owner pick):** gpt-results `32-cover-angles/cap_reaver_3.png` (the first Bloodforge belly view). The owner
remembered this one as having "the right look": plates stand off the hull with gaps under them, vents are sunk in, ribs and
pipes sit deep below the armour. Attach it to every generation as the target for relief.

## Depth, all ships
- Build the ship in at least four height levels: a deep lower hull, the main deck, raised armour tiers, and a tall central
  spine or bridge. The height must change the **outline**, not only the shading.
- Raised parts stand clearly above the deck with visible side walls and cast shadows on what lies below. Overlapping plates
  lift off each other with dark gaps under their edges.
- Recessed parts (vents, trenches, hangar bays, engine wells) cut into the hull, with inner walls and a shadowed floor.
- Turrets sit on raised round barbettes and stand up from the deck. Barrels hang free over the hull.
- Bow claws, wings, spines and fins extend past the body and bend up or down, with thickness at their edges.
- Strong perspective: near parts clearly larger, far parts smaller.
- Barrels in `_2` point toward the bow (they pointed aft on monolith, crimson_throne and moth).
- `_3`: belly with its own relief (keel, ribs, recessed bays). Do not copy deck features such as lattices, chevrons or
  light strips onto the belly.
Keep the identity of each ship: colours, signature parts, turret and engine counts. Start from the committed ART-BRIEF-4
image for the camera and the reference sheet for the layout.

## Per ship
| Ship | Owner note | Do |
|---|---|---|
| monolith | flight mode, wings open, plus the depth note; redo 2 and 3 | All three angles with **wings spread wide** as in the final cover (gpt-results `31-launch-covers/redo1/`, monolith v3): layered feathers, body and forked crown raised. No flames, no beam. Three normal turrets as on the sheet. |
| wraith | "apply my previous notes strongly", design may change "a bit to make it more majestic" | Strongest relief: tall central spine, raised shoulders, long needle bow. Small design changes allowed. |
| bastille | depth, and "changing the design a little bit" | Raised fortress tiers around the canopy, deeper cargo bays. Small design changes allowed. |
| leviathan, crimson_throne, secret_reaver, moth, imperator, tempest | same depth note, angles are fine | Depth only, design unchanged. |

## Output
gpt-results `32-cover-angles/<ship>_<n>_v3.png`, 1024x1024 RGB, notes in NOTES.md, commit after each ship.
Order: leviathan, monolith, wraith, bastille, crimson_throne, secret_reaver, imperator, tempest, moth. Then the Mantis angles
and `cover_mantis.png` from ART-BRIEF-4, with the same depth rules.

The reference sheets of ART-BRIEF-4 (`codex/onboarding/angle-refs/`) are kept out of the current tree. Read them at commit 735d2e23.
