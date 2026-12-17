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


## cover_monolith.png

**Subjects:** Spartan Monolith S5 firing a broadside into Kre'tari swarm (Carapace, Rat, Blatte, frigate/cruiser silhouettes).

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/monolith_stage5.webp` — blob `7f8ac05d1b3f4d7f2b688c29961f8792439c10ae `
- `work/modart/hw_turret_monolith.webp` — blob `17e96bee92b52385df0daa855d37f7673b858212 `
- `work/modart/kretari_battleship_1.webp` — blob `115907d7201ba638a17207c208da45a331a6eeff `
- `work/modart/orig_alien_rat0.webp` — blob `eb010eb1cf5f20d12b0126f0280cfdfb3bb19fd3 `
- `work/modart/orig_alien_blatte.webp` — blob `e5112ca24e293d3b3da01dde3a5186835029193d `
- `work/modart/kt_frigate.webp` — blob `39e8702b6bae16ee5be058f10592b54b6cfb5d02 `
- `work/modart/kt_cruiser.webp` — blob `15d2c639d86b1db374847033b710004f1d4004f9 `
- `work/modart/hw_turret_cap_kretari.webp` — blob `8c4ce19c8fc6670af5e357715ea7a5d0042cb266 `

Owner approved covers 1–3 unchanged; scene 4 onwards: protect the calm dark left 40% and fill all visible turret sockets. Kre'tari hull references assembled into one contact sheet.

**Review / deviations:** All three triple-barrel Monolith turrets and four Carapace turrets visible. Phoenix shape and continuous blue spine clear. Leftmost approximately 37–40% dark and calm, with the extreme edge of the hero touching the 40% boundary; no bright action in the text zone. The wide 2:1 original is close to 19.5:9, though secondary ships/flare near edges and the hero tail are near the crop margin.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept; scene 4 of the Space Corsair launch/loading screen cover series, cover_monolith. Create ONE cinematic, realistic volumetric 3D space battle painting in widest landscape available, at least 16:9. Ref 1: third-party art for rendering style, contrast lighting, monumental scale, atmosphere and fleet density ONLY, not its ships or composition. Ref 2: exact Spartan Monolith Stage 5 hero sprite, nose at top. Ref 3: exact Monolith triple-barrel gold/silver weapon turret. Ref 4: Kre'tari Carapace (purple bone chitin at top left), purple organic Rat and Blatte entities (top row), and frigate/cruiser silhouettes (bottom). Ref 5: purple organic Kre'tari turret for Carapace's visible sockets. Use actual game identities, never copy any other franchise.
Scene: the grand Monolith line battleship fires a full broadside into the attacking purple organic Kre'tari swarm. **COMPOSITION FIRST:** divide the landscape into a dark calm UI field, x=0–40% (nearly black, soft subtle distant navy/violet nebula and minute dim distant stars/debris only) and all consequential objects/bright action on x=42–98%. No giant foreground ship or bright line through the left 40%. Camera pulled back with plenty of negative space. All important silhouettes and weapons completely inside y=15–85%, safe for a future 19.5:9 center crop. Place Monolith at x=62–75%, center-right, flying diagonally toward upper-right; camera high three-quarter dorsal view so all three turrets can be seen and their three barrels clearly visible. 
The hull's silhouette MUST remain exact to Ref 2: heraldic golden white/silver PHOENIX warship, sharply upturned crown split nose, broad rounded folded wings of layered feather armour curving toward aft, elegant blue luminous central spine all the way down, narrow pointed multi-feather tail cluster. Metallic white/silver primary armour, rich gold trim, dark navy recessed machinery, cool blue energy, fine realistic 3D hull thickness. Exactly three gold-ring dorsal sockets in the wide forward shoulder row, one on midline and one each side: mount actual THREE-barrel steel/gold turret on ALL THREE, aim them toward the enemies on the right, visibly firing coordinated hard blue-white broadside salvos, no blank circles and no fourth turret. Keep the full majestic phoenix identity legible, do not substitute a generic spacecraft, use deeply recessed flat blue power-drive glow (no rocket nozzles).
On right, a flock of much smaller organic Kre'tari organisms shaped from actual refs: translucent purple chitin bodies with clawed bone hull frames, violet and amber vein-light, a larger Carapace with four organic triple turrets installed in its visible sockets, smaller Rat and Blatte creatures banking toward the battleship, purple organic projectile volleys. Some hit, shattering chitin/debris and tiny sparks; no gore, no horror. Strong warm distant sunlight rim-light and cool blue muzzle flash reflecting on hard armour, shadowed metal, deep blacks and huge space scale, not toy CGI, no flat sprite collage. Vast black void and restrained atmospheric depth. All meaningful fighting within right 58%, no words/logos/watermarks/UI. One single image, full quality.
~~~


## cover_moth.png

**Subjects:** Varn Nebula Moth launching multiple fighter squadrons from six bays against Albatros and Blatte entities.

**References supplied:** shared style image, plus:

- `work/modart/moth.webp` — blob `570aeded082ae07de12b856c9fcc30c887969c15 `
- `work/modart/hw_turret_moth.webp` — blob `ec3e6476103a17b3cf0f0892664a16b0e0a2bcb6 `
- `work/modart/albatros.webp` — blob `fce36ef651a6378fd7c5b83a6af5b534b4fb7cd2 `
- `work/modart/orig_alien_blatte.webp` — blob `e5112ca24e293d3b3da01dde3a5186835029193d `
- `work/modart/hw_turret_albatros.webp` — blob `efb85651150331f9edda679abcc12b6cdb3f3a71 `
- `work/modart/drone_aegis.webp` — blob `75909f883a20eb79c0fbdf4074755e977562a5cb `

Albatros, Blatte and Albatros turret combined in one reference sheet. `drone_aegis.webp` was a silhouette cue for tiny carrier drones, not presented as an Aegis in the scene.

**Review / deviations:** All three centerline triple turrets and six bays clearly present; hero remains wholly right of ~41%, left UI area calm. Main subject comfortably inside crop. Nearby Albatros has three armed sockets; distant ship/drone mount count cannot be proven. Drone color and form are cinematic Varn adaptation of the drone reference. No S5 Moth exists anywhere in the pinned Git tree (nor `moth_stage5.webp` at expected path); actual original Moth is used unchanged in identity instead of inventing an S5.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept; Space Corsair launch/loading cover scene 5, cover_moth. One full-quality extra-wide 2:1 landscape cinematic realistic three-dimensional space-battle painting. Ref 1 third-party STYLE ONLY for lighting, immense scale, atmosphere and density; never copy ships or composition. Ref 2 exact Nebula Moth carrier sprite (only extant art at pinned ref). Ref 3 Nebula Moth purple triple-barrel turret. Ref 4 authentic game Albatros (red three-spine-mount vessel), Blatte (organic violet spiny creature) and Albatros triple turret shown side by side. Ref 5 small drone silhouette guidance; adapt colour to purple/gold Varn, tiny fully armed drones.
STRICT LAYOUT BEFORE ANYTHING ELSE: leftmost 42% is a truly calm empty near-black UI text field with only a faint distant nebula and pinpricks of dim stars. No hulls, bright planet/weapon trails, close debris or explosion there. Keep all foreground subjects, launch bays and weapons inside x=46–98%, vertical y=16–84% with breathing room at top/bottom. Vast black space. Put carrier at x=70%, center-right, frame from a raised three-quarter front-side angle, nose pointing right, the entire dorsal silhouette legible and finite; extreme scale, not an enormous close crop.
Hero: the unmistakeable Varn Syndicate Nebula Moth carrier with regal purple satin armoured six-wing silhouette. Match actual sprite: narrow elongated pointed central spine, six swept overlapping trapezoidal hangar wings (THREE huge distinct dark open recessed launch bays per side, warm white runway strips in them); gold bevels, smooth violet armour, bright pale golden-white axial power accents, six small clustered rear drive nozzles, swept lower gold-edged tails. Three circular mounts aligned along spinal centreline, ALL THREE carry large purple triple-barrel turrets like ref 3, visible from above, no empty circles anywhere. Camera angle shows both dorsal sides and huge 3D depth of hangar bays. Several coordinated drone squadrons emerge directly from SIX hangar openings — tiny relative to carrier, purple/steel and gold silhouettes, amber/blue exhaust point-lights and defensive weapons on all visible sockets; trails aim right and up-right, not left. They engage several red Albatros vessels (all three spine sockets fitted with red triple turrets) and violet organic Blatte entities using exact reference forms. Scale contrast: fighter swarm, far ships with muted lights, tiny sparks and wreck particles, laser salvos and bursts concentrated in right half. Cinematic high-contrast metallic surfaces, dark space, warm rim lighting and purple/amber haze, mechanically credible volumes, huge battle but reserved UI area. No text, symbols, UI, logos, watermarks. Generate only one image.
~~~


## cover_imperator.png

**Subjects:** Ironclad Imperator S5 vs Varn Graywall cargo/harvester fleet, escorts and asteroid mining installation.

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/imperator_stage5.webp` — blob `18100457ea90698d2c78fac5fd28fa7ff96fd4bb `
- `work/modart/hw_turret_imperator.webp` — blob `75950279de210d27dcca18c9884329b200721c9e `
- `work/modart/graywall.webp` — blob `cc3f0cb7b4a4a49196315d5d29aa9c1752a57863 `
- `work/modart/varn_frigate_1.webp` — blob `63020eccbc206e00f2c935108fd81fb6636d65c9 `
- `work/modart/hw_turret_graywall.webp` — blob `852d65118347e8869c7b2320a91e53876d6a392c `
- `work/modart/hw_turret_cap_varn.webp` — blob `a3f4b02725d011d14f7a7edabf2ca7e6fff0951d `
- `work/modart/poi_mining_1.webp` — blob `83267b1fc09d6bf4d219adeb66257ce6f8071896 `

