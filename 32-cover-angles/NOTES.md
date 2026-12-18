# Bloodforge picker sample — owner review pending

ART-BRIEF-3.md at cbf1f295. Only cap_reaver. Three 1024×1024 RGB PNGs, resized and centered with extended background margins for approximately 80% coverage.

## Inputs and match rule

**All current and future cover-picker ships, every angle — no red/green navigation lights.** Omit the lamps and their halos even when present on game sprites. Retain functional engine, furnace and weapon lighting.

Compare every final side by side with its game sprite before commit. Require roughly 75% visual correspondence or better across silhouette, layout, colours and signature parts. Regenerate below threshold with the matching sprite as primary input. Attach the sprite to every future generation. Use work/packart_stages/modart/<ship>_stage5.webp where present.

Bloodforge has no separate cap_reaver_stage5.webp (404 at cbf1f295 and branch tip). ART-BRIEF-2 identifies work/modart/cap_reaver.webp as final. Verified that sprite, codex/onboarding/ref-scale-bloodforge.png and work/modart/hw_turret_cap_reaver.webp against cbf1f295. Selected Imperator v5 edit source supplied lighting only. Rear draft also referenced front draft. Final front and rear corrections used the game sprite first, then draft and scale reference. Belly used sprite, corrected front and scale reference.

## Side-by-side visual checks before commit

All three pass the approximate 75% owner threshold by visual judgment, not pixel similarity. Shared rust and charcoal wedge, three serrated bow points, overlapping flank plates and six engines. Panel seams and proportions vary in perspective.

- _1 high front, bow down-right. Eight twin guns in four pairs, four furnace sections. Corrected missing pair and engine count. Steep overhead view.
- _2 high rear. Eight mounts and four grilles. Corrected seven exhausts to six. Small central stern divider.
- _3 low belly. Six drives and toothed claws visible. Dorsal guns mostly occluded, so their count cannot be checked from below. Ribbing and ventral heat grilles inferred from dorsal design.

## cap_reaver_1.png prompts

Edit image 1 into a SQUARE 1024x1024 cover-picker portrait. Retain its cinematic painted volumetric metallic rendering and warm rim light but REMOVE the entire battle, all objects and the olive ship. Replace with ONE Bloodforge alone in near-black empty space, subtle diffuse dark red backglow. No text, firing, missiles, trails, scenery, debris or other ships. Image 2 exact hull, image 3 exact armed layout and scale, image 4 turret closeup. Match this weathered iron oxide red thick elongated wedge with charcoal mechanical ribs, overlapping swept serrated flank plates, three sharp bow prongs (straight central spear and two jagged inward claws), four orange louvered furnace grilles down the central dorsal spine and SIX orange engines across stern. Exactly EIGHT compact rust-red circular twin cannons with orange coil vents, four down EACH side of spine in symmetric pairs. Each base fits inside socket, 8% hull length. All silent, aligned forward. Center whole ship, fully visible, occupying 80% canvas width, clear margins. HIGH FRONT three-quarter view looking DOWN from above and ahead of prow. The large near bow points to the viewer's RIGHT and slightly down, stern recedes toward upper left. Both rows of four small deck guns clearly countable. Show thickness of near flank. Strong dimensional shading, stylised 2.5D illustration.

Correction on draft: Add exactly TWO additional tiny matching round twin gun turrets to the empty red deck armor flanking the foremost furnace near the claws. One at (600,685), one at (923,626). This makes FOUR pairs total, eight turrets. Keep existing six guns, sharp prow, flank, lighting, camera and framing. Six engine tips at upper left stern. Square.

Sprite-first edit: First sprite authoritative for ship identity. Correct image 2 front portrait. Six bronze engine tips at upper left instead of five, two groups of three, and make two smallest twin guns by the bow the same size as the six other guns. Preserve exactly eight guns in four pairs as layout image 3, 4 furnace grilles, weathered red armor, right-facing sawtooth bow and high front quarter camera of second painting. Square black space with faint red glow.

## cap_reaver_2.png prompts

