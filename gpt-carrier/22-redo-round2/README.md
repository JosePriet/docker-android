# Review redos, round 2 (owner review 2026-12-08)

Source: owner's marks and notes on the hull review page (https://claude.ai/artifact/ESqzYoXFewZsUBZpaeN2py). Only FIX and REDO stages below need new art. KEEP stages are approved anchors: match them, do not redraw them. Owner notes are quoted verbatim.
FIX = targeted change to the existing image. REDO = draw that stage again.
Output: commit each ship to gpt-results/20-review-redos-r2/<faction>/<art>/<art>_stage<N>.png (base hulls: <art>.png), same canvas, transparent background, same orientation as now.

## Rules for every ship (owner, apply across the board)

1. THRUSTERS (owner, on Foundry Sentinel): "please stop making giant ships with infinite thrusters, you can increase their size a bit or add some other propulsion systems around it but dont just copy and paste the same thing across a section without leaving any empty space, even in halo, eve or real ships theres some space left between those to allow for better propulsion and cooling, among other things which I think could be applied across the board for ships that still need to change or get fixed, regardless of faction."
2. CAMO + EMBLEM (owner, on Imperator): "battleships and titans (and any class in between) should definitely have some sort of representative camo design that varies per hull and shows an insignia or emblem pertaining to their faction somewhere on the hull." Applies to battlecruiser, battleship, titan and capital hulls of every faction in this round.
3. Progression: each stage a clear forward step s1 to s5; no stage may look like an earlier one; s5 is the final form.
4. Do not copy another faction's look (owner flagged Varn copying Reaver/Spartan, Warden copying others).

## Faction direction (owner, this review)

- HELION: the new Helion titan is the reference. Owner: "the colors are actually what I'd think in conjunction with Raven's could be used faction wide for the coloring scheme of ships and perhaps some semblance of the designs... an old relic like ship... powered by an unknown force as it has no visible electrical power systems... Take notes from these ships when it comes to redesigning the other ships that are still missing." Use the Helion titan + Raven s4/s5 palette and relic look for every Helion fix/redo.
- IRONCLAD: rules 1 and 2 above. Tempest s4-s5 must follow on from s1-s3.
- KRE'TARI: "remove entirely the red and green light at each side, for all ships of this faction." More scary and fleshy: half flesh, half bone where armour would be; green sac organs may stay or be added to show organs/blood flow. Turrets: flesh base ringed by a thin small circle of bone. No propulsion/thruster shapes on Kre'tari (they move by tentacles/limbs as if swimming).
- REAVER: keep the blood-red palette target (secret_reaver s5 tone at s5). Sharper and scarier toward s5.
- SPARTAN: overwhelming tech; see per-ship notes.
- WARDEN: the new Warden titan is the reference (owner: resembles Iron Saga mechs; "if most ships of this faction followed up on the new design or take some inspiration from star wars, they could look really good and unique"). Propulsion must not look like docking/gravity hooks.
- VARN (corporate harvester cartel): owner on the Varn frigate: "remove the gold like structures below and leave only the 2 protuding tube like things at the center as the sort of propulsion system." On Hydra: "this looks like a carbon copy of the blood faction guy's ships except you keep on adding more gold tubes all around...which just looks uncanny." On Sunlance: "try not to copy too much from spartans." So for every Varn ship: drop the gold tube/structure clutter, stop looking like Reaver or Spartan, keep harvester-cartel identity (maws, tractor arms, corporate plating) in its own shape language. Nebula Moth: "the name is Nebula Moth but that doesn't mean you need to make it a literal giant moth."

## Per ship

### Reaver

**Albatros** (Cruiser, `albatros`)
- s1: **KEEP** — `gpt-results/20-review-redos/reaver/albatros/albatros_stage1.png`
- s2: **KEEP** — `gpt-results/20-review-redos/reaver/albatros/albatros_stage2.png`
- s3: **KEEP** — `gpt-results/20-review-redos/reaver/albatros/albatros_stage3.png`
- s5: **FIX** — `gpt-results/20-review-redos/reaver/albatros/albatros_stage5.png`
- Owner: "I need s5 to be sharper around the edges, the design is mighty fine as is so it only needs slight changes."

