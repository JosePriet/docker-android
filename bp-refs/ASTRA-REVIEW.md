# Space Corsair · What to borrow from the fleet data

**Show pilots what counters a target and what the next refit unlocks.** Then test one armour slot where every advantage costs something.

Proposal only · 18 Dec 2026 · All 13 CSVs and `CLAUDE-PATTERNS.md` at `46b2866b`, Java classes on `sc-mod-workspace@551e375d`. `docs/RELEASES.md` lists v49 live. Leave loading slides to the ongoing `ModCovers` and `ModLaunch` work.

Only the owner can lift the freeze. Keep hull licences and one fitted turret type per ship. Exclude mega and tactical modules. Paints, skins and officers stay parked.

## A. Already in the game

| Reference idea | Current implementation | Relative strength and decision |
|---|---|---|
| Damage specialisation | `ModWeapons`, `ModCounterData`, `ModV34` and `ModV35` combine six families, faction counters and fit penalties. | Stronger pressure to match the hull. Explain the combined effect first. |
| Independent hull upgrades | `ModShips` licences, `ModV35` ten levels across five stages, `ModV38` active mounts. | Smaller stat steps, strong milestones. The Spartan titan already gains a fifth turret at IV and sixth at V. |
| Built-ins and carriers | `ModHornet` V adds a fixed dart weapon. `ModDrones` gives Mantis recoverable escorts and Verdant expendable wings. | More interactive because wings can be shot down. Less isolated from gear. Check gun buffs against drone damage too. |
| Stop or move to activate | `ModAnchor` plants directional cover after 2.5 s stopped. `ModHelion` shields small ships in fast, silent flight. | Stronger positional play. Heading and when to break silence matter. |
| Pressure triggers | `ModResolute` V absorbs bursts and retaliates. `ModReaver` trades hull for damage and healing. `ModDimension` rewards hits. | Richer timing and costs. Teach these triggers before adding more. |
| Kill streaks | `ModChain` adds 10% bounty per extra link within six seconds, capped at +50% by default. | Weaker combat impact. Keep the bounty reward so one kill cannot decide a wave. |
| Fields and stacking debuffs | `ModMonoBurn` rewards proximity. Four overlapping scorches stop Brood-Mother regeneration in `ModKretari`. | Stronger counterplay. Distance and hit timing beat passive stacking. |
| Guidance and control | `ModMissile` reacquires hostiles. `ModEnemyGuns` warns of rails and artillery. `ModTitanAI` uses mines and pulls. | More opportunity to dodge. Preserve steering through hostile effects. |
| Armour changes handling | `ModIronclad` adds breakable armour worth 150% of player hull and up to 35% speed as plates fall. | Stronger faction identity, narrower availability. Keep plate loss and repair costs unique. |

## B. Direct fits

S means local work, M spans existing systems, L needs new persistence or multiplayer integration. Estimates include testing.

| Idea | Existing hook | Smallest useful change |
|---|---|---|
| B1 · Matchup preview (S) | `ModFitting.fitDps` shows fit penalties. `ModCounterData` knows weaknesses. | Select a target faction before buying. Separate weapon weakness from normal-enemy advantage. Mark police neutral for both. |
| B2 · Ability milestones (S) | `ModRefitScreen` compares stats and guns. `ModTeach` names abilities in flight. | Preview the next trigger before purchase. Mantis launches its first pair at III, refit level 5, even without stage art. |
| B3 · Suppression timer (S) | `ModKretari` tracks individual scorch expiry. | Fade ticks beside boss health in expiry order. Rail pilots can time missile hits on exposed hull without switching guns. |
| B4 · Speed versus accuracy (M) | `ModShips` applies bonuses. `ModWeapons` sets precision. | Trial a faster gunship that spreads shots at full thrust. Ease off to group shots. Compare hits at equal distance. |
| B5 · Range bands (S) | `ModWeapons.STAT` separates speed and lifetime. `ModFitting` highlights DPS. | Show effective reach alongside DPS, including off-family loss. Make the cost of closing distance clear. |
| B6 · Family silhouettes (S) | `ModHardpoints` and `ModV38` locate mounts. | Add the phone-size test in E to every brief. Catch role confusion before detailing. |

