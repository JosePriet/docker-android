# Space Corsair · Combat and fitting proposal

**Owner review required.** Start by showing the pilot what the current fit does. Test a single class rule next. Validate the rating model before any new equipment. Keep every new mechanic off until its test passes and the owner lifts the freeze.

[Owner decisions](OWNER-DECISIONS-2026-12-19.md) take precedence over the [earlier review](ASTRA-REVIEW.md). Scope follows [TASK-SPEC](TASK-SPEC.md) at `365899d` and the follow-up [combat decisions](OWNER-DECISIONS-2026-12-19.md) through `1607976`. Implementation references below point to [sc-mod-workspace at 551e375d](https://github.com/JosePriet/docker-android/tree/551e375df9c3a58b383cd26335fdef291a6d5570/src/java/fr/testudo/spacecorsair/mod). All tuning below is proposed unless marked existing. Examples are arithmetic, not playtest results. Level and economy changes belong to the separate simulation task.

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
3. [2019 player analysis](https://forsakencove.blogspot.com/2019/04/battle-pirates-maybe.html) reports tier-dependent conversion of survival points, then addition of applicable survival percentages S. Effective armour is `HP × (1+S)`, equivalent to `D/(1+S)`. Thus +100% survival halves incoming damage. [KIXEYE's T12 PvP explanation](https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/253-t12-pvp---hellmaw-has-defense-what-s-going-on/) describes deflection bypass and a return to percentage defence. Flat subtraction can wipe out rapid light shots. See [the detailed mechanics report](BP-MECHANICS.md) for worked cases and evidence limits. Space Corsair uses the rating model in section 3.

## 2. Shared rules and the first screens

**Four independent values.** Class sets size. Tech I–III denotes regular variants, IV a flagship. Refit levels 0–10 still map to base and stages I–V. Pilot level controls access. Keep hull licences, one fitted gun family firing across active mounts and existing launcher, shield and booster. No conversion of current saves to new hulls. No mega modules, tactical modules, officers or cosmetics.

**B1 and B2.** In `ModFitting.fitDps` and `ModRefitScreen` add an optional target level, class, faction and ordinary/elite/boss/police selector. Default to same class, neutral. Under the hull, show current → candidate, then an expandable breakdown of fitted DPS, real reach, family strength, faction wheel, ordinary-only multiplier, rating before and after penetration, and actual damage per landed hit. Preserve off-family penalties. Separate shield and exposed hull estimates. Include the next trigger and actual active mount count from `ModV35`, `ModV38`, `ModDrones` and `ModTeach` even if art is absent. Example for Mantis at refit 4, “Next · III · 2 drones” / “Siguiente · III · 2 drones”. Label the selector “Matchup” / “Enfrentamiento” and the two factors “Family” / “Familia” and “Faction” / “Facción”. Compare against the real unlock at 5.

**All steps.** Use `ModLang` and the existing EN/ES lookup path for every label, trigger, duration, failure and accessible description below. Use locale-aware numbers, signed percentage points for differences and identical placeholders. Check both languages at minimum supported HUD width. Keep previews local and side-effect free. No firing, RNG advancement, licence writes or inventory mutation on preview.

**Co-op contract.** `ModLan` host resolves hits, shared timers, combat ownership and zones. Preserve shared XP and each pilot's existing loot and wallet settlement. Validate guest fit IDs and pilot eligibility on entry and after a station change. Extend `ModLanCodec` and `ModLanSync` only when a step needs new state. Reject incompatible versions under the existing handshake. Send event ID, owner, target, launch or expiry tick and resulting state. Restore a current snapshot on reconnect. Ignore duplicate or expired events. Preserve the existing host draw stream for world sprites and local HUD rendering. Identify the guest proxy before generic drone checks. For damage to the guest, the host sends the pre-shield amount, family, attacker level and rank, penetration fraction, hit and salvo IDs, source kind and impact position. The guest alone spends its shield and applies the hull remainder once, reporting actual loss for triggers. Never mitigate on both the proxy and the guest. Keep duel rules unchanged and disable new combat modifiers there pending separate balance review. Use simulation time throughout.

## 3. Class armour, penetration and plates · A / C1

**Owner decision, 02:06 UTC.** [Latest armour rules](OWNER-DECISIONS-2026-12-19.md) replace the earlier chance-based proposal. Every eligible hit uses one deterministic rating calculation. Rating has no hard ceiling. Other reductions multiply the damage remaining. The [mechanics comparison](BP-MECHANICS.md) explains the rapid-fire problem with flat subtraction. The constants below are trial values.

### 3.1 Derive K and the class targets

Apply the [four-step tuning recipe](armor-formula-part2-candlesan.md). Let Ld be the defender's level and La the **attacker's** level. Use actual combat levels, minimum 1. For player hulls use the pilot, for NPCs their spawn level, and for a drone or lingering effect the originator's level at creation. Freeze source level, class, type and penetration on launch or application, even if the owner later dies. Never substitute the victim's level for a missing attacker. Keep unsourced hazards on their existing path until assigned a source.

1. Set a fully fitted cruiser against an equal-class, equal-level attacker to **20% armour reduction** before faction, fields or penetration.
2. Choose a readable reference fit. At L20 give the cruiser 48 hull rating, 6 from all five refit stages combined and 6 from a general plate. At L40 use 72 + 9 + 9. No utility special is required.
3. This gives 60 at L20 and 90 at L40, hence `Bcruiser(Ld) = 30 + 1.5 × Ld`. Keep fractions internally. A level adds 1.5 rating in this reference fit.
4. Solve `t = B/(B+K)` at matched levels. For t = 0.20, `K = B × (1−t)/t = 4B`. In combat evaluate **`K(La) = 120 + 6 × La`**. K is 126, 180, 240 and 360 against L1, L10, L20 and L40 attackers. A defender levelling up cannot raise the attacker's K.

**Per-class budget.** For target t use `B(c,Ld) = (120 + 6 × Ld) × t/(1−t)`. This expression budgets the defender's gear. Only La enters combat K. Figures are fully fitted reference ratings for each neutral damage type, rounded here to two decimals. The two capacity columns apply only when designing a new hull line.

| Class | Rank c | Target at parity | B at L10 | B at L20 | B at L40 | Hull budget | Shield budget |
|---|---:|---:|---:|---:|---:|---:|---:|
| Frigate | 0 | 10% | 20.00 | 26.67 | 40.00 | 100% | 100% |
| Destroyer | 1 | 15% | 31.76 | 42.35 | 63.53 | 103% | 102% |
| Cruiser | 2 | 20% | 45.00 | 60.00 | 90.00 | 106% | 104% |
| Battlecruiser | 3 | 25% | 60.00 | 80.00 | 120.00 | 109% | 106% |
| Battleship | 4 | 30% | 77.14 | 102.86 | 154.29 | 112% | 108% |
| Capital | 5 | 35% | 96.92 | 129.23 | 193.85 | 115% | 110% |
| Titan | 6 | 40% | 120.00 | 160.00 | 240.00 | 118% | 112% |

Use explicit ranks from `ModShips`. Map industrials and unknown stock bodies to destroyer rank for the trial. Resolve named NPCs before elite promotion. Drones attack as frigates, fixed signatures as their parent. Tech, flagship status and rarity add zero class steps. The existing `ModV34.classFactor` already spans 0.6–8 with a 35% shield split. Preserve legacy pools, `ModV35` earned picks and traits. Budget new designs at +3% hull and +2% shield per class step once against an unscaled line reference. Zero shields stay zero.

### 3.2 One rating per damage type

Create a rating entry for each of `ModWeapons`' six families and a neutral fallback. Use the actual attack family from the damage event. A launcher, beam, drone, field or explosion with no explicit family uses the fallback. Do not infer type from art. Multi-type hits carry disjoint amounts summing to the original. Evaluate them separately, spend each shield point only once and settle one hit. Use proportional shield shares for simultaneous components.

- **Player budget.** Hull supplies 0.80B for each type. Add 0.02B for each attained stage I–V, no double credit for its two refit levels. Empty at V gives 0.90B. The general plate completes the reference. Ordinary NPCs start at 0.90B with no implied gear. Use 1.00B for matched reference fixtures. Test elites and bosses separately before enabling. Preserve police/CCEF special reductions, boss phase immunity, wall interception, environmental loss, self-costs and scripted percentage superweapons on existing paths in the first trial.
- **Single plate.** A station-only detail on the hull tile, independent of Ironclad's breakable pool. Compare empty with two equal-cost choices. Reinforced / Reforzada adds 0.10B to every rating, +4% pre-plate hull and −5% turn. Insulated / Aislada adds 0.25B only to one selected family, +2% pre-plate hull and −4% speed. At L20, a stage V cruiser choosing insulation has 69 rating against the selected family and 54 otherwise, giving 22.33% and 18.37% at parity. Preserve the lesser of old HP and new maximum. No healing on swap. Apply section 6 storage rules.
- **Gap and penetration.** For damage type f sum that type's rating contributions into `r_f`. Set `g = defender rank − attacker rank`. Use `rEff_f = max(0,r_f) × 1.50^g × (1−p_f)`, with penetration fraction p default 0, piercing load 0.15. Validate in [0,1]. Apply the gap only here. Positive g protects the larger defender. Penetration reduces rating, never the probability of a hit. Compare 1.35 and 1.50 before locking the slope. Choose 1.50 for the first test because the six-rank upward shot then deals about 12% of its incoming damage.
- **Damage and display.** `armour reduction = rEff_f/(rEff_f+K)`. Multiply exposed damage by `K/(K+rEff_f)`. For fixed opponents the [effective HP multiplier](armor-formula-candlesan.md) is `1+rEff_f/K`. Each additional K of effective rating buys one original HP pool. No flat loss per hit, stochastic armour check or armour ceiling.
- **Independent percentages.** For applicable percentage reductions use `Rother = 1−Π(1−rᵢ)` per layer. Group duplicate effects by the source's stated refresh rules. At 20% family resistance and 15% filter, 68% remains. Multiply by 0.92 during Ironclad Brace, leaving 62.56%. Keep the ×1.20 family weakness separate. As a safety net only, reject invalid data and limit the combined non-immunity percentage reduction to 95% on that layer, logging any activation. This guard never clips the rating result. Invulnerability stays explicit. Apply shield leak reductions to their own remaining fraction, never a second time to hull.

### 3.3 Settle one hit

1. Check hostility, collision, interception and applicable avoidance once. In `ModLive.hit` separate `ModV34.counter`'s faction wheel from `ModCounterData`'s family response. Preserve pilot, fit, wheel, range, attack bonuses and the ordinary-only `ModV35.damage` adjustment once. Preserve its exemptions and police neutrality. Record input D before the family response.
2. Apply the current family factor when determining shield demand. Keep overshield and shield consumption order, `ModShield` reboot and `ModIronclad` breakage. For a shield-eligible component with positive demand, pass `D × unabsorbed demand / total demand` to the hull calculation. A shield-bypassing portion goes directly there once. If the entire hit is absorbed, hull loss is zero. Audit player and `ModV34.shieldAbsorb` enemy paths separately.
3. On that pre-family spill, apply `loss = spill × W × (1−Rother) × K/(K+rEff_f)`. W is 1.20 for weakness or 1 otherwise. Include the family reduction once in Rother where appropriate. Remove any duplicated earlier hull reduction. Example, D = 100, 20% family resistance and 40 shield. Demand is 80, so half spills. Against the matched reference cruiser, `50 × 0.8 × 0.8 = 32` hull loss. With no shield, that family resistance and the filter, loss is `100 × 0.68 × 0.8 = 54.4`.
4. Carry fractional loss across rapid shots and ticks, rounding only for display. Use this same rule for ordinary beams, DoT, fields, drone hits and damaging explosions. Never mitigate an already settled amount again. Apply any enabled survival safeguard after mitigation. Feed actual shield and HP lost to combat text, drain, triggers and death settlement. No feedback from cosmetic explosions or displayed numbers.

| L20 attacker and reference defender, D = 100, neutral, exposed | g | Penetration | Effective rating | Armour reduction | Hull loss |
|---|---:|---:|---:|---:|---:|
| Cruiser → cruiser | 0 | 0% | 60.00 | 20.00% | 80.00 |
| Cruiser → cruiser, piercing | 0 | 15% | 51.00 | 17.53% | 82.47 |
| Cruiser → battleship | +2 | 0% | 231.43 | 49.09% | 50.91 |
| Frigate → titan | +6 | 0% | 1,822.50 | 88.36% | 11.64 |
| Titan → frigate | −6 | 0% | 2.34 | 0.97% | 99.03 |

**Under-hull panel.** Show six family percentages in two rows of three. Default to the pilot's current level and class as the simulated attacker, no penetration. Label that assumption and allow a fixed opponent for before/after comparisons. Use the same formula in `ModFitting` and `ModRefitScreen`. On tap show the rating, attacker level/class, penetration, conditional sources, total reduction and damage per 100. Show vulnerability separately. “Armour rating” / “Valor de blindaje”, “Resistance” / “Resistencia”, “Attacker level” / “Nivel del atacante”, “Penetration” / “Penetración”, “Damage taken” / “Daño recibido”. At fixed L20 defender rating 60, a same-class L15/20/25 attacker sees 22.22/20.00/18.18%.

**One-hit guard trial.** Measure projectile and whole-battery lethality with rating alone. Only if ordinary enemies within ±5 pilot levels still die too often in one volley, test an independent ceiling of 80% maximum hull lost per pilot main-gun firing event per target, including linked mounts and immediate splash. Wounded ships can still die. Exclude scripted kills, independent drones and supers. No invulnerability window. This enemy experiment is separate from the pilot save in section 8.

**Checks.** Sweep 49 ordered rank pairs, level gaps −5 through +5, all families and untyped, every plate and stage, legacy exceptions and both shield paths. Check zero rating, full bypass, very high rating, 100 vs ten 10s vs 100 one-point ticks on an unchanged exposed target with safeguards off. Verify monotonicity, faction weakness, no double mitigation, no ordinary safety-limit hits, no benefit from splitting salvos, host/guest parity and preview rounding within 0.01 percentage point. Preserve 4.29× pre-armour for the existing normal Spartan rail vs Reaver example.

**Arithmetic check for this draft.** Across all 20,090 ordered combinations of combat ranks and level pairs within ±5 at levels 1–40, the proposed reference formula preserved positive damage, monotonic response to level and penetration, matched targets and equal damage from 100 × 1 versus 1 × 100 before rounding. This checks the equations only. Game balance, timing and co-op tests remain pending.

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
| Ironclad · Brace / Resistir | Lose a breakable plate or 15% max hull in 3 s. Gain 8% hull reduction for 4 s, cooldown 20 s. | `ModIronclad`. Simultaneous triggers count once. Multiply remaining damage by 0.92 once. Preserve repair debt. |
| Warden · Patrol / Patrulla | Hold 40–75% speed for 3 s while tracking a hostile in real range. Gain +5% reload rate for 4 s, cooldown 15 s. | `ModWeapons`, `ModV34`. Test existing rail reload, lost hostility and crossing both thresholds. |
| Varn · Interdict / Interceptar | Land 4 direct hits on one hull in 3 s. Reduce that target's thrust by 8% for 3 s, cooldown 15 s. | `ModLive`, `ModWeapons`. No chain, DoT, friendly or boss triggers. Strongest slow wins. |

Host credits kills once, tracks movement and actual hostile damage, clears active state on death or swap and retains cooldowns through reconnect. No shared stacks. On both phones replay thresholds ±1 tick, test a long pause and simultaneous qualifying hits. Leave neutral ships, police and scripted enemies unchanged.

## 5. Aiming, reach and closing risk · B4 / B5 / C4

**Correction at launch.** On an intentional shot, consider visible hostile targets inside fitted range R, the legal firing arc and ±5° of manual aim. Prefer lowest angular error, then distance, then stable ID. Nudge the launch vector toward the target's current bearing by at most 1.5° before spread. Skip if the input already intersects the target silhouette or leads across its direction of travel. Never move the turret, reticle or ship, predict an intercept, fire automatically or steer a fired slug. Offer Off / Small, “Desactivada” / “Leve”, default Small. Rails have 100% directional precision on the manual line, no jitter, speed penalty, correction or random evasion for an otherwise valid rail collision. They still require manual lead, collide normally and use the same deterministic armour rule.

**B4 trial.** Start on one non-rail gunship. Above 70% cruise, linearly add up to ±1.5° uniform spread at 100%, clamped during boost. No change to beams, chains, launchers or signatures. Missiles retain `ModMissile` hostile lock, turn limits and midflight search. Check for a valid target every 0.2 s when orphaned. Preserve remaining life, exclude friendlies and lost hostility, and never bend a missile instantly. Do not apply gun spread to guidance.

**Range.** Derive R from actual fitted speed × lifetime in consistent simulation units, including off-family speed loss, or the beam's true cutoff. For NPCs use the actual weapon at launch. Measure projectile travel from its muzzle. Preview the selected enemy's longest conventional reach, including guns on cooldown, while the enemy is idle, with a 25% opacity ring or minimap arc. In combat draw at most two nearest threat edges at 10% opacity, no fill, behind ships. Keep boss telegraphs dominant. Display “Reach” / “Alcance” beside fitted DPS. Do not change input, aggro, spawn distance or AI hold range.

- **Short range premium.** Ordinary NPC guns only. Compare stock gun reach to the same-class, same-level standard gun reference fixed before gear. Add `min(20%, max(0, 0.4 × (1−Rstock/Rref)))` to base damage. Half reach earns +20%, three-quarter reach +10%. Set Rref to the median of that baseline group. Apply no premium if the sample is empty. No extra reward for temporary debuffs or moving closer. Exclude already compensated weapons until tested.
- **Hidden extension.** Trial player and ordinary NPC unguided direct projectiles only. Full damage through R. Beyond R through 1.10R deal 40%, then expire. Example R = 1,000 gives full at 1,000, reduced at 1,001–1,100. Only previously sighted, still visible hostiles qualify in the extension. No new lock, assist, AI opening fire, chain or splash beyond R. No second range ring. Explain “Reduced damage beyond reach” / “Daño reducido fuera de alcance” in fitting help. Restore old expiry if disabled.

**Readable arcs.** In `ModView` and `ModFx` allow always-on own min/max range and acquisition arcs at 8% opacity by default. Offer Off / Low / Full and an opacity slider. Preserve the true zero minimum where applicable. No invisible extension arc. Draw hostile tells and mission boundaries last. If screen coverage grows, thin or drop the player's broad effects first. Retain small local cues. Cosmetic zoom, markers and trails must never change detection, collision, input or fire eligibility.

**Warden detection and remote targeting.** [Owner addendum](OWNER-DECISIONS-2026-12-19.md) makes Warden the specialist. For a first trial, a passive pulse every 5 s within 450 units gives other factions a 0.6 s last-known bearing only. Warden scans 1,200 units every 3 s. For 2 s expose Helion cloak to normal targeting and mark a shifted Kre’tari contact's position. Keep `ModDimension` phase immunity and `ModHelion` other defences. No scan damage. Show a thin local sweep, off-screen direction and last-seen fade. “Contact” / “Contacto”, “Revealed” / “Detectado”.

Test one owner-drone spot at a time via `ModDrones` and `ModMissile`. A fresh, legal contact can sustain a manually chosen ranged shot in the hidden extension while the pilot still has the target on screen. Keep the 40% damage rule. Never let a bearing alone create a lock, grant auto-fire or extend assist. Clear on recall, lost hostility, expired detection or sector exit. Host resolves reveal and expiry. Test Warden vs baseline, invulnerable shifts, cloaked targets, latency and stale markers before sharing spots in co-op.

**Hooks and tests.** `ModWeapons`, `ModV34`, `ModEnemyGuns`, `ModMissile`, `ModLive`, `ModShots`, `ModView`, `ModBal.holdRange` and `ModFitting`. Guest sends launch input and shot ID. Host validates arc, corrects once and owns spread, path and hit. Never reapply correction to an already corrected vector. Fire 1,000 shots per case at stopped, crossing and boosting targets, identical range and fit, with correction and speed spread independently toggled. Test 4.9°/5.1°, R±1 and 1.10R±1, occlusion, rail grouping, missile retarget, same-frame hostility loss and a deliberately led miss. Require no hits beyond the cutoff and a clear advantage for manual leading against fast movers.

## 6. Warp and special slot · C2 / C5

**Trial gate at pilot L12** subject to the separate pacing review. Before the gate preserve all drive rules. At the gate the onboard AI can perform basic warp with the entry drive's travel cost, range and cooldown. Apply the same check to route preview, warp initiation, arrival, return travel and save recovery. Keep all existing destination locks, energy requirements and combat restrictions. Show “AI warp online” / “Salto por IA activo” once. Gate by earned pilot level, independent of hull.

**After the gate** the existing HYPER tile accepts exactly one drive or special. Empty means basic warp. A retained standard drive keeps its travel benefits and adds +15% cruise and +20% boosted top speed. The alien-credit drive gives +20% and +25% respectively. Each multiplies its corresponding original speed once. Never multiply the boost by both bonuses. Preview the actual speed and cells per unit lost before confirming. “Drive or special” / “Motor o especial”.

| Special · EN / ES | Initial effect | Cost or limit |
|---|---|---|
| Gun power / Potencia | +8% main gun damage | −5% shield capacity |
| Fast cycle / Ciclo rápido | +10% reload rate, interval divided by 1.10 | −4% per shot |
| Shield reserve / Reserva | +10% shield capacity | −6% recharge rate, no reboot change |
| Filter / Filtro | 15% hull resistance to one chosen family | Multiply remaining hull damage by 0.85 once |
| Piercing load / Perforante | Ignore 15% of effective rating for main gun | −5% real range, extension scales with reduced reach |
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

### Fight feedback and pilot survival

Follow the [latest owner decisions](OWNER-DECISIONS-2026-12-19.md), [difficulty notes](how-hard-should-your-game-be-candlesan.md) and [visual notes](game-feel-slow-motion-candlesan.md). Trial values below are tunable. Clutter means large areas of the playfield covered by effects. Preserve precise local feedback.

- **Top bar.** Pin the engaged boss's name and live hull bar at the top throughout combat, even off screen, behind the camera edge or between phases. Use the actual remaining HP and current max, with separate shield and invulnerability cues. Host snapshots drive both HUDs. Never clear on loss of selection. On death show zero, then clear on encounter resolution. A selected capital, titan or flagship can use the same slot only when no boss owns it. Use `ModBoss`, `ModLive` and `ModLan`. Keep `ModPrologue`'s existing Bloodforge display single. “Invulnerable” / “Invulnerable”.
- **Damage numbers at contact.** Extend the existing `ModQol` option to every source. Record one settled event with ID, simulation tick, owner, target, world impact point, source kind, family and shield/hull amounts. Include direct rounds, missiles, beams, drones, DoT, fields, rams, reflected hits, splash, damaging explosions and doomsdays, including non-projectile paths. Use the affected hull point when no projectile exists. Every damage event contributes once. At high rates pool only the same source, target, location and layer within 100 ms, preserving the sum. Separate shield from hull visually. No numbers from visual-only blasts. Compare totals with actual losses through overkill, a save, reconnect, simultaneous hits and toggling “Damage numbers” / “Cifras de daño”.
- **Heavy weapons.** In `ModShipFx`, `ModShots` and `ModVfx` try 3 px barrel recoil and 1 px local hull recoil over 100 ms at reference zoom, a charge pie, short heavy-shell trails and type-coloured sparks at impact. Push the local camera in by up to 4% during charge, ease back over 250 ms on release, cancellation or boss death. Preserve the minimum arena view and restore the pre-charge view. Never move hitboxes or change actual aim. Test separate renderer shadow layers and damage frames at 60% and 25% hull without baking shadows into ship art. Keep legacy art fallback, reduced-motion controls, quality budgets and readable boss tells.
- **Pilot save, solo trial.** From above 5% hull, if one ordinary hostile damage event would cross below 5%, settle at 5% rounded up, minimum 1 HP, once per 90 s of active play. Consume before death processing. No healing from below the threshold, no grace period, no trigger on self-costs, scripted deaths, bosses, prologue, co-op or duels. A later tick may kill. Persist remaining cooldown across save/load, station and hull changes. In `ModLive` and the non-projectile damage path apply once per event. Test 4.9%, 5%, 5.1%, simultaneous sources, reload and 89.99/90 s. “Hull critical” / “Casco crítico”.
- **Low-hull kill.** On a credited hostile ship kill while alive below 15% hull, trial 0.65× time for 220 ms real time, 10 s retrigger delay, solo only. Reuse `ModVfx`'s existing time control. One envelope per kill, no compounded hit-stop or overlapping time scales. Restore on pause, death, exit and interruption. No damage bonus, healing or change to LAN clocks. Keep the save and slow motion independently switchable.

### Destruction and status display

**Destruction.** Extend `ModVfx.death` and `ModFx` through `ModLive`, `ModFactionFx`, `ModWreck` and the player death callback, checking `ModQol.deathFee` for settlement regressions. The game already budgets three death effects per frame. Give the local player's true death priority. Snapshot position, velocity, size, facing and event ID before removal. Resolve gameplay death and wreck creation once at time zero. Render from that snapshot without delaying respawn, saving, loot or fees.

- Enemy and player share a 0–80 ms rupture flash, 80–300 ms expanding breach and fading silhouette, then fragments coasting to 650 ms. Player camera stays readable with a short local cue. “Ship lost” / “Nave destruida”. Enemy kills need no extra text.
- Keep Low to one flash and existing wreck. Medium adds the short ring. High uses two delayed internal bursts at 160 and 320 ms on eligible large hulls only, ending by 900 ms. Respect existing `ModVfx.fancy`, keep IV fainter than V, never obscure a warning, and stay inside the 360-particle pool. No gameplay blast, hit-stop or co-op camera shake. A warp-out, despawn, illusion cleanup or form change never triggers death.
- **C6 deferred.** A volatile fragment would need a separate approval and salvage test. No blast damage, chain kills or extra drop in this proposal.

**Readable states.** Draw the field on the world and the consequence beside the affected health bar. Show current/max stacks on affected targets, vertical duration meters, ship ability icons and cooldown overlays. Player row above controls, selected target under its plate, up to four glyphs per row plus an overflow count. Prioritise lethal DoT, control loss, suppression and then buffs. Use shape and text as well as colour. Use 24 dp on the local HUD, a solid active rim and a clockwise draining arc. During the last 0.75 s fade the fill to 35% while the rim stays readable. Remove at expiry. A cleansed effect clears instantly. Localise names and “%s stacks” / “Acumulaciones · %s”.

| EN / ES | Cue and initial rule |
|---|---|
| Burn / Quemadura | Flame and next-tick notch. Read actual remaining ticks from the damage source. Never derive damage from animation. |
| Regen blocked / Regeneración bloqueada | Split cross and 4 independent pips for `ModKretari`. Existing default is 3 s each, −25% regeneration per stack. A fifth renews the oldest. Show partial reduction until four. |
| Slow / Lentitud | Down chevron, numeric percentage and broken boundary. Leaving a continuous field clears slow on the next simulation tick. |
| Field / Campo | Dashed footprint during 0.8 s warning, solid edge while harmful, contracting marks for final 0.75 s. Friendly protection uses paired outward brackets. |

**Small field trial after indicators.** Give one ordinary enemy specialist per wave a 350-unit hazard for 4 s, cooldown 18 s, with −10% thrust inside. Each full second inside adds one burn stack, maximum two, for 1% of reference hull per stack each second, no criticals. Use one shared 2 s expiry per target for this field family. A valid application refreshes both stacks even at cap, without moving the next tick. Start ticks 1 s after first application. On ties settle the due tick, process new applications, then clear expired stacks. Leaving ends the slow but allows the burn to finish. Use target pre-plate max hull as reference and normal shield and rating routing. Keep source metadata per stack. At cap renew duration without changing source ownership. When overlapping fields would apply on the same tick, process them in stable source-ID order. The field burn is untyped and cannot apply scorch. A player trial on one artillery line leaves a 250-unit, 2 s slow field of 6% every 20 s on direct hit. No friendly damage. Only the strongest slow applies. Repeated fields share a per-target burn cap. Exclude bosses from new control. Keep existing burns and scorch eligibility unchanged.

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
| 2 | B1 matchup and B5 reach readouts | Preview equals current arithmetic for normal and exempt targets. |
| 3 | B2 milestone preview and B6 future layout validator | No art dependency or legacy pad changes. |
| 4 | Persistent boss name and top HP bar | Off-screen, phase change, guest and prologue tests pass. |
| 5 | Damage numbers by source, starting with direct hits | Reconcile every source against settled shield and hull loss. |
| 6 | B3 existing scorch pips, current/max, cooldowns and field timing | Both languages fit. No damage change. |
| 7 | Own min/max arcs, idle enemy range, then combat edges | No input or AI change. Boss tells stay readable. |
| 8 | Rating preview and parallel calculations with live results discarded | Reproduce section 3, fixed-attacker level checks and both shield paths. |
| 9 | Enable rating against ordinary NPCs, then reciprocal pilot damage separately | Compare 1.35 vs 1.50 gap slope. No rounding immunity or duplicated reductions. |
| 10 | Optional ordinary-enemy volley ceiling only if needed | Compare with rating alone and keep only if it improves ±5 outcomes. |
| 11 | Low-hull pilot save | Solo, once per cooldown, no revive or reset exploit. |
| 12 | Low-hull kill slow motion | No stacking, LAN slowdown or stuck timescale. |
| 13 | Launch correction and rail precision, then missile regression checks | No turret steering or free lead. |
| 14 | B4 speed spread, short-range premium and C4 extension, one per build | Check lead, survival and cutoff independently. |
| 15 | Weak baseline detection, Warden reveal, then drone spot and off-screen cues | No hidden lock, phase damage or stale target. |
| 16 | Heavy recoil, charge pie, type impacts, trails, then camera easing | Review each layer in slow playback. No input or arena visibility regression. |
| 17 | Damage frames and separate shadows, then player and enemy death sequence | No duplicate settlement, no forced art dependency, frame budget intact. |
| 18 | Timed zone, then boss return in a separate build | No escape exploit, soft lock or stranded guest. |
| 19 | Reversible gear storage with empty slot, then one rating plate | Old saves and interrupted swaps recover. No plate double-counting. |
| 20 | AI warp and retained drive speeds, then one passive special at a time | No loss of travel, premium item or cargo. Verify pierce against rating only. |
| 21 | Neutral CIWS | Saturation, immunity and duplicate claims pass. |
| 22 | One faction trigger per build, then hostile and player fields separately | Verify shared burn and independent scorch clocks, no unmarked tick. |
| 23 | One III signature, then one IV alternate and its own aura | Respect DPS budget, licences and art test. |
| 24 | Same-faction co-op pulse | Snapshot, reconnect, mismatches, death and two leaders pass on both phones. |

**Comparison protocol.** Use the separate simulation report as the baseline when available, recording its exact revision. For each affected matchup run 100 paired seeds per level gap −5 through +5, stationary and moving, identical initial distance, fit, stages and controls. Stratify ordinary, elite, boss and police. Measure with assists disabled, then rating alone, then each safeguard separately. Record first-shot and first-volley kills, deaths, hit fraction, time in range, median and 90th percentile kill and survival times, plus timeouts. Report both directions and break out extreme class gaps. Treat kill times as evidence. Investigate a greater than 20% equal-class median shift, increased pilot one-shots or a universally preferred plate before promotion. Repeat representative cases on two phones with lag and reconnect. Run existing combat, mission, persistence and LAN checks plus the normal repository check on every future implementation build. This document changes no executable behaviour.

**Separate backlog.** The [loot notes](loot-drop-tables-candlesan.md) propose boss, difficult-mission and faction pools with broad rarity cues before commitment, exact disclosure where required and no junk tier. Keep that work separate from combat and preserve each pilot's existing reward settlement. The [shuffled-bag idea](randomness-marble-bag-candlesan.md) remains undecided. Do not add randomness to armour or alter drops in these builds.