**Raptor** (Cruiser, `raptor`)
- s2: **REDO** — `gpt-results/20-review-redos/reaver/raptor/raptor_stage2.png`
- s3: **KEEP** — `gpt-results/20-review-redos/reaver/raptor/raptor_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/reaver/raptor/raptor_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/reaver/raptor/raptor_stage5.png`

**Warlord** (Battlecruiser, `warlord`)
- s2: **KEEP** — `gpt-results/20-review-redos/reaver/warlord/warlord_stage2.png`
- s3: **KEEP** — `gpt-results/20-review-redos/reaver/warlord/warlord_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/reaver/warlord/warlord_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/reaver/warlord/warlord_stage5.png`
- Owner: "from s3 to s4 there's an odd change? I like the design on the winged parts of the s3 but that seems to go a bit backwards on s4? well its fine as long as it becomes a bit sharper and scarier."

**Pillager's Due (secret Reaver)** (Battleship, `secret_reaver`)
- s1: **KEEP** — `gpt-results/20-review-redos/reaver/secret_reaver/secret_reaver_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/reaver/secret_reaver/secret_reaver_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/reaver/secret_reaver/secret_reaver_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/reaver/secret_reaver/secret_reaver_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/reaver/secret_reaver/secret_reaver_stage5.png`
- Owner: "Reduce the amount of "thrusters" on the s5-3 forms and change the coloring scheme from s2 to s4, you're just slowly painting over different parts rather than a slow overall color tone change to the full hull. The other hulls achieved that just fine. the protuding horns don't change much from s1 to reach s5 and the circle things below it pop in during s2-4 and disssapear on s5? there's some clear design inconsistencies here."

**Crimson Throne** (Titan, `crimson_throne`)
- s1: **KEEP** — `gpt-results/20-review-redos/reaver/crimson_throne/crimson_throne_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/reaver/crimson_throne/crimson_throne_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/reaver/crimson_throne/crimson_throne_stage3.png`
- s4: **KEEP** — `gpt-results/20-review-redos/reaver/crimson_throne/crimson_throne_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/reaver/crimson_throne/crimson_throne_stage5.png`
- Owner: "there's no change from s1 to s2? like none at all. That in turn makes s3 look a bit out of place, also comparing it to s4 it looks like a recolored version since there isn't much of a difference there."

### Ironclad

**Foundry Sentinel (secret Ironclad)** (Battleship, `secret_ironclad`)
- s2: **FIX** — `gpt-results/20-review-redos/ironclad/secret_ironclad/secret_ironclad_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/ironclad/secret_ironclad/secret_ironclad_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/ironclad/secret_ironclad/secret_ironclad_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/ironclad/secret_ironclad/secret_ironclad_stage5.png`
- Owner: "For the love of the lord, please stop making giant ships with infinite thrusters, you can increase their size a bit or add some other propulsion systems around it but dont just copy and paste the same thing across a section without leaving any empty space, even in halo, eve or real ships theres some space left between those to allow for better propulsion and cooling, among other things which I think could be applied across the board for ships that still need to change or get fixed, regardless of faction.(only if there's 2 or more retrofits to redesign, if there's 4 approved then theyre excluded.)"

**Tempest** (Battleship, `tempest`)
- s4: **REDO** — `gpt-results/20-review-redos/ironclad/tempest/tempest_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/ironclad/tempest/tempest_stage5.png`
- Owner: "??? what happened between s4 and s5, these two dont seem to go with the line of ships before them, apply what I quoted on previous notes."

**Ironclad titan** (Titan, `ironclad_titan_1`)
- base: **FIX** — `gpt-results/20-review-redos/ironclad/ironclad_titan_1/ironclad_titan_1.png`
- Owner: "Please apply what I quoted on previous notes (the ones I mentioned in general for the ironclad)"

### Helion

**Comet** (Frigate, `comet`)
- s1: **KEEP** — `gpt-results/20-review-redos/helion/comet/comet_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/helion/comet/comet_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/helion/comet/comet_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/helion/comet/comet_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/helion/comet/comet_stage5.png`
- Owner: "The protruding thing at the back on the very center really looks out of place, either remove it or find a way for it to not stand out that much."