Edit image 1 into a SQUARE 1024x1024 cover-picker portrait. Retain its cinematic painted volumetric metallic rendering and warm rim light but REMOVE the entire battle, all objects and the olive ship. Replace with ONE Bloodforge alone in near-black empty space, subtle diffuse dark red backglow. No text, firing, missiles, trails, scenery, debris or other ships. Image 2 exact hull, image 3 exact armed layout and scale, image 4 turret closeup. Match this weathered iron oxide red thick elongated wedge with charcoal mechanical ribs, overlapping swept serrated flank plates, three sharp bow prongs (straight central spear and two jagged inward claws), four orange louvered furnace grilles down the central dorsal spine and SIX orange engines across stern. Exactly EIGHT compact rust-red circular twin cannons with orange coil vents, four down EACH side of spine in symmetric pairs. Each base fits inside socket, 8% hull length. All silent, aligned forward. Center whole ship, fully visible, occupying 80% canvas width, clear margins. HIGH REAR 3/4 looking DOWN at the whole deck from behind. Stern nearest viewer at lower RIGHT, bow recedes toward upper LEFT. SIX separate fiery circular orange exhaust ports side by side in one single row facing viewer, count 6. FOUR evenly spaced pairs of turrets flanking four furnace sections, 8 guns total. Image 5 shows same ship from opposite angle for material consistency only. Rotate camera 180 degrees from that reference, engines closest to viewer.

Sprite-first edit: Image 1 is the exact game ship. Correct ONLY engine count on image 2 rear 3/4 painting. Replace seven engines with SIX as on sprite: two groups of THREE circular orange engines separated by a tiny center divider. Three on left and three on right. Preserve all eight twin guns, four grilles, claw bow, silhouette and dark background of second image exactly. Third image turret scale only. Square.

## cap_reaver_3.png prompts



Sprite-first edit: Square 1:1 single spaceship portrait. Image 1 exact authoritative top-down game sprite, image 2 painted ship, image 3 dorsal gun layout. Move the camera BELOW the same ship for a dramatic LOW three-quarter belly hero shot. Look UP along the massive underside from below the bow. The near huge serrated three-pronged bow extends toward UPPER RIGHT, the six engine housings recede to lower left. Reveal dark ventral keel, weathered rust-red overlapping angular armor, structural ribs, charcoal machinery, four recessed orange louvered heat vents along underside reflecting dorsal furnace spine. Upper deck with all eight twin guns is on top and naturally hidden on far side, only tiny silhouettes along upper edge if visible. No guns on belly. Strong golden rim along sawtooth blades, warm reflected light wrapping the deep underside, dimensional painterly 2.5D. Keep the full recognizable wide tapering hull, not a side profile, no cropped tips, 10 percent margin. Empty near black space with subtle diffuse crimson glow. No other ships, no firing, no text.


## Bloodforge v2 — owner review

Three 1024×1024 PNG exports. Every generation used the full game sprite work/modart/cap_reaver.webp and the separate close-up work/modart/hw_turret_cap_reaver.webp as the first two inputs (lossless PNG decoding, source blobs 0464d44d and bfc7bd71). Front used v1 front. Rear used v1 rear and revised front. First belly attempt used v1 belly and both revised high views. Rejected tiled flank treatment and regenerated using both revised high views instead of v1 belly.

Side-by-side check against cap_reaver.webp before commit. All three pass the approximate 75% visual threshold for visible silhouette, layout, colours and signature parts. Scale assessed visually in perspective, including the distinction between gun body and outer ring.

- Front: four furnace sections, serrated three-prong bow, eight vented twin mounts in four pairs, six dark engine housings without glowing faces.
- Rear: eight paired-barrel mounts, six glowing drives and four furnace sections. Outer socket rims appear slightly larger than 8% in places.
- Belly: claw bow, swept overlapping plates, dark mechanical ribs, four hot grilles and hidden engines. Four near-side twin barrel tips visible. Dorsal bases and far row occluded. Ventral construction inferred from sprite.

### cap_reaver_1_v2.png prompts


