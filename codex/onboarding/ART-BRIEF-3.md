# Art brief 3: 2.5D cover-picker angles (owner picks 2026-12-17)

Owner approved the 10 3D launch covers on 2026-12-18 (finals: bloodforge_v3, monolith_v3, leviathan, throne, moth, imperator_v5, bastille_v3, tempest, pillager_v4, wraith in gpt-results 31-launch-covers/redo1/).

Next: the Change Cover picker shows, per owned ship, up to 3 "2.5D" angle images of its S5 form (ModCovers `angles`, files covers/<id>_<n>.webp).

## Per image
- One ship alone, S5 form (work/packart_stages/modart/<ship>_stage5.webp; Tempest uses tempest_stage5_armoured), WITH its faction turrets (hw_turret_cap_<faction>) in every socket at game scale (turret fits inside its socket ring, about 9% of hull length; see ref-scale-*.png). Ironclad hulls also show their rotary sub-turrets (turret_autocannon_s, 45% of main turret size).
- 2.5D = painted, volumetric, slightly stylised; the silhouette, colours and signature parts must match the sprite exactly. Do not invent a different hull. No pure side-on profile (the sprite is top-down: a side view forces made-up shapes).
- Square 1024x1024 PNG, ship fills about 80%, near-black space background with a faint faction-colour glow (red Reaver, blue Spartan, purple Varn, olive/amber Ironclad). No text, no other ships, no firing.
- Three angles per ship:
  1. `_1` high 3/4 front (camera above and ahead, bow toward viewer-right).
  2. `_2` high 3/4 rear (engines glowing, camera above and behind).
  3. `_3` low 3/4 belly-up hero shot (camera slightly below, looking up along the hull).

## Order
Sample first: Bloodforge (cap_reaver) _1.._3 for owner review. After the owner OKs the sample, do the other 9 cover ships in the cover order, then the remaining player-flyable faction hulls (titans, battleships, capitals first).

Output: gpt-results `32-cover-angles/<ship>_<n>.png` + NOTES.md (inputs, prompt, known gaps).

## Match rule (owner 2026-12-18 14:38 UTC)
Attach the in-game sprite to every generation. If a render matches the in-game ship (silhouette, layout, colours, signature parts) by less than roughly 75%, regenerate it with the sprite as the main reference.
- No red/green navigation lights in picker renders (owner 2026-12-18 14:53 UTC).
- Turrets match work/modart/hw_turret_cap_<faction>.webp closely (attach as close-up). Engine exhaust faces glow only when the camera sees the stern; never on front or low-front views.

## Presentation (owner 2026-12-18 16:17 UTC)
Owner confirmed the Battle Pirates loading-screen ship showcase is exactly the target look (refs in the PRIVATE repo global-assault-offline, space-corsair-refs/battle-pirates/loadingscreen/). `_1` = that showcase shot (high 3/4 diagonal, bow lower-right, hull fills frame, crisp studio light). `_2`/`_3`: Astra picks two other showcase angles in the same presentation. Transparent background 1024x1024. Style and camera only; never copy their ships.