**Far Meridian (secret Helion)** (Battlecruiser, `secret_helion`)
- s1: **KEEP** — `gpt-results/20-review-redos/helion/secret_helion/secret_helion_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/helion/secret_helion/secret_helion_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/helion/secret_helion/secret_helion_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/helion/secret_helion/secret_helion_stage4.png`
- Owner: "s2 through s4 look out of place a nd there's not much of a visible progression towards S5."

**Helion capital** (Capital, `helion_capital_1`)
- base: **FIX** — `gpt-results/20-review-redos/helion/helion_capital_1/helion_capital_1.png`
- Owner: "This one is almost there but design wise its missing a few things, I can't send them here on this website but the wing's design isnt fully there yet and neither are the protuding things at the very back? whatever those two things are."

### Kre'tari

**Harbinger** (Battlecruiser, `harbinger`)
- s4: **REDO** — `gpt-results/20-review-redos/kretari/harbinger/harbinger_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/kretari/harbinger/harbinger_stage5.png`
- Owner: "for the alien ships, or the kretari remove entirely the red and green light at each side, for all ships of this faction. also give the designs a more scary, fleshy look, or just tell me what things you're planning to add to the design (visual animations) that make it truly come alive without necessarily redoing the entire thing."

**Secret Kre'tari** (Battlecruiser, `secret_kretari`)
- s1: **KEEP** — `gpt-results/20-review-redos/kretari/secret_kretari/secret_kretari_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/kretari/secret_kretari/secret_kretari_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/kretari/secret_kretari/secret_kretari_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/kretari/secret_kretari/secret_kretari_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/kretari/secret_kretari/secret_kretari_stage5.png`
- Owner: "s1 and s5 are fine but just remove this "propulsion system" like looking thing at the bottom, these aliens don't need it, how they move around space is probably with mind power or some strange feature of their body, keep the tentacles near the bottom and bone like structures that emulate extremeties that allow them to "surf" in space as if they were swimming. oh and tell me what things you're planning to add to the design (visual animations) that make it truly come alive without necessarily redoing the entire thing."

**Kre'tari titan** (Titan, `kretari_titan_1`)
- base: **FIX** — `gpt-results/20-review-redos/kretari/kretari_titan_1/kretari_titan_1.png`
- Owner: "Ok, please follow my previous notes and keep these ships half flesh-like structures and half bone-like structures where they'd ideally be armored to survive and onslaught from enemy factions shooting at them."

**Kre'tari capital** (Capital, `kretari_capital_1`)
- base: **FIX** — `gpt-results/20-review-redos/kretari/kretari_capital_1/kretari_capital_1.png`
- Owner: "The design is fine on this ship but it needs a few retouches using the notes I've been mentioning, for the turrets they don't need to be entirely fleshy like they can have a flesh like base with bone surrounding it in a thin small circle that cover's these places where the ships' "turrets" or extremities used to attack other ships would be."

### Spartan

**SRS Resolute (secret Spartan)** (Battlecruiser, `secret_spartan`)
- s5: **FIX** — `gpt-results/20-review-redos/spartan/secret_spartan/secret_spartan_stage5.png`
- Owner: "hmm the design is a bit solid but there's no eye catching detail, the front part did call my attention but what was left behind only seems like another spartan s1 ship's hull, the front did lead me toward an interesting design but the hull's design itself didn't showcase anything in specific, what was this design trying to achieve exactly? I cant say what it is, but I dont fully like it, try to keep how the front looks and change a bit the hull itself"

**Verdant** (Battlecruiser, `verdant`)
- s4: **REDO** — `gpt-results/20-review-redos/spartan/verdant/verdant_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/spartan/verdant/verdant_stage5.png`
- Owner: "it's alright if s4 and s5 change how the ship looks, im not gonna complain as long as the ship clearly showcases visually a well armored but deadly ship that's armed to the teeth."

**Leviathan** (Titan, `leviathan`)
- s1: **FIX** — `gpt-results/20-review-redos/spartan/leviathan/leviathan_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/spartan/leviathan/leviathan_stage2.png`
- Owner: "hmm alright change a bit the propulsing system and how it looks and these two will do just fine, oh and remove the orb sitting at the center of s1-3, change how the rail looks too, at the very least that visual aspect shouldn't remain within these designs."

