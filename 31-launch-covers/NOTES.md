# Launch covers — batch 1 (owner review)

Generated using the built-in image generation tool, one full-quality landscape image per scene. Original outputs are untouched 1672 × 941 RGB PNGs (16:9). No upscaling, cropping or image edits applied. Review the images before game integration; stopped at scene 3 as requested. These are perspective reinterpretations, not model-accurate 3D meshes.

## Shared source/reference provenance

- `JosePriet/docker-android`, `claude/project-thread-vc8jch`, requested commit `40e3e14f`; read `codex/onboarding/ART-BRIEF-1.md` on named branch (blob `f132e3eec59833bc8c28604e9adc1b6e0146cc96`), loaded artwork and code using commit `40e3e14f`.
- `JosePriet/global-assault-offline`, `claude/project-thread-vc8jch`, `space-corsair-refs/style_3d_reference.png`, blob `e186ff31518252c72566ad24f95b96a0a8b8df0e` (style only: high contrast lighting, scale, atmosphere, density; no copying specific ships or composition).
- Original WebP files were loaded from GitHub and checked against their blob hashes before lossless decoding to PNG for the generator; reference sheets only combine input sprites, not final assets.
- Consulted `ModShips.java`, `ModCapitals.java`, `ModFleet.java`; colors and six titan turret counts confirmed. `rv_raider`, `rv_gunship`, and `rv_hunter` are actual Reaver fleet types.

## cover_bloodforge.png

**Subjects:** Bloodforge flagship vs Spartan Mantis and Verdant stage 5 cruiser line.

**References supplied:** style reference above, plus:

- `work/modart/cap_reaver.webp` — blob `0464d44d6e8be009e0a2fb7f924e6ee9a3f10743`
- `work/modart/hw_turret_cap_reaver.webp` — blob `bfc7bd71407cda3b0daff020048ee1e81f018456`
- `work/packart_stages/modart/mantis_stage5.webp` — blob `30de7533726994ee739c2f8e9be1194682c441d4`
- `work/packart_stages/modart/verdant_stage5.webp` — blob `fe592d79e09937f2bebb51238b77e3d11bcd9ee9`
- `work/modart/hw_turret_cap_spartan.webp` — blob `4c8089955ad9ae5363e22a48c801821309a60aaa`

Mantis and Verdant were placed side by side in a reference sheet; all other inputs were separate PNGs.