Square 1024x1024 2.5D ship portrait. Image 1 authoritative game sprite. Image 2 exact Reaver twin turret close-up. Image 3 painting to edit. Retain rust-red worn armor, charcoal ribs, trident sawtooth bow, faint red halo on nearly black, single complete ship with 10% margin, no text or firing. Eight small guns in four dorsal pairs only, inside sockets diameter 8% ship length. Match image 2 closely: wide notched iron armored ring with many tiny orange vent slots around rim, pronounced boxy red breech block centered between TWO short dark barrels with amber coil bands. Keep exact third image high front camera and layout. Replace all eight cylindrical guns with detailed turret copies. At upper left remove ALL orange rings from rear engines. Camera is in FRONT. Show only six dark shadowed armored nozzle housing tops behind deck plates. Exhaust apertures point AWAY completely invisible, absolutely no illuminated exhaust edges. Preserve four bright furnace grilles.


### cap_reaver_2_v2.png prompts


Square 1024x1024 2.5D ship portrait. Image 1 authoritative game sprite. Image 2 exact Reaver twin turret close-up. Image 3 painting to edit. Retain rust-red worn armor, charcoal ribs, trident sawtooth bow, faint red halo on nearly black, single complete ship with 10% margin, no text or firing. Eight small guns in four dorsal pairs only, inside sockets diameter 8% ship length. Match image 2 closely: wide notched iron armored ring with many tiny orange vent slots around rim, pronounced boxy red breech block centered between TWO short dark barrels with amber coil bands. Edit ONLY the guns of image 3. Keep its high REAR 3/4 view, stern nearest viewer bottom right, two groups of three glowing orange exhausts, bow receding upper left. Four pairs of small guns, identical to image 4 gun style, keep same size as third image or slightly smaller. Each embedded in deck with barrels aiming toward distant bow upper left. Preserve four furnace grilles, six glowing exhaust faces, serrated plates, null background.


### cap_reaver_3_v2.png prompts


Square 1024x1024 2.5D ship portrait. Image 1 authoritative game sprite. Image 2 exact Reaver twin turret close-up. Image 3 painting to edit. Retain rust-red worn armor, charcoal ribs, trident sawtooth bow, faint red halo on nearly black, single complete ship with 10% margin, no text or firing. Eight small guns in four dorsal pairs only, inside sockets diameter 8% ship length. Match image 2 closely: wide notched iron armored ring with many tiny orange vent slots around rim, pronounced boxy red breech block centered between TWO short dark barrels with amber coil bands. REDO the low belly angle from scratch. Camera BELOW and in FRONT of the three pronged bow, offset to the side, looking UP under the ship. Near huge claw bow at upper right, stern receding to lower left. Strong perspective foreshortening. Keep four recessed glowing amber grilles underneath the keel from image 3. Critically HIDE ALL engine openings behind stern armor. Absolutely NO glowing engine faces, no orange circles at back. We see ONLY the shadowed cylindrical sides pointing AWAY. Rebuild the visible side flank to match image 4 and 5 exactly: overlapping swept back red serrated plates, evenly thick armored scales over dark mechanical ribs. Show a narrow strip of upper silhouette with a few near-side twin gun tips peeking over edge. All dorsal turret bases naturally occluded by deck. No guns underneath. Volumetric dramatic rim lighting and worn metallic surface.

Square 1024x1024 2.5D ship portrait. Image 1 authoritative game sprite. Image 2 exact Reaver twin turret close-up. Image 3 painting to edit. Retain rust-red worn armor, charcoal ribs, trident sawtooth bow, faint red halo on nearly black, single complete ship with 10% margin, no text or firing. Eight small guns in four dorsal pairs only, inside sockets diameter 8% ship length. Match image 2 closely: wide notched iron armored ring with many tiny orange vent slots around rim, pronounced boxy red breech block centered between TWO short dark barrels with amber coil bands. ORBIT camera underneath this vessel to a heroic low three quarter angle, BELOW and ahead of the bow. Look UP along the belly. Huge claw bow with central spike points toward viewer upper RIGHT. Rear recedes to left, engines hidden behind hull with NO exhaust glow. We see the UNDERSIDE and one thick flank. Match the exact dark red chipped broad sawtooth flank blades of images 1,3,4: a single sequence of four broad swept angular overlapping thick plates with jagged triangular tips pointing aft. Deep shadow between plates. Avoid tiled scales or thin fins. Underside has a dark armored central keel with four glowing orange rectangular louvered belly grilles and exposed heavy industrial ribs. All gun mounts are on far upper deck hidden from below except a few tips peeking above the silhouette. Absolutely no belly guns. Strong dimensional foreshortening, cinematic warm side rim and black shadows. Show entire vessel.