**Citadel (Spartan capital)** (Capital, `spartan_capital_1`)
- s2: **KEEP** — `gpt-results/20-review-redos/spartan/spartan_capital_1/spartan_capital_1_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/spartan/spartan_capital_1/spartan_capital_1_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/spartan/spartan_capital_1/spartan_capital_1_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/spartan/spartan_capital_1/spartan_capital_1_stage5.png`
- Owner: "for the citadel make it switch towards dark gold and instead of platinum, a dark carbon platinum around the hull, with smaller thrusters like S4 and the same level of detail for s5. In fact why not make the citadel some sort of opposite to leviathan? while leviathan boasts heavenly damage, decent damage reduction and good speed, why not make the citadel the tankiest human faction ship all around with...unlike other ships... a CRAZY shielding, reduce its effect hull by 40% compared to other ships of the same size but give it a shield that has no penalties and has innate damage reductions to all factions except kre tari, let's say 85%, 15% of all damage taken still goes through and damage your hull, the ship will have a 0.3% Hull regen speed to help it out a bit too, instead it wont feature any doomsday weapons as all it's systems will be fully focused around defense, with these change sin mind make some visual changes to the design for s3-5 too."

### Warden

**Seraph** (Destroyer, `seraph`)
- s1: **FIX** — `gpt-results/20-review-redos/warden/seraph/seraph_stage1.png`
- s2: **KEEP** — `gpt-results/20-review-redos/warden/seraph/seraph_stage2.png`
- s3: **KEEP** — `gpt-results/20-review-redos/warden/seraph/seraph_stage3.png`
- s4: **KEEP** — `gpt-results/20-review-redos/warden/seraph/seraph_stage4.png`
- s5: **KEEP** — `gpt-results/20-review-redos/warden/seraph/seraph_stage5.png`
- Owner: "s1 has some visual details that aren't replicated through s2-5, why's that? if anything s1 might be confused for s5 if you look at these ships closely, s5 seems to be s1,s4 is s2... and so on and so forth"

**Tidewarden** (Destroyer, `tidewarden`)
- s1: **REDO** — `gpt-results/20-review-redos/warden/tidewarden/tidewarden_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/warden/tidewarden/tidewarden_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/warden/tidewarden/tidewarden_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/warden/tidewarden/tidewarden_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/warden/tidewarden/tidewarden_stage5.png`
- Owner: "ok I dont know what happened to this faction but the whole propulsion systems seems to resemble more the gravity hooks space stations use to allow you to dock to them than a whole different propulsion system used solely by their ships. Also, progression is all around the place and there's no visually conclusive ship here."

**Wayfarer Prime (secret Warden)** (Cruiser, `secret_warden`)
- s1: **REDO** — `gpt-results/20-review-redos/warden/secret_warden/secret_warden_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/warden/secret_warden/secret_warden_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/warden/secret_warden/secret_warden_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/warden/secret_warden/secret_warden_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/warden/secret_warden/secret_warden_stage5.png`
- Owner: "same issue as the previous ship, design is all over the place and its clearly trying to copy some factions rather than making its own."

**Warden battleship** (Battleship, `warden_battleship_1`)
- base: **FIX** — `gpt-results/20-review-redos/warden/warden_battleship_1/warden_battleship_1.png`
- Owner: "change how the propulsion looks on this one (switch it back to the v34 one) and I think this design is good to go. Let's try to aim for star wars like designs with these ships maybe."

**Warden capital** (Capital, `warden_capital_1`)
- base: **FIX** — `gpt-results/20-review-redos/warden/warden_capital_1/warden_capital_1.png`
- Owner: "try to apply the things I've been mentioning on my notes for this ship's design"

### Varn

**Varn frigate** (Frigate, `varn_frigate_1`)
- base: **FIX** — `gpt-results/20-review-redos/varn/varn_frigate_1/varn_frigate_1.png`
- Owner: "remove the gold like structures below and leave only the 2 protuding tube like things at the center as the sort of propulsion system. I think that could make this a very solid design if done right."