**Review / deviations:** Hero has three orange furnace sections, serrated three-prong bow and weathered red/black hull. Six twin-battery mounts and four exhausts are unambiguously visible, versus eight mounts and six exhausts on the source; the model did not resolve all eight turrets (no large empty hero sockets visible). Enemy turret occupancy is not verifiable at all scales; some distant cruiser rings appear ambiguous. Main hero is safe in a 19.5:9 center crop, but the top and bottom secondary action will be clipped. The leftmost ~32–35% is genuinely calm, with the prow and a few small ships entering the requested 40% zone.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept. Asset: Space Corsair launch/boot cover, scene 1, cover_bloodforge.
Create ONE wide, high-resolution, cinematic, realistically volumetric 3D space-fleet battle painting, landscape preferably 16:9 or wider. Reference 1 is ONLY rendering style, hot contrast, monumental fleet scale, atmosphere and battle density; NEVER replicate its ships, its specific composition, scene objects or logos. Reference 2 is the exact top-down game sprite of the Crimson Reaver flagship BLOODFORGE. Ref 3 is the exact Reaver turret. Ref 4 shows two exact enemy cruiser designs side by side: Spartan Mantis S5 on left and Spartan Verdant S5 on right. Ref 5 is the Spartan turret design. Ignore transparent-canvas artifacts outside the ships.
Bloodforge charges furnace-first through a burning line of much smaller Spartan cruisers. Render hero as an identifiable thick three-dimensional starship from a dramatic elevated three-quarter broadside view (so the dorsal planform is unmistakable, not hidden): same long tapered massive thick wedge/teardrop hull, three sharply pointed prongs at bow (central blade and two serrated claw blades distinct), scratch-worn iron oxide red armour over black exposed industrial skeleton, exact visible three glowing orange louvered furnace cages along axial spine, paired deck batteries in four rows on each side: ALL EIGHT round sockets equipped with heavy Reaver twin-barrel orange-incandescent red-black gun turrets, not empty rings. Six clustered hot exhausts at stern. Preserve exact hero silhouette and specific part arrangements of reference 2, no creative hull replacement. Hero bow points toward center-left while hull extends toward right edge, viewed from above enough to see both flanks, close and dominant at center-right. Keep it entirely within middle 70% height for a center crop. Around and ahead of it, several recognisable S5 Spartan Mantis and Verdant warships, gold/silver/navy armour, blue power cells, all sockets carry twin-barrel Spartan weapons; two visibly burning and scattering torn armour, other cruisers returning fire with hard blue weapon streaks. Small craft tiny relative to Bloodforge, no invented ship designs, sense of very large ships.
Space is vast and frightening, grim not horror: deep velvety black, sparse tiny stars, subtle smoke, cold space shadows, rich warm furnace light and sparks, hot weapon flash, physical cinematic specular metal, atmosphere and depth from lit debris and distant battle formations. Not a flat top-down sprite or cartoon toy, use a mechanically believable 3D thickness, thousands of fine-scale metal panels/windows only where plausible. Keep leftmost 40% subdued dark quiet empty space for UI (a few very dim wisps are fine, no bright stars, explosions, or ships there); all impactful fighting and major subjects in the right 60%, within center crop. NO text/lettering/logos/watermarks/UI. One image only, full quality.
~~~

## cover_leviathan.png

**Subjects:** Spartan Leviathan S5 vs Reaver Viper, Raider, Gunship and Hunter swarm.

**References supplied:** style reference above, plus:

- `work/packart_stages/modart/leviathan_stage5.webp` — blob `b7eb57e142ea2e526ee463cea7683620665e9c57`
- `work/modart/hw_turret_leviathan.webp` — blob `eac098e6daa38c0dfe26d300c47ed2ef7b125f87`
- `work/modart/viper.webp` — blob `4b0bc992c91053d758481763aae2dd1292dbba8b`
- `work/modart/rv_raider.webp` — blob `6b384301d11306a13f2e30a68fbfa96d37ebf186`
- `work/modart/rv_gunship.webp` — blob `b52defdaabe69bad95ac55a367f01cdf2be9bfa5`
- `work/modart/rv_hunter.webp` — blob `ac952ef19b7feb888751466a9a5b219037547475`
- `work/modart/hw_turret_cap_reaver.webp` — blob `bfc7bd71407cda3b0daff020048ee1e81f018456`

Viper/Raider/Gunship/Hunter images were placed left-to-right on one transparent reference sheet (alpha-bounds crop; only Viper was downscaled to fit). The style, hero, Leviathan turret, and Reaver faction turret were separate PNG references.