## Bloodforge v3 — navigation lights removed

Source images are the three corresponding v2 files at 7d4e4e8b. Each edit included work/modart/cap_reaver.webp and work/modart/hw_turret_cap_reaver.webp. Only the two local lamp repairs per view were composited onto the originals. Verified zero RGB differences beyond 35 px from each lamp center. All three 1024×1024 exports passed the side-by-side 75% visual match check. Dorsal mounts remain occluded in the belly view.

### cap_reaver_1_v3.png prompt

Precise retouch ONLY of image 1. Preserve registration exactly, same framing, angle, darkness, colors and scale. Erase the tiny bright red navigation bulb on the left rim near (218,416) and tiny lime green navigation bulb on the upper right rim near (653,312) on a 1024 square grid. Remove colored light halos and replace those two lamps with continuous worn dull rust metal matching adjacent plating and dark space. No navigation lights anywhere. Change nothing else. Keep every amber mechanical vent and grille. Images 2 and 3 are the ship sprite and turret references for identity only, ignore navigation lamps on them.

### cap_reaver_2_v3.png prompt

Precise retouch ONLY of image 1. Preserve registration exactly, same framing, angle, darkness, colors and scale. Erase the tiny bright red navigation bulb on the left rim near (293,619) and tiny lime green navigation bulb on the upper right rim near (614,341) on a 1024 square grid. Remove colored light halos and replace those two lamps with continuous worn dull rust metal matching adjacent plating and dark space. No navigation lights anywhere. Change nothing else. Keep every amber mechanical vent and grille. Images 2 and 3 are the ship sprite and turret references for identity only, ignore navigation lamps on them.

### cap_reaver_3_v3.png prompt

Precise retouch ONLY of image 1. Preserve registration exactly, same framing, angle, darkness, colors and scale. Erase the tiny bright red navigation bulb on the left rim near (166,542) and tiny lime green navigation bulb on the upper right rim near (595,233) on a 1024 square grid. Remove colored light halos and replace those two lamps with continuous worn dull rust metal matching adjacent plating and dark space. No navigation lights anywhere. Change nothing else. Keep every amber mechanical vent and grille. Images 2 and 3 are the ship sprite and turret references for identity only, ignore navigation lamps on them.

## Bloodforge v4 — transparent showcase sample for review

All three cutouts are 1024×1024 RGBA, trimmed, proportionally scaled and centered with transparent margins. No red/green navigation lights. The earlier near-black backdrop is removed for this presentation.

Each generation used work/modart/cap_reaver.webp, work/modart/hw_turret_cap_reaver.webp, the corresponding v3 portrait and the private apex_stormbreaker_capital_loading.png at JosePriet/global-assault-offline 402e982 for lighting and framing only. Also inspected Aphelion and Arc Excidium cutouts. No external ship assets included.

Side-by-side visual check against cap_reaver.webp before commit: all three pass the approximate 75% threshold on identifiable geometry, palette and layout. Camera elevations and mount scale are visual estimates. Plate seams vary by view.

- _1: high front diagonal, bow lower right, target elevation 35°. Selected to show the claw silhouette, four furnace sections and eight small vented twin guns at once. Engine housings dark.
- _2: reverse rear diagonal. Reveals the six glowing drives in two banks of three while retaining all four gun pairs.
- _3: low front quarter looking up. Shows how the serrated plates overlap and frame the keel. Replaced a draft that exposed a flank gun. The underside is inferred. Only four near-side pairs of barrel tips peek over the edge. Exhausts hidden.

### cap_reaver_1_v4.png prompts