**Cobalt** (Destroyer, `cobalt`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/cobalt/cobalt_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/cobalt/cobalt_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/cobalt/cobalt_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/cobalt/cobalt_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/cobalt/cobalt_stage5.png`
- Owner: "for now please apply what I mentioned on the previous ship's notes and let me see how it looks."

**Cardinal** (Cruiser, `cardinal`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/cardinal/cardinal_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/cardinal/cardinal_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/cardinal/cardinal_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/cardinal/cardinal_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/cardinal/cardinal_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction."

**Hydra** (Cruiser, `hydra`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/hydra/hydra_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/hydra/hydra_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/hydra/hydra_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/hydra/hydra_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/hydra/hydra_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction. oh and, this looks like a carbon copy of the blood faction guy's ships except you keep on adding more gold tubes all around...which just looks uncanny"

**Indemnity Crown (secret Varn)** (Battlecruiser, `secret_varn`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/secret_varn/secret_varn_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/secret_varn/secret_varn_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/secret_varn/secret_varn_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/secret_varn/secret_varn_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/secret_varn/secret_varn_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction."

**Sovereign** (Battlecruiser, `sovereign`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/sovereign/sovereign_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/sovereign/sovereign_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/sovereign/sovereign_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/sovereign/sovereign_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/sovereign/sovereign_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction."

**Sunlance** (Battlecruiser, `sunlance`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/sunlance/sunlance_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/sunlance/sunlance_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/sunlance/sunlance_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/sunlance/sunlance_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/sunlance/sunlance_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction. Oh and try not to copy too much from spartans, its noticeable in this design."

**Bastille** (Battleship, `bastille`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/bastille/bastille_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/bastille/bastille_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/bastille/bastille_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/bastille/bastille_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/bastille/bastille_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction."

**Wraith** (Battleship, `wraith`)
- s1: **FIX** — `gpt-results/20-review-redos/varn/wraith/wraith_stage1.png`
- s2: **FIX** — `gpt-results/20-review-redos/varn/wraith/wraith_stage2.png`
- s3: **FIX** — `gpt-results/20-review-redos/varn/wraith/wraith_stage3.png`
- s4: **FIX** — `gpt-results/20-review-redos/varn/wraith/wraith_stage4.png`
- s5: **FIX** — `gpt-results/20-review-redos/varn/wraith/wraith_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction."

**Varn titan** (Titan, `varn_titan_1`)
- base: **FIX** — `gpt-results/20-review-redos/varn/varn_titan_1/varn_titan_1.png`
- Owner: "Follow what I said on my previous notes here for this faction. The new design looks a bit interesting though but I'd need some explanation on what exactly was the visual goal here since I'm a little lost here."

**Nebula Moth** (Capital, `moth`)
- s1: **REDO** — `gpt-results/20-review-redos/varn/moth/moth_stage1.png`
- s2: **REDO** — `gpt-results/20-review-redos/varn/moth/moth_stage2.png`
- s3: **REDO** — `gpt-results/20-review-redos/varn/moth/moth_stage3.png`
- s4: **REDO** — `gpt-results/20-review-redos/varn/moth/moth_stage4.png`
- s5: **REDO** — `gpt-results/20-review-redos/varn/moth/moth_stage5.png`
- Owner: "Follow what I said on my previous notes here for this faction. Also, the design itself didn't change much here from the previous one, I know the name is Nebula Moth but that doesn't mean you need to make it a literal giant moth looks wise."

### Note-only fix (stage marked Keep, but the owner asked for a change)

**Hornet** (Destroyer, `hornet`)
- s4 (alt pick A): **FIX** — `gpt-results/20-review-redos/spartan/hornet/S4_pick_A.png`
- Owner: "s4 also has floating wings around it too btw just not as detailed , don't just leave it as a floating diamond."

## Not art (handled by Claude, do not draw)

Owner notes on Monolith (speed-based colour change, s5 burn aura), Citadel (shield/tank rebalance), Ironclad capital (vent animation) and the Kre'tari animation ideas are gameplay/effect items routed to Claude.
Citadel visual part IS art: "make it switch towards dark gold and instead of platinum, a dark carbon platinum around the hull, with smaller thrusters like S4 and the same level of detail for s5" plus visual changes for s3-s5 that read as the tankiest, shield-focused human ship (no doomsday weapons).

## Questions to answer in your summary

1. Varn titan: owner asks "what exactly was the visual goal here".
2. Kre'tari: owner asks what visual animations you would add (to harbinger and the secret Kre'tari) to make them feel alive without redrawing everything. List ideas; Claude/Gemini decide the effects.

## Ability art (#21) fixes

