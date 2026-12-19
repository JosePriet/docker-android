# Space Corsair · Combat and fitting proposal

**Owner review required.** Start by showing the pilot what the current fit does. Test a single class rule next. Ship the resistance cap before any new equipment. Keep every new mechanic off until its test passes and the owner lifts the freeze.

[Owner decisions](OWNER-DECISIONS-2026-12-19.md) take precedence over the [earlier review](ASTRA-REVIEW.md). Scope follows [TASK-SPEC](TASK-SPEC.md) at `365899d`. Implementation references below point to [sc-mod-workspace at 551e375d](https://github.com/JosePriet/docker-android/tree/551e375df9c3a58b383cd26335fdef291a6d5570/src/java/fr/testudo/spacecorsair/mod). All tuning below is proposed unless marked existing. Examples are arithmetic, not playtest results. Level and economy changes belong to the separate simulation task.

## 1. What the public material supports

Only public descriptions, patch notes, guides and player observations inform this comparison. No client extraction, decoded records or private reference tables. The games changed over time. Each calculation below has a stated scope.

### Vega Conflict

- **What the pilot saw.** [Publisher notes on Steam](https://store.steampowered.com/news/posts/?appgroupname=VEGA+Conflict&appids=339600&enddate=1585174674&feed=steam_community_announcements) describe equipment and resistances on the ship upgrade screen and access to ship modifiers outside build/refit. [Archived balance notes](https://gameupdatenotifier.com/g/vega-conflict/v/vega-conflict-update-notes-1117) give an armour series with 3%, 6% and 10% energy resistance. The [Korean community ship guide, sections 3.3–3.4](https://dark.namu.moe/w/VEGA%20Conflict/%ED%95%A8%EC%84%A0) distinguishes the percentage on an item from the smaller fitted percentage. I could verify the screen and percentage behaviour, but couldn't establish a fixed position below the hull across versions. Use the owner's placement here.
- **Damage and resistance.** That guide estimates damage per projectile as `listed DPS × (charge + firing span + reload in seconds) / shots in cycle`. For one incoming type, let H be unresisted base hull and each plate contribute HP h and local resistance r. Effective HP from the armour mix is `E = H + Σ[h/(1−r)]`. The fitted armour reduction is `1 − (H + Σh)/E`. Multiply the remaining fraction by each intrinsic and resistor factor `(1−rᵢ)`. A hit reaching hull loses that combined percentage. For H = 9,075 and a 6,562 plate at 50%, the ship takes 15,637/22,199 ≈ 70.44% of that type. A further ship-wide 30% leaves 49.31%. This is a community hull model. Shield absorption, bypass and special attacks need separate rules.

### Battle Pirates

| Question | Public evidence and limits | Design consequence |
|---|---|---|
| What does a special buy? | [Equipment catalogue](https://w.atwiki.jp/battlepirates/pages/16.html) covers mobility, weapon targeting, reload, countermeasures and protection. One mobility grade gives +60% combat speed, −15% accuracy and +11% total weight. [KIXEYE on weight](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/241-why-is-my-hull-overweight-when-using-an-armor-special/) distinguishes weapon, ship and armour bases, including a 15%-of-armour cost. [Accuracy examples](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/211-how-do-accuracy-and-evade-interact-with-one-another/) include +40% typed accuracy and a separate 40% evade special. | Show the gain, cost and affected stat together. One occupied utility slot is already a cost. Skip tonnage. |
| Which shots can be stopped? | [Official missile guide](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/652-nocturne-strategy-guide/) lists both vulnerable and immune missiles. [Official support example](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/950-t15-garrison-strategy-guide/) has dedicated weapons screening mortars and UAVs. [Community mechanics](https://w.atwiki.jp/battlepirates/pages/41.html) report one attempt per missile or rocket, repeated attempts on other eligible projectiles if reload permits. [Volley comparison](https://bpprof.blogspot.com/2014/04/countermeasure-ships-to-be-or-not-to-be.html) separates interceptor capacity from accuracy and the special improving it. | Let a neutral special provide the whole function. A visible reload window lets volleys through. |
| What identifies a field or status? | [Siege guide](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/515-t14-siege-strategy-guide/) describes red, orange and yellow rings tracking weaker field states. [Assault guide](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/194-t12-5-assault-strategy-guide/?p=web) shows a ready ring after 3 s stopped. [Area hazards](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/1037-t15-dreadnaught-strategy-guide/) include a warning ring and lingering fire or clouds that slow and damage. [Support fields](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/438-t13-5-hierophant-strategy-guide/) stack outgoing damage penalties. The missile guide describes two overlapping armour debuffs. [Player report](https://bpprof.blogspot.com/2015/09/the-scourge-what-do-we-know.html) describes corrosive damage over time. | Field footprints and readiness rings have direct support. I found no reliable public mapping of each applied effect to a particular HUD icon, tick interval or fading animation. The icons in section 8 are original proposals. |

**Damage model by era.** Use the following as separate cases. No source establishes one current order for every weapon.

1. For aimed attacks, [KIXEYE's worked example](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/211-how-do-accuracy-and-evade-interact-with-one-another/) uses `accuracy = base × (1 + Σbonuses)` and `evade = 1 − Π(1−eᵢ)`. Final hit probability is `min(1, accuracy × (1−evade))`. Accuracy can exceed 100% before evade. At 80% against 64.3% evade, 28.56% hit. Splash coverage is a separate question.
2. The [historical glossary](https://w.atwiki.jp/battlepirates/pages/29.html) describes ballistic, penetrating, explosive, concussive, radioactive and corrosive damage. Penetrating denotes a damage family. It does not establish a universal penetration roll. Match defences per type. For its mixed defence and source-deflection example, approximate landed loss per projectile as `max(0, D × Π(1−defenceᵢ) − applicable flat deflection)` before any specific floor or bypass. Armour is the HP depleted. [Historical plate tests](https://bpprof.blogspot.com/2015/01/plate-armor-minimum-damage-and-half.html) warn about minimum damage and differing descriptions of order.
3. [2019 player analysis](https://forsakencove.blogspot.com/2019/04/battle-pirates-maybe.html) reports tier-dependent conversion of survival points, then addition of applicable survival percentages S. Effective armour is `HP × (1+S)`, equivalent to `D/(1+S)`. Thus +100% survival halves incoming damage. [KIXEYE's T12 PvP explanation](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/253-t12-pvp---hellmaw-has-defense-what-s-going-on/) describes deflection bypass and a return to percentage defence. Flat subtraction can wipe out rapid light shots. Use bounded percentages in Space Corsair.

## 2. Shared rules and the first screens

**Four independent values.** Class sets size. Tech I–III denotes regular variants, IV a flagship. Refit levels 0–10 still map to base and stages I–V. Pilot level controls access. Keep hull licences, one fitted gun family firing across active mounts and existing launcher, shield and booster. No conversion of current saves to new hulls. No mega modules, tactical modules, officers or cosmetics.

**B1 and B2.** In `ModFitting.fitDps` and `ModRefitScreen` add an optional target class, faction and ordinary/elite/boss/police selector. Default to same class, neutral. Under the hull, show current → candidate, then an expandable breakdown of fitted DPS, real reach, family strength, faction wheel, ordinary-only multiplier, penetration probability and expected landed hull damage. Preserve off-family penalties. Separate shield and exposed hull estimates. Include the next trigger and actual active mount count from `ModV35`, `ModV38`, `ModDrones` and `ModTeach` even if art is absent. Example for Mantis at refit 4, “Next · III · 2 drones” / “Siguiente · III · 2 drones”. Label the selector “Matchup” / “Enfrentamiento” and the two factors “Family” / “Familia” and “Faction” / “Facción”. Compare against the real unlock at 5.

**All steps.** Use `ModLang` and the existing EN/ES lookup path for every label, trigger, duration, failure and accessible description below. Use locale-aware numbers, signed percentage points for differences and identical placeholders. Check both languages at minimum supported HUD width. Keep previews local and side-effect free. No firing, RNG advancement, licence writes or inventory mutation on preview.

**Co-op contract.** `ModLan` host resolves hits, shared timers, combat ownership and zones. Preserve shared XP and each pilot's existing loot and wallet settlement. Validate guest fit IDs and pilot eligibility on entry and after a station change. Extend `ModLanCodec` and `ModLanSync` only when a step needs new state. Reject incompatible versions under the existing handshake. Send event ID, owner, target, launch or expiry tick and resulting state. Restore a current snapshot on reconnect. Ignore duplicate or expired events. Preserve the existing host draw stream for world sprites and local HUD rendering. Identify the guest proxy before generic drone checks. For damage to the guest, the host sends the pre-shield amount, family, class, salvo ID and penetration roll. The guest alone spends its shield and applies the hull remainder once, reporting actual loss for triggers. Never mitigate on both the proxy and the guest. Keep duel rules unchanged and disable new combat modifiers there pending separate balance review. Use simulation time throughout.

## 3. Class armour, penetration and plates · A / C1

### Defensive budget

Use explicit combat ranks. `ModShips.INDUSTRIAL` sorts separately and has enum value 7. Assign industrials destroyer rank for this trial, as for unclassified stock ships. Resolve named NPC bodies by actual class before any elite promotion. Drones attack at frigate rank, fixed signatures at parent rank. Flagship status adds no rank. Keep scripted boss phases, police/CCEF reductions, invulnerability, wall interception, environmental damage and percentage-based superweapons on their existing paths in the first trial.

| Class | Rank c | Hull budget | Shield budget | Intrinsic hull resistance |
|---|---:|---:|---:|---:|
| Frigate | 0 | 100% | 100% | 0% |
| Destroyer | 1 | 103% | 102% | 2% |
| Cruiser | 2 | 106% | 104% | 4% |
| Battlecruiser | 3 | 109% | 106% | 6% |
| Battleship | 4 | 112% | 108% | 8% |
| Capital | 5 | 115% | 110% | 10% |
| Titan | 6 | 118% | 112% | 12% |

Allocate +3% hull and +2% shield capacity per **class step** against an unscaled design reference, linear, once. No multiplication per tech, pilot level or refit. A zero shield remains zero. Existing `ModV34.classFactor` already runs 0.6–8 with a 35% shield split. Preserve existing capacities by deriving each legacy reference as current pre-refit capacity divided by its table factor. Use the factors directly when budgeting new hulls. Do not multiply the large NPC scale again. Keep earned `ModV35` picks and traits independent. Start the live comparison with resistance and penetration alone.

### One landed hit

1. Resolve hostility, physical collision and existing avoidance once. In `ModLive.hit` separate `ModV34.counter` into wheel and family factors. Keep pilot, fit, attacker bonuses, range and `ModV35.damage` once. Its extra ordinary-enemy factor still excludes elites, bosses, drones, capitals, titans and police. Police stay neutral on both axes. Keep the current family factor on shield-facing damage. Consume overshields and shields in current order. A fully absorbed hit never consumes a penetration result.
2. For exposed hull, take the spill fraction after shield consumption and apply it to the pre-family amount D. Example, a 100 hit with a 0.8 family factor against 40 shield spends 40 of 80 and passes 50 pre-family points to hull. Consume neither shield nor family reduction twice. Audit player shield application separately from `ModV34.shieldAbsorb` on enemies. Preserve `ModShield` reboot and `ModIronclad` breakable plate order, damage accounting and repair price.
3. Let `g = defender rank − attacker rank`. Armour `A = 0.02c + 0.04 max(g,0) + plate armour`. Here and below, clamp arguments are minimum, maximum, value. Penetration chance `P = clamp(0.06, 0.98, 0.90 − 0.14g − plate penalty + ammo bonus)`. Penalty and bonus are percentage points expressed as fractions. Start ammo bonus at zero for every family. A penetrating hit has factor 1, a glance 0.08. Use one host roll per projectile and target. Store the rolled value in the hit record so a retry cannot change the result. For eligible continuous beams and periodic damage use the mean `0.08 + 0.92P` once per damage amount, independent of frame rate. Never reroll inherited, already mitigated damage.
4. **Cap continuous hull resistance at 45% per family before plates ship.** Add contributions within A. Stack distinct reductions on the remainder, `R = min(0.45, 1 − (1−A) × (1−family resist) × Π(1−other reductions))`. Include persistent, special, field and temporary percentage reductions for eligible hull hits. Move those reductions out of earlier hooks for this calculation. Keep active absorption pools, the faction wheel and attacker penalties separate. Use `ModCounterData`'s 0.8 as 20% resistance or 1.2 as a separate weakness W. Otherwise W = 1. Apply W after the cap so the weak family still deals 20% more than a neutral one with identical protection. Untyped hits have zero family modifier.
5. Hull loss is `D × (1−R) × W × penetration factor`. Keep fractional loss through settlement, including rapid fire. Feed actual loss to drain and damage-taken triggers. Do not grant a penetration bonus on a kill, a secondary hit roll or a flat damage subtraction.

| 100 pre-family damage, no gear, neutral family | g | P | R | Mean hull loss |
|---|---:|---:|---:|---:|
| Cruiser → cruiser | 0 | 90% | 4% | 87.17 |
| Cruiser → battleship | +2 | 62% | 16% | 54.63 |
| Frigate → titan | +6 | 6% | 36% | 8.65 |
| Titan → frigate | −6 | 98% | 0% | 98.16 |

**One-hit guard trial.** Measure single projectile and full simultaneous battery separately. For ordinary enemies within ±5 pilot levels, trial a ceiling of 80% of maximum hull lost to one pilot's single main-gun firing event, including its linked mounts and immediate splash. Apply after mitigation, once per target and salvo ID. A wounded ship can still die. No invulnerability window. Compare against an uncapped run before enabling. Exclude scripted kills, independent drone volleys and supers. Track reverse-direction pilot deaths as well.

**Under-hull panel.** Show six labelled values in two rows of three, using `ModWeapons` family order. Include attacker class, weakness, uncapped sources on tap, cap marker and separate penetration chance. Example, equal-rank battleship with 20% innate family resistance gets `1−0.92×0.8 = 26.4%`. “Hull resistance” / “Resistencia del casco”, “Penetration” / “Penetración”, “Glance” / “Roce”, “Limit 45%” / “Límite 45%”. Show any excess that fitting would waste. Display raw defence and final damage taken separately.

**One optional plate per hull.** Add a plate detail to the hull tile, separate from Ironclad's breakable pool. Trial equal-cost choices against empty. Reinforced / Reforzada gives +4% base hull, +3 points A and −4 points P at −5% turn. Insulated / Aislada gives +2% base hull and 12% against one chosen family at −4% speed. No repair on swapping. Preserve the lesser of old absolute HP and new maximum. Fit at a station under the transaction rules in section 6.

**Checks.** Sweep all 49 rank pairs in both directions, six families plus untyped, empty and both plates, shield spill, four simultaneous reductions, weaker family at cap, stock fallback and every exception. Compare 10,000 seeded impacts per representative P to expectation within 2 percentage points. Verify preview against host, guest and measured loss. Check normal Spartan rail vs Reaver retains the existing 4.29× pre-armour example before the one-hit guard. Reject any extra defence pass or immunity from stacked gear.

## 4. Flagships and faction triggers · B2 / C3

**Tech III and IV.** Keep III the final regular hull. Nominate one existing III parent per eligible class, at most two lines per class across factions. Wait for a Tech III parent in classes without one. Pilot the SRS Resolute line first. A Tech IV alternate requires the parent's licence and its normal access gates. Share refit level with its parent, keep distinct fit records, permit free switch at station. Preserve existing secret unlocks, NPC command ships and DEV forms. No automatic conversion of named hulls. Extend the three-tier labels, sorting, bounds, unlock previews and art fallback in `ModShips`, `ModShipTree`, `ModV35` and `ModRefitScreen` before introducing an ID.

- **Signature.** III gets one fixed forward module, ±15°, real gun reach, normal firing input and a 6 s cycle. Start at 6% of the line's neutral sustained main battery DPS averaged over a cycle, before temporary bonuses. IV fires two pulses 0.25 s apart for 9% total sustained contribution. Same family, no extra fitted weapon, no recursive procs. Use `ModHornet` as a pattern for a fixed module. Count any existing built-in against this budget. Preserve existing stage gates and doomsday lockouts. No fourth-tier stat multiplier.
- **Own aura.** While the flagship lives and is deployed, +5% direct weapon damage to its guns and its own active drones once. In `ModDrones` and `ModAegisDrones` take unbuffed owner stats before inheritance. No chain to allies, drone children or rescue NPCs. For a later carrier trial, let a recalled wing retain up to 2 s of completed attack cooldown. Never bank more than one partial cycle or add another aura. Verify total IV sustained output stays within 15% of its matched III including signature and wings.
- **Partner pulse.** On first hostile engagement within 1,200 units, one living Tech IV grants the other pilot +4% reload rate for 6 s, 30 s cooldown per recipient. Require identical nonempty hull faction keys, same sector and co-op. Two Tech IV ships may each receive one pulse. No stacking, refresh, partner drone propagation or cooldown reset via reconnect. Cancel on separation, faction change, death or disconnect. “Flagship” / “Insignia”, “Own drones” / “Drones propios”, “Linked · 6 s” / “Enlace · 6 s”. Show passive and timed effects on different rows.
- **Test.** Compare III/IV equal refit and gear, no drones, a full wing, recall, respawn and lost ownership. Check two eligible leaders, two neutral hulls, mismatched factions, expiry at the boundary and reconnect. Confirm no duplicate signature on a legacy hull. Reserve trader recharge from C3 for a later, independent event test.

### One conditional ability per faction

Trial on one line per faction at stage III, without replacing its existing identity. One trigger per ship. Use `ModShips.factionKey` and `ModV35`, including `warden` for Frontier. Each row supplies the HUD text. Also localise the trigger, benefit, duration and cooldown in the refit preview. Show an arming arc, active seconds and a dim cooldown. All speeds refer to sustained fitted cruise, excluding boost.

| Faction · EN / ES | Trigger and reward | Integration and failure test |
|---|---|---|
| Spartan · Hold / Mantener | Below 10% speed for 2.5 s gives +8% shield recharge while stopped. End above 15%. | `ModAnchor`, `ModShield`. No second wall, no recharge during reboot. |
| Reaver · Pursuit / Persecución | Each credited hostile ship kill grants +3% thrust for 6 s, 3 independent stacks. Replace oldest at cap. | `ModChain`, `ModReaver`. No extra bounty links, summoned targets or drain recursion. |
| Kre’tari · Regrow / Regenerar | Lose 12% max hull to enemies in 3 s. Recover 0.5% max hull/s for 4 s, cooldown 24 s. | `ModDimension`, `ModKretari`. Block during phase immunity, never trigger from self-cost. Preserve boss scorch rules. |
| Helion · Drift / Deriva | Above 80% speed without firing for 2 s gives +10% turn for 3 s, cooldown 12 s. Firing ends it. | `ModHelion`. Test cloak break, silence and boost release. No added invisibility. |
| Ironclad · Brace / Resistir | Lose a breakable plate or 15% max hull in 3 s. Gain 8% hull reduction for 4 s, cooldown 20 s. | `ModIronclad`. Simultaneous triggers count once. Respect 45% and repair debt. |
| Warden · Patrol / Patrulla | Hold 40–75% speed for 3 s while tracking a hostile in real range. Gain +5% reload rate for 4 s, cooldown 15 s. | `ModWeapons`, `ModV34`. Test existing rail reload, lost hostility and crossing both thresholds. |
| Varn · Interdict / Interceptar | Land 4 direct hits on one hull in 3 s. Reduce that target's thrust by 8% for 3 s, cooldown 15 s. | `ModLive`, `ModWeapons`. No chain, DoT, friendly or boss triggers. Strongest slow wins. |

Host credits kills once, tracks movement and actual hostile damage, clears active state on death or swap and retains cooldowns through reconnect. No shared stacks. On both phones replay thresholds ±1 tick, test a long pause and simultaneous qualifying hits. Leave neutral ships, police and scripted enemies unchanged.

## 5. Aiming, reach and closing risk · B4 / B5 / C4

**Correction at launch.** On an intentional shot, consider visible hostile targets inside fitted range R, the legal firing arc and ±5° of manual aim. Prefer lowest angular error, then distance, then stable ID. Nudge the launch vector toward the target's current bearing by at most 1.5° before spread. Skip if the input already intersects the target silhouette or leads across its direction of travel. Never move the turret, reticle or ship, predict an intercept, fire automatically or steer a fired slug. Offer Off / Small, “Desactivada” / “Leve”, default Small. Rails have 100% directional precision on the manual line, no jitter, speed penalty, correction or random evasion for an otherwise valid rail collision. They still require manual lead, collide normally and can glance.

**B4 trial.** Start on one non-rail gunship. Above 70% cruise, linearly add up to ±1.5° uniform spread at 100%, clamped during boost. No change to beams, chains, launchers or signatures. Missiles retain `ModMissile` hostile lock, turn limits and midflight search. Check for a valid target every 0.2 s when orphaned. Preserve remaining life, exclude friendlies and lost hostility, and never bend a missile instantly. Do not apply gun spread to guidance.

**Range.** Derive R from actual fitted speed × lifetime in consistent simulation units, including off-family speed loss, or the beam's true cutoff. For NPCs use the actual weapon at launch. Measure projectile travel from its muzzle. Preview the selected enemy's longest conventional reach, including guns on cooldown while idle, with a 25% opacity ring or minimap arc. In combat draw at most two nearest threat edges at 10% opacity, no fill, behind ships. Keep boss telegraphs dominant. Display “Reach” / “Alcance” beside fitted DPS. Do not change input, aggro, spawn distance or AI hold range.

- **Short range premium.** Ordinary NPC guns only. Compare stock gun reach to the same-class, same-level standard gun reference fixed before gear. Add `min(20%, max(0, 0.4 × (1−Rstock/Rref)))` to base damage. Half reach earns +20%, three-quarter reach +10%. Set Rref to the median of that baseline group. Apply no premium if the sample is empty. No extra reward for temporary debuffs or moving closer. Exclude already compensated weapons until tested.
- **Hidden extension.** Trial player and ordinary NPC unguided direct projectiles only. Full damage through R. Beyond R through 1.10R deal 40%, then expire. Example R = 1,000 gives full at 1,000, reduced at 1,001–1,100. Only previously sighted, still visible hostiles qualify in the extension. No new lock, assist, AI opening fire, chain or splash beyond R. No second range ring. Explain “Reduced damage beyond reach” / “Daño reducido fuera de alcance” in fitting help. Restore old expiry if disabled.

**Hooks and tests.** `ModWeapons`, `ModV34`, `ModEnemyGuns`, `ModMissile`, `ModLive`, `ModShots`, `ModView`, `ModBal.holdRange` and `ModFitting`. Guest sends launch input and shot ID. Host validates arc, corrects once and owns spread, path and hit. Never reapply correction to an already corrected vector. Fire 1,000 shots per case at stopped, crossing and boosting targets, identical range and fit, with correction and speed spread independently toggled. Test 4.9°/5.1°, R±1 and 1.10R±1, occlusion, rail grouping, missile retarget, same-frame hostility loss and a deliberately led miss. Require no hits beyond the cutoff and a clear advantage for manual leading against fast movers.

## 6. Warp and special slot · C2 / C5

**Trial gate at pilot L12** subject to the separate pacing review. Before the gate preserve all drive rules. At the gate the onboard AI can perform basic warp with the entry drive's travel cost, range and cooldown. Apply the same check to route preview, warp initiation, arrival, return travel and save recovery. Keep all existing destination locks, energy requirements and combat restrictions. Show “AI warp online” / “Salto por IA activo” once. Gate by earned pilot level, independent of hull.

**After the gate** the existing HYPER tile accepts exactly one drive or special. Empty means basic warp. A retained standard drive keeps its travel benefits and adds +15% cruise and +20% boosted top speed. The alien-credit drive gives +20% and +25% respectively. Each multiplies its corresponding original speed once. Never multiply the boost by both bonuses. Preview the actual speed and cells per unit lost before confirming. “Drive or special” / “Motor o especial”.

| Special · EN / ES | Initial effect | Cost or limit |
|---|---|---|
| Gun power / Potencia | +8% main gun damage | −5% shield capacity |
| Fast cycle / Ciclo rápido | +10% reload rate, interval divided by 1.10 | −4% per shot |
| Shield reserve / Reserva | +10% shield capacity | −6% recharge rate, no reboot change |
| Filter / Filtro | 15% hull resistance to one chosen family | Subject to 45% cap |
| Piercing load / Perforante | +6 points to P for main gun | −5% real range, no extension bonus |
| Stabiliser / Estabilizador | Halve motion spread | −5% turn, hide if inapplicable |
| Point defence / Defensa puntual | Intercepts one eligible incoming missile | 2.5 s cooldown, neutral to faction |

**CIWS.** Scan a 360° radius of 450 world units measured from the hull edge every 0.1 s, with swept crossing detection for fast missiles. Among hostile interceptable missiles on course for the carrier or an ally, take earliest predicted impact, then stable projectile ID. Reject receding, friendly, neutral, already removed and scripted boss shots. Exclude beams, rails, shells, mines, drones and area casts. The first ready unit claims and removes one missile with certainty before collision. Resolve equal-time ties by ship ID. Other units keep their cooldown. No payload, blast, loot, hit trigger or chain. Show a short tracer and a cooling segment. A second simultaneous missile gets through a lone unit.

**Storage and co-op.** `ModFitting` currently has six tiles and a typed hyperdrive item. Keep the original gear field valid with `nopHyperdriveEngine` for no physical drive. Store special and plate IDs separately per licensed hull. Extend `ModShips`, `ModV35`, `ModSave`, `ModJournal` and `ModGameQueue`. Audit stock travel checks that read the drive's enabled flag. Return removed gear intact to inventory. Block the whole swap if storage is full. Confirm and reverse free at stations with one journalled change covering ownership, gear and HP. Unknown IDs deactivate safely with ownership preserved. No automatic sale or premium conversion. Host validates active slot and resolves CIWS via `ModMissile`, `ModEnemyGuns` and `ModSkill`. Guest keeps its inventory locally.

**Tests.** L11/12, no drive, standard and premium, zero cells, isolated sector, forced mission return, hull swap, full hold, old save, restart at each journal boundary, guest reconnect and rollback. Compare one, two and ten missiles with one and two defenders. Check a shot crossing the entire radius in a tick and a simultaneous shield clear. Require one consumption per interception and no duplicated or stranded item.

## 7. Mission sites and boss arenas

Use `ModFaction` mission centre, `ModCalm` phase checks, `ModPlace`, `ModBoss`, `ModSector`, `ModView`, `Mod.zoomBonus`, `ModLive` and `ModLan`. Bind a zone to sector, objective ID and attempt. Keep it centred on the site. Fit inside navigable bounds before spawning. Exclude free flight, transit, prologue, ordinary roaming targets and duels. Allow only one active zone per attempt.

| Rule | Timed site | Boss encounter |
|---|---|---|
| Arm | On arrival and start of timed objective | On committed combat with real boss, after entry |
| Initial bounds | 4,800 × 4,800 world units | 7,200 × 7,200, fit boss movement and spawn paths |
| View | 1.25× normal visible span | 1.40× normal visible span |
| Crossing | Outside continuously for 10,000 ms fails the mission once | Immediately warp to nearest safe interior point at least 400 units inside |
| Clear | Success, failure, death or permitted abort | Boss or player death, including simultaneous death |

Draw a thin red rectangular boundary with corner brackets and an inward arrow. Blend zoom over 0.4 s and restore the exact prior view on exit. Position tests use the ship centre, edge included. Preserve the existing 1,800-unit circular hold requirement separately. Inside the box but outside that circle earns no hold time. Outside the box pause hold progress, keep the mission clock running, show “Return · %s s” / “Regresa · %s s” with ceiling seconds, reset immediately on re-entry. At 10 s resolve failure before same-tick completion. “Zone abandoned” / “Zona abandonada”.

Boss return removes outward velocity, avoids mines and overlapping hulls, costs no cells and grants no healing, cooldown reset or invulnerability. Block voluntary jump and docking while locked. Restore the encounter before movement after reload. If the boss object is lost without a kill, restore it or abort safely with no victory payout. “Arena locked” / “Arena cerrada”.

**Co-op and tests.** Host runs one continuous timer per participating pilot. Either timeout fails a shared mission once. A solo contract cannot fail a partner's unrelated mission. Warp each boss participant back independently, ending that pilot's lock on death. Preserve the surviving pilot's lock until boss or own death. Persist armed state and remaining time across suspend, reconnect and attempted sector escape. Test 9,999 vs 10,000 ms, corners, approach from another sector, tiny maps, both zoom settings, edge oscillation, boss death during warp and disconnect. Verify zoom does not alter AI engagement, mission traffic suppression, reward count or guest visibility outside the host's camera.

## 8. Destruction and applied effects · B3 / C6

**Destruction.** Extend `ModVfx.death` and `ModFx` through `ModLive`, `ModFactionFx`, `ModWreck` and the player death callback, checking `ModQol.deathFee` for settlement regressions. The game already budgets three death effects per frame. Give the local player's true death priority. Snapshot position, velocity, size, facing and event ID before removal. Resolve gameplay death and wreck creation once at time zero. Render from that snapshot without delaying respawn, saving, loot or fees.

- Enemy and player share a 0–80 ms rupture flash, 80–300 ms expanding breach and fading silhouette, then fragments coasting to 650 ms. Player camera stays readable with a short local cue. “Ship lost” / “Nave destruida”. Enemy kills need no extra text.
- Keep Low to one flash and existing wreck. Medium adds the short ring. High uses two delayed internal bursts at 160 and 320 ms on eligible large hulls only, ending by 900 ms. Respect existing `ModVfx.fancy`, keep IV fainter than V, never obscure a warning, and stay inside the 360-particle pool. No gameplay blast, hit-stop or co-op camera shake. A warp-out, despawn, illusion cleanup or form change never triggers death.
- **C6 deferred.** A volatile fragment would need a separate approval and salvage test. No blast damage, chain kills or extra drop in this proposal.

**Readable states.** Draw the field on the world and the consequence beside the affected health bar. Player row above controls, selected target under its plate, up to four glyphs per row plus an overflow count. Prioritise lethal DoT, control loss, suppression and then buffs. Use shape and text as well as colour. Use 24 dp on the local HUD, a solid active rim and a clockwise draining arc. During the last 0.75 s fade the fill to 35% while the rim stays readable. Remove at expiry. A cleansed effect clears instantly. Localise names and “%s stacks” / “Acumulaciones · %s”.

| EN / ES | Cue and initial rule |
|---|---|
| Burn / Quemadura | Flame and next-tick notch. Read actual remaining ticks from the damage source. Never derive damage from animation. |
| Regen blocked / Regeneración bloqueada | Split cross and 4 independent pips for `ModKretari`. Existing default is 3 s each, −25% regeneration per stack. A fifth renews the oldest. Show partial reduction until four. |
| Slow / Lentitud | Down chevron, numeric percentage and broken boundary. Leaving a continuous field clears slow on the next simulation tick. |
| Field / Campo | Dashed footprint during 0.8 s warning, solid edge while harmful, contracting marks for final 0.75 s. Friendly protection uses paired outward brackets. |

**Small field trial after indicators.** Give one ordinary enemy specialist per wave a 350-unit hazard for 4 s, cooldown 18 s, with −10% thrust inside. Each full second inside applies one burn lasting 2 s at 1% of unmodified reference hull per second, maximum two independent stacks, no criticals, one tick per second after application. Use target pre-plate max hull as reference and normal shield routing. The field burn is untyped and cannot apply scorch. A player trial on one artillery line leaves a 250-unit, 2 s slow field of 6% every 20 s on direct hit. No friendly damage. Only the strongest slow applies. Repeated fields share a per-target burn cap. Exclude bosses from new control. Keep existing burns and scorch eligibility unchanged.

**Checks.** Host owns stack IDs, source and expiry. Send a single event or use the existing host draw stream for a world effect, never both. Rebuild guest HUD from remaining duration. Verify refresh order, shield-only hits, leaving a field with burn still ticking, pause, cleanse, disconnect, missing art and low quality. Kill ten ships and the pilot in one frame. Confirm exactly one player death cue, valid fee, no duplicate wreck, no pool overrun and no gameplay difference with effects disabled.

## 9. Future hull standard · B6

Apply to new designs only. Each cell gives **active turret mounts through stage III / at IV / at V**. Allocate one plate and one shared drive-or-special position for every cell. Retain one launcher, shield and booster each. Fixed signature count is 0 / 0 / 1 / 1 across tech columns. A Tech IV expands its parent's signature without adding another mount. This is a layout budget, not a commitment to fill every cell.

| Class | Tech I | Tech II | Tech III | Tech IV |
|---|---|---|---|---|
| Frigate | 1/1/1 | 1/1/1 | 1/1/1 | 1/1/1 |
| Destroyer | 1/2/2 | 1/2/2 | 1/2/2 | 1/2/2 |
| Cruiser | 2/3/3 | 2/3/3 | 2/3/3 | 2/3/3 |
| Battlecruiser | 2/3/3 | 2/3/3 | 2/3/3 | 2/3/3 |
| Battleship | 2/3/3 | 2/3/3 | 2/3/3 | 2/3/3 |
| Capital | 3/4/4 | 3/4/4 | 3/4/4 | 3/4/4 |
| Titan | 4/5/6 | 4/5/6 | 4/5/6 | 4/5/6 |
| Industrial | 1/1/1 | 1/1/1 | 1/1/1 | 1/1/1 |

Use `ModShips`, `ModHardpoints`, `ModV38`, `ModFitting` and `ModRefitScreen`. Show “Turrets · %s” / “Torretas · %s” and “Fixed” / “Fija” separately. Existing stage layouts win on existing hull IDs. Validate counts against coordinates and actual simultaneous shots on host and guest at all six stages, including equip, load, transfer and missing stage art. Reject extra damage from decorative pads.

**Art acceptance.** One nose-up symmetric hull, mirrored pairs about a clear spine, machinery aft, empty dark round pads at approved coordinates. Preserve footprint, upper-left light, real alpha and prior additions. Keep flat recessed Spartan vents. No painted guns, labels, glow, trails or rocket nozzles. Require a role silhouette and one command-only structural change on Tech IV. At 64 and 96 px without colour, weapons or effects, ask three reviewers to identify family, role and flagship. Require at least two correct for each before detailing.

## 10. Build order and stop conditions

Each row is a separate reversible change. Run the named section's checks at each step. Review results before enabling the next dependency. Roll back with flags and preserve ownership. No save migration in the preview steps.

| Order | Smallest change | Gate to continue |
|---:|---|---|
| 1 | Baseline telemetry and fixtures only | Reproduce current combat, slots, rewards and saves with flags off. |
| 2 | B1 matchup and B5 reach readouts | Preview equals existing landed-hit arithmetic on normal and exempt targets. |
| 3 | B2 milestone preview and B6 future layout validator | No art dependency, no legacy pad changes. |
| 4 | B3 existing scorch pips and field timing | Both languages readable. No new damage. |
| 5 | Idle range and combat edges | No aim, targeting or movement change. |
| 6 | Penetration and resistance in preview and shadow calculations | Reproduce section 3, prove the cap and check both shield paths. |
| 7 | Cap and class rule, first against ordinary NPCs, then reciprocal pilot damage | Test each direction separately. Retain the class gap without equal-class damage collapse. |
| 8 | One-hit guard separately | Keep only if ordinary one-hit frequency drops without widespread drawn-out fights. |
| 9 | Launch correction and rail precision, then missile regression checks | No steering or free lead. |
| 10 | Independent trials for B4, short-range premium and C4, one per build | Check misses, survival and cutoff for each before combining. |
| 11 | Player and enemy death sequence | No extra settlement, preserved frame budget. |
| 12 | Timed zone, then boss return in a separate build | No escape exploit, soft lock or stranded guest. |
| 13 | Reversible gear storage with empty slot, then one plate | Old saves load and interrupted swaps recover. Cap already active. |
| 14 | AI warp and retained drive speeds, then one passive special at a time | No loss of travel access, premium item or cargo. |
| 15 | Neutral CIWS | Saturation, immunity and duplicate claims pass. |
| 16 | One faction trigger per build, then hostile and player field trials separately | No runaway stacking, no unmarked tick. |
| 17 | One III signature, then one IV alternate and its own aura | Respect DPS budget, licences and art test. |
| 18 | Same-faction co-op pulse last | Snapshot, reconnect, mismatches, death and two leaders pass on both phones. |

**Comparison protocol.** Use the separate simulation report as the baseline when available, recording its exact revision. For each affected matchup run 100 paired seeds per level gap −5 through +5, stationary and moving, identical initial distance, fit, stages and controls. Stratify ordinary, elite, boss and police. Record first-shot and first-volley kills, deaths, hit fraction, time in range, median and 90th percentile kill and survival times, plus timeouts. Report both directions and break out extreme class gaps. Treat kill times as evidence. Investigate a greater than 20% equal-class median shift, increased pilot one-shots or a universally preferred plate before promotion. Repeat representative cases on two phones with lag and reconnect. Run existing combat, mission, persistence and LAN checks plus the normal repository check on every future implementation build. This document changes no executable behaviour.