Make ONE isolated game ship studio showcase cutout on real transparent alpha. Square 1024x1024, complete silhouette fills 92% with narrow clear margins. Image 1 exact Bloodforge game sprite, image 2 exact turret close-up, image 3 same ship material and geometry. Fourth image for STUDIO LIGHTING and framing only, never copy its design. Bright crisp neutral overhead key, subtle cool fill lighting reveals dimensional metal in shadows, clean finely textured game model, no fiery rim or vignette. Rust-red chipped overlapping swept sawtooth armor, graphite machinery, three-pronged bow with central spear between serrated hooked claws, FOUR orange furnace sections down spine. EIGHT small twin guns in FOUR PAIRS flanking the spine, one pair per grille. Each has a notched vented armored round ring, rust box breech and twin short coil barrels. Base 8% hull length, all idle. Six engines across stern. No red or green navigation bulbs. No other ship, no firing, no text, platform, shadow on ground, backdrop, trails or ambient glow outside silhouette. Signature high front three-quarter diagonal like fourth image. Camera 35 degrees above deck. Bow near viewer lower RIGHT, stern away upper LEFT. Show the shaded tops of six nozzle housings only. NO glowing engine faces. All eight weapons readable. Orthographic showcase.


### cap_reaver_2_v4.png prompts

Make ONE isolated game ship studio showcase cutout on real transparent alpha. Square 1024x1024, complete silhouette fills 92% with narrow clear margins. Image 1 exact Bloodforge game sprite, image 2 exact turret close-up, image 3 same ship material and geometry. Fourth image for STUDIO LIGHTING and framing only, never copy its design. Bright crisp neutral overhead key, subtle cool fill lighting reveals dimensional metal in shadows, clean finely textured game model, no fiery rim or vignette. Rust-red chipped overlapping swept sawtooth armor, graphite machinery, three-pronged bow with central spear between serrated hooked claws, FOUR orange furnace sections down spine. EIGHT small twin guns in FOUR PAIRS flanking the spine, one pair per grille. Each has a notched vented armored round ring, rust box breech and twin short coil barrels. Base 8% hull length, all idle. Six engines across stern. No red or green navigation bulbs. No other ship, no firing, no text, platform, shadow on ground, backdrop, trails or ambient glow outside silhouette. Reverse high rear quarter view, exactly the pose in third image. Bow pointing away to UPPER LEFT. Stern closest viewer LOWER RIGHT. Six glowing orange exhaust faces in ONE row of two groups of THREE, small central divider. Show FOUR gun mounts down each side clearly. No green or red dots. Preserve serrated armor.


### cap_reaver_3_v4.png prompts

Make ONE isolated game ship studio showcase cutout on real transparent alpha. Square 1024x1024, complete silhouette fills 92% with narrow clear margins. Image 1 exact Bloodforge game sprite, image 2 exact turret close-up, image 3 same ship material and geometry. Fourth image for STUDIO LIGHTING and framing only, never copy its design. Bright crisp neutral overhead key, subtle cool fill lighting reveals dimensional metal in shadows, clean finely textured game model, no fiery rim or vignette. Rust-red chipped overlapping swept sawtooth armor, graphite machinery, three-pronged bow with central spear between serrated hooked claws, FOUR orange furnace sections down spine. EIGHT small twin guns in FOUR PAIRS flanking the spine, one pair per grille. Each has a notched vented armored round ring, rust box breech and twin short coil barrels. Base 8% hull length, all idle. Six engines across stern. No red or green navigation bulbs. No other ship, no firing, no text, platform, shadow on ground, backdrop, trails or ambient glow outside silhouette. Dramatic low front quarter hero angle from BELOW the bow, looking UP past huge serrated claws into armored belly as image 3. Bow high right, stern recedes lower left. Four amber louvered belly vents along keel, same swept sawtooth plates along flank. Dorsal turrets naturally hidden except for four tiny twin barrel tips over near flank. No guns underneath. Engines completely hidden, no glowing exhaust faces. Reveal the undercarriage in crisp studio fill light. Keep entire ship inside canvas.

Rejected above due to exposed flank gun. Replacement:
Use image 1 as authoritative game hull plan, image 2 turret detail only for barely visible tips. Precisely isolate image 3 as a transparent square PNG cutout, studio relight as image 4 (lighting quality only). Keep the exact angle, silhouette, grilles and armor geometry of image 3 unchanged, remove space background and halo entirely. Neutral studio softbox illumination showing chipped rusty red metal and steel detail. This is a view from BELOW looking up, NO visible turret bases at all, no weapons on sides or underside, only four tiny pairs of tips barely peeking over the top edge as in image 3. No visible exhausts, nav lights, text or shadows outside. One complete ship only, clear margin on all sides.