Owner reviewed the #21 ability art. Sources: `gpt-results/21-abilities/<item>/`. Commit fixes to `gpt-results/21-abilities-r2/<item>/` with the same file names.

**02 Verdant wings, s4** — FIX `verdant_stage4_wingL.png`, `verdant_stage4_wingR.png`
- Owner: "The wings seem to be taking extra parts from what would be the base hull on s4, so that needs a little change."
- Wings must hold only wing parts; the hull keeps all of its own body. Recheck the hull+wings assembly lines up.

**03 Ironclad sub-turrets** — FIX all stage mount sheets: imperator s1-s5; ironside, sanctum, secret_ironclad, tempest base + s1-s5; tortoise base.
- Owner (Imperator): "The turrets aren't big enough to be noticeable; make them 2.5x bigger on average then scale it down to 2.0x if I'm not convinced on the next run. Also on s5 they just disappear? Where did they go"
- Owner (Ironside): "s3 is empty and the turrets once more aren't noticeable enough here."
- Owner (Sanctum): "Since this hull is larger the turrets could do with at least being visible, the way theyre place is fine but there's no way to distinguish them visually."
- Same issue on Secret Ironclad, Tempest, Tortoise.
- Do: turrets 2.5x current size on average, clearly readable against the hull (contrast, outline, shadow). Keep current placement. Imperator s5 and Ironside s3 must have their turrets. Update `ironclad_subturret_twin.png` if it no longer matches, and update `mount_points.csv` (positions/sizes).

**04 Ironclad armour, stripped looks** — note-only fix (marked Keep): `sanctum_*stripped`, `secret_ironclad_*stripped`, `tortoise_stripped` (base + all stages).
- Owner: larger hulls should show more damage on the inner armour once stripped; Secret Ironclad's stripped look "doesn't look all that different from the base design"; Tortoise "needs to show its inner armor a bit more damaged".
- Do: heavier damage on the exposed inner armour (scorched, dented, torn plating, exposed structure), still the same silhouette and aligned to the armoured version. Other hulls' stripped looks stay.

**06 Brood-Mother** (`kretari_titan_1` parts) — FIX `kretari_titan_1_hull.png`, `kretari_titan_1_stern_organL.png`, `kretari_titan_1_stern_organR.png`
- Owner points to the Kre'tari hull notes above: no red/green side lights, half flesh / half bone armour, no propulsion, turrets as flesh bases ringed with thin bone.
- Rebuild the hull and stern organs to match the redone `kretari_titan_1` from this round; other limbs were kept, so keep them attachable and matching. Do this after the Kre'tari titan fix.

**07 Kre'tari dimension shift** — after the Kre'tari hull redos in this round, regenerate the `_shifted` versions of every Kre'tari hull/stage that changed, with the side lights removed (owner: "this faction will completely eliminate the green and red lights to the sides"; Secret Kre'tari s5: "make changes in general based on my notes").

**Concept (owner request, one image)**: for an Ironclad hull still pending in this round, show what it would look like in the flat, 2D-like top-down style of the Frontier hull the owner liked, where the crew section stands out. Owner: "that design was probably among my favorites." Present it as a concept alongside the normal version, not a replacement.

## Glow masks for hulls already in the game (do LAST, after every fix/redo below and above)

The new hulls below went into the game, but their old glow masks no longer lined up, so they were removed. Draw new masks for the NEW hull art.
Reference files in `gpt-carrier/22-redo-round2/glow-masks/`: `<name>.webp` = new hull (draw on this), `OLD_<name>.webp` + `OLD_<name>_glow_e/_l.webp` = previous hull and its masks (format reference only).

- `hornet_stage4` (new hull from `gpt-results/20-review-redos/spartan/hornet/`)
- `ironclad_frigate_1`
- `ironclad_capital_1`

Format, per hull, two files:
- `<name>_glow_e.png`: engine/thruster exhaust glow only.
- `<name>_glow_l.png`: running lights, windows, emissive panels only.
- 1024x1024 RGBA, transparent everywhere else, pixel-aligned to the new hull (same canvas, same position). Colours as on the hull; no hull pixels.
If the Hornet s4 or Ironclad frigate/capital is redone again in this round, draw the masks for the final version.
Commit to `gpt-results/20-review-redos-r2/glow-masks/`.