## C. Worth adapting

| Idea | Existing system | Space Corsair version and payoff |
|---|---|---|
| C1 · Functional armour (L) | `ModFitting` has six tiles including hull. `ModShield` owns reboots. | One optional plate. Trade turn for thrust, speed for one family resistance, reach for tighter grouping, or shield capacity for recharge. Preserve reboot limits, police neutrality and Ironclad repairs. No extra hull pool. |
| C2 · Utility in the warp slot (L) | `ModFitting.HYPER` accepts only drives. `ModEvents` runs salvage races. | After a pilot-level gate, swap the drive for a scanner marking a salvageable wreck. Show lost benefits, preserve basic travel and allow free reversal at stations. |
| C3 · Flagship synergy (M) | `ModTitanAI` gives the Spartan flagship a temporary dome. `ModEvents` starts a fight on rescue. | After engagement, let the trader partially recharge the first escort whose shield breaks nearby. Stay close or chase raiders. Any hull qualifies, one pulse per event. |
| C4 · Allied spotting (M) | `ModDrones` remembers attackers. `ModMissile` checks hostility. | A scout marks one visible attacker for the next launcher lock. Recall or lost hostility cancels it. Reward target choice without off-screen sniping. |
| C5 · Point defence (M) | `ModSkill` clears shots. `ModAnchor` checks crossing shots. | Let one escort intercept a hostile missile crossing its bow, then cool down. Exclude beams and boss casts. Screening allies costs firing position. |
| C6 · Death explosions (M) | `ModWreck` creates drifting, shootable pieces. | Mark one volatile fragment. Shoot it for a delayed blast or keep it for salvage. The pilot chooses when. Block chains, friendly damage and duplicate loot. |

## D. What the numbers change

I matched 73 hulls to 2,718 detail rows, recovering 19 records via `Info / Armor` and `Misc / Slots W/A/S`. Base comparisons exclude account panels, upgrades and tier 99. The 2021 calculator is separate. Component descriptions suggest mechanics only (special 540 for B4, command items 8755–56 for C2–3, weapon 1313 for saturating C5).

| Evidence | Implication |
|---|---|
| 35 of 37 hulls at tiers 6–15 use 8/4/6 weapon, armour and special slots. Exceptions occur at 7.5 and 8.5. The older 70-hull calculator spans 1–16 weapons. | Keep slots stable. Differentiate later hulls through behaviour. |
| Minimum base armour at tiers 9, 9.5, 10, 10.5 and 11 runs 400k → 686k → 2M → 3.5M → 8.25M. | That 20.6× rise would erase older fits. Keep the two strengths and faction trait in `ModV35` (+3% and +2% per level respectively). |
| `codex/data/hulls.tsv` medians for cruisers, battlecruisers and battleships, tech I–II only (7/5/5 rows), are **6/6/6 DPS**, **2.6/4.2/6.5 EHP**, **0.95/0.45/0.30 turn**. | These are relative indices. A battleship buys 2.5× cruiser durability for roughly a third of its turn rate. Preserve that trade. Count stage guns, drones and auras separately in flight. |
| Calculator armour IDs 2010–12, 2013 and 2015 all cost 167 weight for 750 armour. They differ in defence, speed or turn. Special 1602 pairs 1.6× combat speed with 0.85× accuracy. | Price C1 choices alike. Test which plate pilots remove for the next fight. Reject a universal winner. |
| All 24 calculator mortars have minimum range 30–60 and maximum 82–89. 28/31 cannons start at zero. Reference tier-9 brawlers show −30% range and +400% typed damage. | Test reduced close-range splash. A hard minimum could leave a one-gun ship helpless. Top-tier blaster already gives 221 raw DPS versus rail’s 184 before misses or bonuses (`ModWeapons`). |
| Tier 13 twins share 100M armour. Their per-source survival bonuses are 20k and 190k with duplicate caps five and one. | A 9.5× aura can make one leader compulsory. Use one local benefit, no matching-fleet requirement or duplicate stacking. |