**Review / deviations:** All six triple-barrel turrets visible; outer ring and orange axial spine retained, split bow, rectangular blue stern drives. Shield bubble is a cinematic interpretation. Small craft are stylized at distance; individual socket occupancy cannot be proven. Left ~38–40% mostly dark; slight ship/weapon intrusion. Prow tip and exterior shield are near the upper edge: a strict 19.5:9 center crop may trim the very tip, and some secondary fighters/drive trails.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept; Asset: SPACE CORSAIR launch/loading cover scene 2, cover_leviathan. One high-quality widest-landscape (16:9 or wider) cinematic realistic 3D space battle painting, no text.
Reference 1: third-party art for lighting, atmospheric contrast, density and colossal-scale impression ONLY; never copy its ships, composition, objects, logos or planet layout. Ref 2: exact top-down Leviathan Stage 5 hero sprite. Ref 3: exact Leviathan turret sprite (TRIPLE long parallel cannon barrels on each circular black-steel gold-trimmed base). Ref 4: in-game Reaver Viper frigate, Raider, Gunship and Hunter (left to right), use those exact shapes for the much smaller attackers. Ref 5: Reaver faction turret design if a small craft has a gun socket.
Scene: the colossal Spartan Titan LEVIATHAN shrugging off an attacking swarm of crimson Reaver frigates and corvettes. Monumental stern-ward side / high oblique three-quarter view, dorsal layout very clearly legible; bow points diagonally up-right and stern down-left, entire hero occupying center-right, inside x=42% to 96% (keep some air around it) and y=15% to 85%. Leviathan must match the exact S5 sprite: long, narrow ovoid armoured warship with squared thick central axial spine, double short gold-armoured split prong prow, nearly continuous outer oval gold frame/ring hugging and curving around the side contours, gold ring visibly powered with cool blue-white luminous nodes and reflections; do not turn the ring into a giant separate circular hoop. Dark slate/silver steel segmented plates with rich gold bevels, long straight amber segmented central spine stripe, blue lit inset rectangular vents, three recessed rectangular blue stern drive slots (not round exhausts). On dorsal deck exactly six large circular turrets, occupying all six sockets in a symmetric arrangement of three per flank, in three paired rows; each turret has THREE long steel barrels like ref 3. Camera elevated enough that all six are visible. No empty circles. No added wings, generic replacement silhouette, or alternate spaceship designs. Give it enormous tangible sidewall depth and tiny scale cues in plating.
A dozen or more small orange-lit red/black Reaver ships swarm around it in distinct attack formations, dwarfed by its truly massive size, and pepper the activated blue shield envelope with swirls of orange tracer fire. Use all the small-ship designs from ref 4 in recognizable 3D forms; a few closer small Vipers show their split three-pronged bodies, most are much tinier. Small controlled electric-blue shield ripples and local impact flashes around the ring, cool blue defensive volleys, sharp red-orange weapon fire, occasional tiny wreck/debris. Leviathan remains imposing and unmistakably undamaged. Deep near-black starfield, subtle navy space haze, grim realistic metallic contrast, pale rim-light from distant unseen star, physical specular glints and dramatic hot/cool fire light. NOT top-down flat sprite or toy render. Leave leftmost 40% genuinely dark, calm, sparse empty space for UI; no ships, intense light, large effects or important details there. Ensure the focal hero and important action survive a 19.5:9 center crop (middle 70% height). NO lettering, logos, UI, watermarks. Single image.
~~~

## cover_throne.png

**Subjects:** Crimson Throne S5 over damaged Spartan orbital station, fleeing Spartan Sentry-style frigates.

**References supplied:** style reference above, plus:

- `work/packart_stages/modart/crimson_throne_stage5.webp` — blob `c6583001f4a4d810cf1a9704ed8128f004041f0a`
- `work/modart/hw_turret_crimson_throne.webp` — blob `dc31febde2fc0f75144cfcffb4a4e7af52afa688`
- `work/modart/poi_base_spartan.webp` — blob `6c9ff99d07d6ce1a2f02f96dcf7c3407383d999b`
- `work/modart/spartan_frigate_1.webp` — blob `a31f4257f543518764bc2ce3860425bc97bef1ee`
- `work/modart/hw_turret_cap_spartan.webp` — blob `4c8089955ad9ae5363e22a48c801821309a60aaa`

Spartan frigate and faction turret were placed side-by-side on one transparent reference sheet; the style, hero, Throne turret and station were separate PNG references.