Varn Graywall, Varn frigate and their turrets combined into one reference sheet. Used real `poi_mining_1.webp` as mining facility.

**Review / deviations:** All three hero mounts carry visible triple artillery turrets; both nearby Graywalls have two turrets, frigates armed. Hero stays just at the 40% demarcation; UI field is dark and quiet. Mining installation occupies upper-right and peripheral rubble is intentionally crop-friendly; hero fully within 19.5:9 crop though its stern is near lower safe-area limit.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept; scene 6 of Space Corsair 3D launch cover, cover_imperator. One ultra-wide 2:1 landscape cinematic photorealistic stylized space combat painting. Image 1 STYLE ONLY: match cinematic fleet scale, physical metal lighting and atmospheric density; no copying its ships, composition, objects or logos. Image 2 exact Stage 5 Ironclad Imperator sprite. Image 3 exact Imperator olive-grey triple-barrel turret. Image 4 Varn Graywall cargo harvester/transport (upper left, with two turret sockets), Varn frigate (upper right one socket), corresponding turret styles below. Image 5 actual mining facility asset (asteroid/drill assembly).
STRICT LAYOUT: the LEFT 42% of entire image is reserved for white UI text, dark near-black uninterrupted quiet void, only distant subtle dim asteroid silhouettes, softly blurred nebula/dust or tiny far stars. Absolutely no foreground vessels, large rocks, explosions, or luminous trails left of x=44%. All main objects x=46–96%, between y=16% and 84%, camera pulled well back so crucial objects survive 19.5:9 center crop. 
Scene: imposing Ironclad Imperator S5 battleship forcing its way through a Varn Syndicate harvesting fleet within a deep asteroid belt. Hero ship at center-right, x~65–72%, diagonally prow upward/right, raised three-quarter oblique angle showing entire dorsal hull and right sidewall so ALL three mounted turrets can be counted. The exact Imperator S5 hull is a thick elongated angular armoured military fortress with a narrow triple-prong turreted bow, vertically stepped blocky olive-green / gunmetal iron/steel armour, heavily ribbed mechanical recesses and rows of tiny yellow/amber indicators. Large bulky shoulder slabs and chamfered lower hull, four square amber stern louver panels, twin large black vent assemblies near rear. EXACTLY THREE circular armour hardpoints, one near forward centerline and two on middeck side by side — each occupied by the actual three-barrel Ironclad olive turret with visible barrels trained toward right, no blank sockets. Not a generic triangular new ship; faithful sprite dimensions and details, translate to authentic thick 3D, battered industrial military realism.
In right region, two or three unmistakable purple/gold Graywall Varn heavylift ships with rows of six big cargo modules, each carries both twin turrets; smaller Varn frigates with one round-mount twin turret, escorting cargo among cratered asteroids; a damaged mining installation attached to a rock at distance, recognizable drilling rig reference, a few cut mining beams interrupted by combat. The Imperator fires compact amber artillery bursts toward the harvester fleet; their warm gold return fire flashes on its armoured hull. Realistic asteroid dust, scattered debris, cold near-black shadow, severe cool rimlight and warm highlights, no planet necessary, contrast olive armour versus purple/gold transport. Hero clearly larger and looming, actual models rather than generic assets. Keep bright fighting strictly x>=46%; calm dark UI third-to-two-fifths left. No words, lettering, UI, logo or watermark. Single image at full quality.
~~~