**Kill time.** `ModLive.hit` applies `ModV34.counter` before `ModV35.damage`. Against ordinary faction enemies the wheel alone gives 1.3 × 2.5 = **3.25×** or 0.8 × 0.5 = **0.40×**. With constant landed DPS before counters, a ten-second kill becomes about 3.1 or 25 seconds. Spartan rail against a normal Reaver reaches 3.25 × 1.2 weakness × 1.1 hull affinity = **4.29×** before pilot stats. Off-family fitting alone leaves 0.6 × 0.6 = **36%** sustained output. Cap combined resistance so plates cannot erase a weakness. Exclude elites, bosses and police from the normal-enemy timing model.

`codex/data/enemy-stats.md` is a November snapshot. Its L40 Bloodforge battery ceiling was 40k DPS, yet an anchored pilot lost about 215 hull/s gross and won in 102 s. `ModBal.holdRange` now changes engagement distance. `ModV34.gunsMul` and `ModV34.syncBeam` also address old raw gun and beam values. Repeat stationary and moving runs at equal fit, recording range uptime, landed hits, median kill time and deaths. Adjust aim or distance first if hits are scarce.

**Economy.** I reran `tools/sim/econ_sim.py` with the checked-in catalogue. Solo, matched levels, no CCEF, cheapest eligible route. These are model hours, with trial inputs changed in memory only.

| Trial | Cruiser | Battleship | Titan |
|---|---:|---:|---:|
| Original targets | 2 | 8 | 20 |
| Baseline purchases | 10.20 | 13.08 | 18.76 |
| Halve first cruiser price and proportional fitting allowance | 10.20 | 13.08 | 18.76 |
| Reduce XP needed to reach L12 by 25% | 7.66 | 10.54 | 16.22 |

The cruiser fit is affordable at 5.14 h but locked until 10.20 h. Even the XP trial pulls the titan forward. Test an early destroyer refit milestone during that wait and review the L12 gate separately. Preserve licences. `ModV34.catchUpXp` starts at pilot 16 against higher enemies of at least level 26, so it cannot close the first gap.

## E. Ship briefs

Use the layout observations in `CLAUDE-PATTERNS.md` as role cues. Check the actual stage against `ModHardpoints` and `ModV38`.

- **Keep** one nose-up, symmetric overhead hull, upper-left light, real alpha, original footprint and empty dark discs at approved positions. Keep the spine clear and group machinery aft. No painted guns, slot symbols, text, halos, trails or rocket nozzles.
- **Show the job** in silhouette. Give an interceptor a narrow fork and clear side gaps, a lane defender broad shoulder blocks, a carrier paired recessed bays and a siege hull an uninterrupted centre channel. Spartan vents stay flat, recessed and blue.
- **Show progression** through local changes. I adds service panels, II layers plates, III exposes the working system, IV approaches the final outline, V integrates it into a distinctive silhouette. Retain earlier additions. Keep IV effects fainter than V. Reserve elaborate effects for battleships, titans and capitals.
- **Show command** through one structural difference. Keep the family bow and stern cuts, then bridge the leader’s shoulder emitters with a raised armoured yoke. At phone size, hide colour and effects. The role, family and leader should still read.

## F. Top ten by value for effort

| Rank | First deliverable | Effort | Why here |
|---:|---|:---:|---|
| 1 | B1 · Matchup preview | S | Explains the largest hidden swing. |
| 2 | B2 · Ability milestones | S | Makes the next refit worth planning. |
| 3 | D · Repeat landed-hit tests | M | Protects every later balance decision. |
| 4 | B3 · Scorch timers | S | Makes a difficult fight teach its counter. |
| 5 | B5 · Fitted reach | S | Exposes the cost of a short-range fit. |
| 6 | B6 · Silhouette check | S | Catches unreadable variants before production. |
| 7 | D · Early progression trial | M | Targets the longest avoidable wait. |
| 8 | C1 · One armour slot | L | Benefits every hull but needs save and co-op checks. |
| 9 | C5 · Bow interception | M | Gives escorts a piloting skill. |
| 10 | C3 · Rescue shield pulse | M | Tests command play in an existing event. |
