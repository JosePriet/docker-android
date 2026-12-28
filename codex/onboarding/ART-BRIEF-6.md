# Art brief 6: corrections to the depth renders (2026-12-25)

The depth of ART-BRIEF-5 is right. These images have faults against the in-game sprite. Reference sheets:
`codex/onboarding/angle-refs/<ship>.png` at commit 735d2e23 (left = in-game sprite, top = bow). The owner reviewed all 31 images on
2026-12-26: Keep on everything except mantis_3 and moth_3. The kept images below only get the named fault repaired. Everything not
named here stays as it is: same camera, hull, colours, light and margins.

Output: gpt-results `32-cover-angles/<ship>_<n>_v4.png` (Mantis: `mantis_<n>_v2.png`, `cover_mantis_v2.png`). Do not overwrite.
Order as listed. Commit after each ship.

| Image | Fault | Do |
|---|---|---|
| mantis_1 | The hull is back to front: it copies mantis_2 and adds a second pair of blue-tipped bow prongs at the stern (upper left) | Regenerate from the sheet. Bow at the lower right: the only pair of blue-tipped prongs, then nose, front turret, blue canopy, long blue spine, two turrets beside the canopy, gold and white feathers trailing to the stern. Side blades point aft. No blue tips and no engine glow at the stern |
| mantis_3 (owner: Redo) | Second pair of blue-tipped prongs at the stern (upper left), blue flank crystal sits aft. Owner: the tail extends upwards in the picture, "thats wrong" | Remove them. The tail runs straight back in line with the hull, nothing stands up at the stern. The stern ends in white and gold feather blades. The bow at the upper right is correct |
| moth_3 (owner: Redo) | The open hangar bays show on the belly. Owner: "If the hangar bays are visible from above then...they shouldn't be visible from below" | The bays open upward only. Underside of the wings: closed armour plates with ribs, sunken seams and pipes, no openings, no bay lights. Same wing outline and dark keel |
| mantis_2 | Two engines, the sheet has four | Local edit: add the two small blue nozzles between the two large ones |
| cover_mantis | Same reversed hull: the drive trails come out beside the bow prongs, one beam crosses the ship's own spine | Regenerate the ship from the corrected mantis_1. Keep the scene. Trails start at the four stern engines. No beam crosses the own hull |
| monolith_1 | Wings are on backwards: arm toward the stern, feathers toward the bow. The long centre tail feather with the blue line is missing | Same wing layout as monolith_2 and monolith_3: gold arm on the bow side, feathers trail aft. Restore the tail feather |
| imperator_2 | The six small turrets are melted, sit in dark smudges and have no round base; one hangs over the hull edge | Local edit: six small rotary turrets as in imperator_1, on round bases, inside the armour plates, barrels toward the bow |
| imperator_1 | Three stern grilles, the sheet has four | Local edit: dark fourth grille |
| secret_reaver_3 | The red chevron scale ridge of the deck runs along the belly | Dark ventral keel with ribs and pipes instead. Red only on the side plates and pincers |
| secret_reaver_1 | Five dark engine housings, the sheet has six | Local edit |
| crimson_throne_2 | All six turrets are plain grey boxes | Local edit: red and black turret bodies as in crimson_throne_1 and the sheet, seen from behind |

One generation per image where possible. Regenerate only if the named fault is still there or something else broke.
Two lines per ship in NOTES.md.

Accepted versions (2026-12-28): mantis_1_v3, mantis_2_v2, mantis_3_v2, cover_mantis_v4, moth_3_v4, monolith_1_v4, imperator_1_v4, imperator_2_v4,
secret_reaver_1_v4, secret_reaver_3_v4, crimson_throne_2_v4. Lesson: for a new camera angle, attach the in-game sprite already rotated and
foreshortened to that camera. A text description of the hull direction was not enough twice.