## cover_bastille.png

**Subjects:** Varn Bastille S5 with shield flares, defending a Varn-style jump gate from Reaver and organic raiders.

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/bastille_stage5.webp` — blob `16d9cd960d59ba8bc4c6f2df02b0f8437f3826ce `
- `work/modart/hw_turret_bastille.webp` — blob `5db10d00598b252e7420db9e4ae59e34e8a4bd32 `
- `work/modart/viper.webp` — blob `see earlier scene reference `
- `work/modart/rv_raider.webp` — blob `see earlier scene reference `
- `work/modart/rv_gunship.webp` — blob `see earlier scene reference `
- `work/modart/orig_alien_rat0.webp` — blob `eb010eb1cf5f20d12b0126f0280cfdfb3bb19fd3 `
- `work/modart/orig_alien_blatte.webp` — blob `e5112ca24e293d3b3da01dde3a5186835029193d `
- `work/modart/poi_base_varn.webp` — blob `b42eb4179a651d2f9cb2bc96dec4bd92fa10a976 `

Mixed-raider ship references combined on one sheet. Varn station reference used for architectural color, panel geometry, gold accents only, not copied as a station. Viper and Raider/Gunship hashes also recorded in scene 2.

**Review / deviations:** All three heavy triple turrets visible and filled; shield and ship stay right of ~40%. Raider forms are recognizable and small fixed weapons not individually countable. Hero fits center crop; the gate's outermost upper pylon crosses the requested middle 70% and can be slightly trimmed at 19.5:9. Gate is original scenery, not an existing game ship or an exact gate asset: the pinned tree contains no standalone gate sprite.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept, Space Corsair cinematic launch cover scene 7, cover_bastille. Produce one extra-wide 2:1 landscape painting, realistic three-dimensional rendering, deep space. Ref 1 ONLY style, lighting, scale, fleet battle atmosphere; never copy ships or the composition. Ref 2 exact Bastille stage 5 sprite, Varn siege fortress. Ref 3 exact Bastille triple-barrel purple/gold turret. Ref 4 mixed raider shapes (Viper, Reaver Raider, Gunship, Rat, Blatte) from game. Ref 5 Varn station architectural styling ONLY for original jump gate design, not an exact station.
Composition is locked: dark calm negative space for UI across x=0–42%, no bright line, close ship, gate, planet or giant rock there. Deep black with faint distant violet haze and tiny stars. Main Bastille x=64–69%, gate structure behind it x=83–95%, raider ships mainly to its lower-right and upper-right. Frame pulled back; important silhouettes all within y=15–85% height to survive 19.5:9 center crop. Strong spatial layering and sense of defense.
Show enormous Varn Bastille fortified siege battleship holding a jump gate against swarms of mixed red/black Reaver and purple organic raiders, powerful layered shield flaring under hits. Faithful to the S5 sprite: very heavy thick flat angular charcoal-purple battleship, narrow long blunt armored prow, stepped widening shoulders into broad squared stern, sharply chamfered modular armor blocks with matte plum diagonal insets, long central dark segmented spine, single amber elongated central crystal/component, two inset aft rectangular vent cavities and two small square amber-lit stern engines. NO ornate flared wings, leave it a dense almost triangular armored fortress. Above and to the side, high 3/4 dorsal camera: the exact THREE hardpoint layout clearly readable, one forward-center mount and two symmetric mid/aft mounts. Each round socket is occupied by a three-barrel purple-and-gold artillery turret like ref 3, firing concentrated warm beams to right, all three visible, no empty rings. No text, omit crest/logo. 
Behind the Bastille, original engineering construct resembling Varn station's plum-and-gold modular industrial shapes: a vertically oriented angular three-pylon jump gate framing a spacious open oval of subtle warm white-blue warp energy, quiet rimlights, clear large transit aperture, visibly separate from ship; not a copied gate from another franchise. Varn shield wall around Bastille with contained bright amber-blue impact ripples on right, dark red small raider gunships and occasional organic creatures swarming, small hard weapon streaks and fragments from impacts, no excessive oversized bright explosions. Preserve high contrast between purple armor and orange weapon glow, physical scale with tiny crew-window dots, hard specular metal highlights and deep black shadows. Realistic 3D scene not top-down sprite, no UI/text/lettering/logos/watermark. One image only.
~~~


## cover_tempest.png

**Subjects:** Ironclad Tempest armoured S5 artillery battleship firing long-range salvo at distant Reaver ships across a nebula.

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/tempest_stage5_armoured.webp` — blob `2d46c7ac09497295f0b0acdba51410c30dd6ea8f `
- `work/modart/hw_turret_tempest.webp` — blob `53d1875f8fef9587ab5998dc4d5ac224fed8623e `
- `work/modart/turret_autocannon_s.webp` — blob `aee6996ab567954e0a332be47c95b35ed5aaf786 `
- `work/modart/viper.webp` — blob `see earlier scene reference `
- `work/modart/rv_raider.webp` — blob `see earlier scene reference `
- `work/modart/rv_gunship.webp` — blob `see earlier scene reference `
- `work/modart/rv_hunter.webp` — blob `see earlier scene reference `

