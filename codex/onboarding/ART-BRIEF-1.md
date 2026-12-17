# Art brief 1: ten 3D-style cover scenes (owner 2026-12-17)

For: GPT image model (Sol 6.2 High). Results go to docker-android branch `gpt-results`, folder `31-launch-covers/` (commit there only), one PNG per scene + `NOTES.md` (prompt used, ships shown, any deviation).

## What the owner wants
Title screen and loading-screen backgrounds. Heavily stylized, cinematic, realistic 3D space-battle paintings of Space Corsair's ships. Mood: space is vast and frightening (grim, not horror): deep blacks, hot engine and weapon light, debris, scale. Ships always IN A FIGHT or shown IMPOSING by scale: a titan dwarfing frigates/corvettes/cruisers of other factions or the game's alien entities that try to fight it.

Style reference (STYLE ONLY): private repo JosePriet/global-assault-offline, branch claude/project-thread-vc8jch, `space-corsair-refs/style_3d_reference.png` (third-party EVE Online art). Copy NOTHING from it: no ships, no composition, no logos. Use it only for lighting, scale, atmosphere and density of a big fleet battle. Owner OK to take more general inspiration from big-fleet sci-fi battle art (poses, ship counts, imagined battle scenarios), again never copying.

## Hard rules
- Each game ship is a 2D top-down sprite: reinterpret it in 3D at a dramatic 3/4 angle. You MAY change physical detail to make it work in 3D, but KEEP the identity a player recognises: overall silhouette, colour scheme, signature parts (e.g. Leviathan's ring and spine, the Throne's furnace crown, the Bloodforge's furnace prow).
- Use the S5 (final retrofit) form: `work/packart_stages/modart/<ship>_stage5.webp` (Bloodforge = `work/modart/cap_reaver.webp`, no stages). Turret sockets are never empty: show the faction's turrets on them.
- No text, lettering, UI, logos or watermarks in the image. Leave the LEFT 40% darker/calmer (the UI text sits there) and put the hero ship center-right.
- Landscape. Generate at the widest landscape size available (1536x1024 or larger); we crop to 19.5:9 (2340x1080), so keep everything important inside the middle 70% of the height.
- Factions and colours come from src/java/fr/testudo/spacecorsair/mod/ModShips.java (h.faction) and ModCapitals.FACTIONS. Enemy small ships: use that faction's in-game frigates/corvettes from work/modart (e.g. spartan_frigate_1, reaver ships) or the stock aliens (work/modart/albatros.webp, orig_alien_blatte.webp, alien rat sprites).

## The ten scenes (S5 forms)
1. `cover_bloodforge` (also the boot screen): the Crimson Reaver flagship Bloodforge (cap_reaver) charging furnace-first through a burning line of Spartan cruisers; red hull, molten prow.
2. `cover_leviathan`: Spartan titan Leviathan, ring glowing, shrugging off a swarm of Crimson Reaver frigates and corvettes.
3. `cover_throne`: Crimson Throne raider titan looming over a burning station, deep blood-red, smaller ships fleeing.
4. `cover_monolith`: Monolith line battleship firing a full broadside into a Kre'tari swarm (purple organic).
5. `cover_moth`: Nebula Moth carrier launching drone waves against the game's original alien entities (Albatros, Blatte).
6. `cover_imperator`: Imperator battleship versus a Varn Syndicate harvester fleet in an asteroid belt.
7. `cover_bastille`: Bastille siege fortress holding a jump gate against mixed raiders, shields flaring.
8. `cover_tempest`: Tempest artillery battleship firing long-range salvos across a nebula at distant targets.
9. `cover_pillager`: Pillager's Due (secret Reaver battleship) ramming and boarding a Helion vessel inside an asteroid field.
10. `cover_wraith`: Wraith strike battleship diving out of a dark nebula onto an Ironclad convoy.

Do 1, 2, 3 first and stop for review after those three (Claude checks them against the sprites, then says continue).