**Review / deviations:** All six large twin-barrel hero turrets visible; crown, central helmet, overlapping black/scarlet blades and waist retained. Three of four intended stern exhausts are unambiguously visible in perspective. Station has six clearly visible defensive turrets plus two badly damaged areas; exact eight-socket location fidelity is not guaranteed. Some distant wreck details are generic debris and the frigates are stylized. Leftmost ~35% calm rather than strictly 40%. The stern is too near the top and station too near the bottom for the requested middle-70% safe zone; a 19.5:9 center crop would clip part of the stern and lowest station/debris. Review before production cropping.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept. Asset: Space Corsair launch/loading cover scene 3, cover_throne. Make ONE full-quality cinematic realistic stylized volumetric 3D space battle painting, wide landscape 16:9 or wider.
Reference 1: rendering STYLE ONLY, monumental scale, hard cinematic edge lighting, fine atmosphere and battle density; never copy ships, composition, scene objects or logos of this third-party image. Ref 2: exact Crimson Throne raider Titan S5 top-down sprite. Ref 3: exact Crimson Throne twin cannon turret (black and scarlet ring, orange power cells). Ref 4: actual Spartan orbital station design, pale metal octagonal ring with four uniform open quadrants and cross-spokes and central octagonal hub; eight defensive circular gun pads. Ref 5: Spartan frigate and Spartan twin-barrel turret side by side, use for fleeing ships and station guns.
Scene: the Crimson Throne looms menacingly over a burning Spartan orbital station, smaller ships fleeing, an awe-inspiring titan after a devastating attack. A dramatically angled camera above and off to one side, slightly in front of the titan, revealing its dorsal layout in perspective and substantial 3D thickness. Distinct composition from earlier covers: giant Titan in upper-to-middle center-right, diagonally oriented with its crown prow angled down-right towards the damaged octagonal station underneath / behind it; space between both objects makes the overwhelming difference in scale legible. Entire ship and station focal parts comfortably within center 70% vertically and right 60% horizontally, broad view not cropped close-up. 
Hero must be exactly recognizable from the S5 sprite: long black-steel central fusiform hourglass hull with gigantic broad sinister crescent crown, two big inward-hooked claw-like tapered bow structures framing a helmet-like crimson center prow and a narrow angular red blade running down its spine; dramatic overlapping rows of lamellar swept black-and-blood-red blades on both sides (wide forward half, pinched waist, narrower flared separate rear blade groups). Deep bloody red and jet-black armour; bright red engraved energy conduits, bold V-shaped stacked central vent chevrons, four distinct square angular ruby-red recessed engine apertures at stern. Preserve the sprite's exact characteristic shape, forked crescent crown, intricate layered blade profile, narrow waist and four exhausts; no giant round exhausts, no substitution of generic arrowhead or alien ship. Exactly SIX large twin-barrel turrets like ref 3, occupy all six LARGE round dorsal sockets, three matched pairs (two in forward region, one in rear region separated by the waist); all visible in perspective, NO empty round gun pads. Smaller midline apertures are fixed weapon ports, not additional turret circles. Physical thick armour, imposing starship scale, tiny deck lights and hot red reflection of actual energy lines. 
Under the titan, a considerably smaller but large recognizable silver/gold/navy Spartan octagonal wheel outpost with four open quadrants, blue lights, armed with twin-barrel defensive turrets on all 8 round station sockets; two sections ruptured, sparking and spilling glowing oxygen flame, dark smoking debris in vacuum. Multiple much smaller Sentry frigates with the exact compact silver/navy/gold reference silhouette each fitted with one central Spartan turret, escaping along divergent paths toward the right, blue rectangular drives flaring. Show a few jagged fragments, sparse distant wrecked warships, intense firelight only localized to station and titan. Visually grounded grim deep space, deep near-black negative space, sparse faint stars, high contrast between blood red energy/ember glow, cool subtle metallic rim light and black shadow; realistic rich micro-detail kept readable at title-screen scale. No cartoon, no flat sprite collage. Leave entire LEFTMOST 40% dark and quiet for menu text with no ships, large stars, fire or standout objects there. No UI, no words or letters, no logos or watermark. One image only.
~~~