Selected `tempest_stage5_armoured.webp` because the tree contains armoured and stripped variants but no plain `tempest_stage5.webp`; armoured is appropriate for fully equipped S5. `ModIronclad.java` confirms Tempest has six sub-turrets, using the small autocannon turret family. Reaver fleet reference sheet from scene 2.

**Review / deviations:** Three large main batteries and all six rotary sub-turrets are visible and mounted, no empty weapon sockets. Armoured plates, orange X-brace spine and six stern vents preserved. Main action and hot muzzle flashes restricted to right. The dark stern corner protrudes into the lower part of x=35–40%, so the absolute empty 40% boundary is not perfect; the rest of the UI field is quiet. Crop near lower edge but main silhouette fits.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept, Space Corsair scene 8 title/loading cover, cover_tempest. Create ONE full-quality wide 2:1 cinematic realistic 3D-painted spacecraft battle, high-detail steel. Ref 1 third-party fleet battle STYLE ONLY: atmosphere, physical lighting, immense scale and density, never copy any ship, specific scene or composition. Ref 2 the exact armoured Tempest Stage 5 Ironclad battleship sprite. Ref 3 exact Tempest triple barrel artillery turret. Ref 4 actual Ironclad-style small rotary autocannon turret reference. Ref 5 Reaver fleet silhouettes (Viper, Raider, Gunship, Hunter), used for tiny far-off targets.
The LEFT 42% of frame is dark calm black-space UI field with subtle diffuse low-contrast navy/brown nebula and tiny dim distant specks ONLY. No hero, weapon streak, sun, bright nebula edge or large foreground object left of x=44%. Use cinematic 2:1 landscape, pull camera back: hero completely within x=45–81%, y=16–84%; distant targets at x=92–99%, y=20–68%, main details inside safe center crop. Long-range scene with huge sense of separation between close hero and very tiny enemy targets. Camera view high three-quarter from forward quarter, so all nine gun locations on symmetrical dorsal deck are visible. Orient ship horizontally diagonal, prow toward upper-right, showing its armored shoulder panels, stern more left but still after x=45%.
Hero exact Tempest S5 ARMOUR: elongated olive-green and warm gray industrial wedge, narrower split angular bow, broad shoulder segments, broad flat stern, thick protective armour plates like ref 2, exposed central trussed ladder spine with repeated amber angular X-braces; yellow/orange conduit strips and rearward rows of six square louvered exhaust openings, twin rectangular prow vents, no new silhouette. On the THREE large round silver-rimmed sockets mount the three actual massive olive triple-barrel turrets (one fore-center, two side-by-side in aft middeck). In addition SIX SMALL yellow-ring sub-turret locations each carry one matching compact dark gray gold-accent rotary autocannon (three symmetrically paired rows: upper shoulders near first big gun, middle ahead of aft guns, lower aft). Exact total NINE visible turret bodies: three large + six obviously smaller. All mounted properly, no empty gun socket. The two small square hatches with circular utility details remain hatches. Keep gun barrel directions up-right; three heavy artillery turrets hurl staggered long gold-white bursts and distant shell trails toward extremely small Reaver warships in background, bright remote impact specks; small sub-turrets track nearby drifting projectiles or stay at ready, do not obscure mount count. Artillery distance is the dramatic story, not close-in dogfight. 
Deep black outer darkness, cool luminous teal/violet nebula on RIGHT only with remote warm glints, contrast dark metallic green battered armor and powerful hot amber weapon light, realistic 3D depth/specularity, minute surface-scale details, fine distant debris. No text, lettering, UI, watermark, faction emblem, no copying other franchise. One image.
~~~


## cover_pillager.png

**Subjects:** Crimson Reaver Pillager's Due S5 ramming and boarding a Helion battleship in an asteroid belt, with Helion cruiser and Reaver escorts.

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/secret_reaver_stage5.webp` — blob `7221f9a348cec9d6fc512e22d0e6cbf9b8d3298d `
- `work/modart/hw_turret_secret_reaver.webp` — blob `c87d2eb137eb03d435c8640f11837083d9133bda `
- `work/modart/helion_cruiser_1.webp` — blob `6ea1f856061c6988b915ad8fb30413926a2aea3a `
- `work/modart/helion_battleship_1.webp` — blob `ff807c6e3e2c3bb54c49b7eb1e25e2cadf09d340 `
- `work/modart/hw_turret_cap_helion.webp` — blob `cee767b988e4c1cb8e137c241f71d854d68d5081 `
- `work/modart/viper.webp` — blob `see earlier scene reference `
- `work/modart/rv_raider.webp` — blob `see earlier scene reference `
- `work/modart/rv_gunship.webp` — blob `see earlier scene reference `
- `work/modart/rv_hunter.webp` — blob `see earlier scene reference `

Helion cruiser, battleship and faction turret in one combined reference sheet; used Reaver small ships sheet from scene 2. Pillager six mount positions confirmed in ModShips.java; S5 artwork has angular armored pedestal details rather than exposed round sockets.

**Review / deviations:** All six triple-barrel hero mounts visible on angular pedestals, six stern apertures, hook-shaped serrated prow and central furnace preserved. Boarding tubes connect to damaged Helion side; turret sockets armed. Helion target shows an additional turret compared with four socket reference, so exact target gun count is an approximation of the design; distant escorts also approximate. Main action right; dark hero stern protrudes slightly into lower x=35–40% and the tip of target is near top crop boundary. UI area remains broadly dark, but strict entire 40% empty criterion not fully achieved.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept; scene 9 Space Corsair cinematic launch/loading cover, cover_pillager. One extra-wide 2:1 landscape realistic 3D space-battle painting. Ref 1 STYLE ONLY high-contrast lighting, realism, monumental scale and environment, do not borrow its composition or specific ships. Ref 2 EXACT S5 secret Reaver battleship Pillager's Due. Ref 3 exact three-barrel Reaver turret for Pillager. Ref 4 Helion cruiser (left two circular pads), Helion battleship (middle four circular pads), and Helion faction twin-barrel turret (right). 
STRICT left 42% black quiet starfield for UI. Make the composition zoomed OUT, keep the complete two main ships and bright collision at x≥48%, y=20–80%, protect top/bottom margins for future 19.5:9 crop. No ship bow, stern, medium-large asteroid, bright streak or explosive glow within left 42%; only tiny dim distant dust, asteroid silhouettes and faint wispy cool nebula. Actual scene in the right half: Pillager's Due larger, centered around (66%,53%), charges nose first diagonally from lower-left towards upper-right into the flank of a smaller Helion battleship on upper-right, its long crimson serrated capture claws visibly hooking around the target's flank. Physical contact kicks off a localized shower of metal fragments, sparks and orange hot plating; extend a few compact telescopic boarding bridges/cables/boarding capsules from the close-set Reaver prow into the broken side plating of target, visibly boarding after ramming, not just shooting. No human bodies/gore. Preserve entire focal silhouettes and contact. 
Pillager's Due hero design: must be unmistakable exact stage 5 sprite, a long slender deep crimson/black armour vessel, huge serrated crescent pair of forward claw-like hooks flanking an elongated central blade nose, glowing cylindrical red furnace section behind it, central layered red blade spine running to stern, asymmetric-looking worn patchwork heavy angular armor detail, dramatic overlapping swept jagged deep red and gunmetal panels, SIX pointed red recessed drive apertures at rear. Render in actual volumetric depth. The sprite's six angular turrets pedestals are paired on both sides of central blade spine in three rows (forward pair angled red vent plates, center pair angular hexagonal bases, aft pair around red rectangular insets). Per game specs, install EXACTLY SIX prominent triple-barrel reddish Reaver turrets, three per side, no empty mounts, all six countable in high-oblique dorsal view. Turn several to cover the boarding approach, potential hot shots toward right only. Do not confuse this battleship with the larger Crimson Throne, no broad four-engine crescent behemoth. 
The Helion target must preserve white ceramic/silver body, gold-orange trim, long elegant pointed central prow, blue luminous diamond/rectangular energy cores and swept trailing wings, four circular sockets with FOUR visible white/orange twin-barrel turrets like reference, no empty pads. Off-axis dorsal angle to coexist with ramming. Cratered asteroid field mostly right background, a couple distant Helion cruisers with two armed turrets and tiny red raiders, strong dark background and cold rim light across silver versus red/black, hot collision glow, volumetric perspective, credible siege scale. Do not turn into two ships hovering apart. NO words, logos, UI, lettering or watermarks. One image.
~~~


## cover_wraith.png

**Subjects:** Varn Wraith S5 diving from a dark nebula into an Ironclad convoy (Tortoise, frigate, battlecruiser).

**References supplied:** shared style image, plus:

- `work/packart_stages/modart/wraith_stage5.webp` — blob `f55ba63387ccd4d0acc84d45db6049431729569b `
- `work/modart/hw_turret_wraith.webp` — blob `bdfacca4331f863782d7d6e6ae0f575142d69783 `
- `work/modart/tortoise.webp` — blob `f8642c2f93e3a4984fec1a1aedac8856dbbdf03c `
- `work/modart/ironclad_frigate_1.webp` — blob `d83021a00aecdbd9400ad1af14fff24878e9a68a `
- `work/modart/ironclad_battlecruiser_1.webp` — blob `ebb70726007538ed2001da0d498b0c2197725f95 `
- `work/modart/hw_turret_tortoise.webp` — blob `3f8203f1e749395c69c77dd99aeed5d39fc2f093 `
- `work/modart/hw_turret_cap_ironclad.webp` — blob `c8bdcc989aa878d9fb811824f6625fe081d21dbb `
- `work/modart/turret_autocannon_s.webp` — blob `aee6996ab567954e0a332be47c95b35ed5aaf786 `

Convoy sheet includes three Ironclad hull sprites and two faction turret references. Original Wraith output (rejected) and its direct correction were individually rendered; only the corrected original PNG is committed. All scenes 4–10 outputs are native 1774 × 887 RGB PNGs, no resizing or production cropping. Both exact prompts below.

**Review / deviations:** First render rejected: forward turret erroneously generated on tip, leaving an empty center socket. Targeted image edit moved the forward triple-barrel turret onto the correct fore socket while preserving two side turrets and composition; final has all three visibly mounted, convoy main turrets and point defence present. Left UI region ~43–46% calm with very faint background nebula; no major hulls in left 40%. Distant convoy armament and minor detail approximate; no empty large hero pads. Important main subject fits 19.5:9 crop.

**Exact image-generation prompt:**

~~~text
Use case: stylized-concept, Space Corsair scene 10 cinematic launch/loading cover, cover_wraith. Generate ONE widest-landscape 2:1 high-quality realistic volumetric 3D space-battle painting. Ref 1 third-party fleet battle style ONLY: lighting, photoreal metal detail, scale, atmospheric layering, vast grim space; do NOT copy its ships, elements or composition. Ref 2 exact Wraith Stage 5 Varn strike battleship. Ref 3 exact Wraith purple/gold triple-barrel turret. Ref 4 convoy sheet: actual Ironclad Tortoise (left), Ironclad frigate (middle), Ironclad battlecruiser (right) and their gold/olive double cannon turrets below. Ref 5 actual Ironclad small rotary autocannon design.
STRICT FRAME: LEFT 45% is a black/dark low-contrast quiet area, deliberately large for title UI, only a few faint distant pinpoint stars and smoky deep-blue nebula almost black, no nearby objects, ships, weapon flashes, large asteroids, bright particles, horizon or trails. Do not let ANY ship extend left of x=47%. More zoomed out than earlier covers, all primary subjects in x=49–98% and y=15–85%. Place Wraith centered at x=69%, y=40%, smaller footprint than half frame, swooping from upper-right-dark nebula downward toward convoy in lower-right. Three-quarter raised oblique view that shows the entirety of Wraith dorsal silhouette and all its batteries; strong dynamic diagonal with nose angled down-right, its rear toward upper-left BUT remain right of x=48%, cruiser attack dives onto the much smaller convoy below. Leave breathing space.
Recreate Wraith's exact S5 planform: recognizable elongated sharp single needle prow extending from broad streamlined angular diamond/drop-shaped armored shoulders; dark plum/charcoal armour with subtle faded lighter lavender diagonal panels, exposed black segmented recesses and machinery, narrow central spine, amber oval midline power window, two multiport missile blocks near prow (fixed ports not gun sockets), paired recessed square hatches mid-aft, two flat square amber stern exhaust vents. No crest/markings, no additional wings or cap engine design. Three large hardpoints precisely on existing sockets: ONE centerline fore mount and TWO symmetric lateral midship mounts. ALL THREE occupied by Ref 3 triple-barrel purple/gold turrets, all barrels and mounts readable, aimed down-right at convoy. Dark nebula backlights its physical shadowed armor, ambush motion shown by a faint short thrust wash and mist rolling open around prow.
Ironclad convoy consists of a Tortoise armored hauler with one visible double gun and amber exhausts, smaller escort frigates with one armed central socket each, battlecruiser escort with four visible mounted twin olive turrets. Any additional visible weapon pads or sub-turret sockets are armed with compact rotary turrets; don't expose blank circles. Make them physically smaller distant but recognizable from gray/olive thick blocky industrial hull references. They return amber fire while Wraith's triple main guns fire localized gold-white salvos, one convoy ship damaged and shedding fragments, tactical ambush in vast threatening space. All bright action x≥50%. Cool blue-black and dark purple nebula with narrow warm rim lighting, bright small localized weapon flashes, huge scale, realistically rendered 3D not flat sprite; scene does not resemble earlier close-crop battle. No text, logos, emblems, UI or watermark. Single full-quality image.

---
Targeted correction prompt (first render rejected due to an exposed fore mount):

Precision correction to ref 1, my existing Wraith cover painting. Keep the exact 2:1 landscape framing, the large calm dark left 45%, nebula, convoy, battle, composition, camera, materials, all existing ship silhouettes, lighting and original positions. DO NOT redesign. Correct only the Wraith's turret positioning: its third triple-barrel cannon at the pointed nose is currently disconnected from its intended mount, leaving a conspicuous LARGE empty round socket immediately in front of the amber oval spine window. REMOVE the incorrectly placed forward-tip cannon assembly and install that same three-barrel purple-and-gold turret directly ON TOP of the large empty circular mount, so the entire circle is filled by its round turret base. Aim the relocated barrels down-right, toward the convoy target, firing the same salvo. Expose the original clean spearhead tip where the incorrect turret was located, with its original hull plating. Keep the other TWO existing lateral turrets precisely where they are. Exactly THREE visible turrets total: two lateral and one centered on round forward socket. No extra sockets, no empty circular mounts, no fourth turret. Ref 2 is the original exact Wraith S5 top-down source (see the centre socket location); ref 3 is the actual gun. Preserve all remaining features in reference 1 as closely as possible. No other changes, no text or watermark.
~~~

