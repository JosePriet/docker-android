# Owner decisions on the BP review (2026-12-19 00:20 UTC)

Proposal stage; nothing here is coded yet unless a task says so.

## Armour, resistance, classes
- Bigger/advanced ships should have more armour and shield, but NOT BP's 20x cliff. Spread the gain into functionality: visible multiplicative/additive resistances shown as percentages in the shipyard/refit screen (Vega Conflict style: resistances shown under the hull while building).
- Apply the "+% per level" growth ACROSS SHIP CLASSES (frigate -> titan), not across tiers: gives players a reason to farm a bigger ship.
- Simplified War Thunder / WoT Blitz armour: armour reduces incoming damage AND the chance a shot penetrates, scaled by the size gap between attacker and target class (a frigate's guns barely scratch a titan).
- Combined resistance cap: needed before armour plates go in.
- Armour slot plates (C1) MAY add extra hull, at a much lower rate than BP.
- Fewer one-hit kills on enemies within the player's level -5/+5.
- Slots: we are in the "more armour, more turrets" phase; any new hulls standardise slots per tier and class, then differentiate by skills/abilities.

## Flagships
- Flagship = stronger alternate version of an existing hull (BP family + hero variant), roughly one tier higher. Flagships sit at tier 4 (tier 3 strongest regular variant of a line). Only 1-2 hulls per class get a flagship variant.
- Flagship aura: single stack, applies only to the player's own ship and its drones.
- Co-op: if one player flies a flagship, the partner gets a small timed bonus, only when both use the same faction.
- Built-in signature weapons (BP high tiers): give to tier 3, expand on tier 4.
- Conditional abilities (move/stop/berserk/frenzy): make them faction-specific to push each faction's play style.
- Flagship synergy can go further than C3; mine BP's ability list for more.

## Combat feel
- Proper destruction animations when enemy ships die and when the player's ship dies (BP and Vega both had them).
- Aim assist: shot correction (not turret auto-aim) when aiming in the general direction of an in-range enemy; small; fast or evading targets still need manual leading. Missiles properly guided. Railguns 100% accurate.
- B4 speed-vs-accuracy: OK to try (rails exempt).
- B5 range: show enemy range while the enemy is inactive (or on the minimap); during combat a faint translucent range edge that does not affect play. Enemies with shorter range get higher base damage (punish YOLO rushing).
- Pressure areas: boss fights and timed missions restrict the play area at the mission site: zoom out further than usual, red boxed mission zone, leaving it for 10 s fails a mission; boss arenas cannot be left (warped back in until the boss or the player dies).
- Fields/stacking debuffs: a few more for the player, more often for enemies. DoT/applied effects need a visible indicator (active + fading).
- C4 spotting: like BP: a hidden extended range beyond max range, dealing reduced damage outside real range.
- C5 point defence: an equippable CIWS / point-defence special, faction-neutral, special slot, like BP's.
- C6 volatile wreck fragment: maybe.
- B1 matchup preview, B2 ability-milestone preview, B3 effect timers, B6 silhouette check: YES.

## Warp slot (C2)
- After the level gate, the in-game AI learns to warp without a warp drive. Keeping a warp drive (including the alien-credit one) then gives a significant boost to normal and boosted speed. Swapping it out turns the slot into a BP-style special slot (damage, defence, reload, resistances, etc.).

## Economy and levels
- 10 h to the first cruiser is far too high: re-test, and if still ~10 h, correct it.
- A new player must not reach L10 in the first 15 minutes, but must be at least the recommended level when reaching Omicron Prime (the owner was underlevelled at Omicron HQ at L16).
- Kill times are an estimate to work with, not a target.

## Art (E)
- Approved: symmetric layout, mirrored weapon pairs on the spine, machinery aft, silhouette by role, stages keep earlier additions, leader variant = one structural difference, must read at phone size without colour.

## Research asks
- Vega Conflict resistance display (find online).
- BP: specials stats, point-defence behaviour, field-effect and DoT/applied-effect icons, damage formula, from public sources only (nothing encoded).

## Addendum 00:49 UTC: BP client visual systems
- Own weapon range arcs: OK shown all the time. They must not change gameplay or hide other effects. Avoid visual clutter: enemy and boss tells must stay readable over the player's own effects (lesson from Dungeon Fighter Online); offer degrade/opacity options.
- Stack effects on the target (current/max stacks), vertical effect meters, cooldown overlays, special-ability icons: approved.
- Hull damage-state sprite frames + separate shadow layers: worth implementing.
- Remote targeting and off-screen markers: yes. Weapon charge-up pie: (listed, no objection).
- NEW: a sonar-like detection system that counters cloak (Helion) and dimension shift (Kre'tari). Specialist = WARDEN (owner 00:54 UTC): strong version, tech-built hard counter to Helion cloak in particular. Every other faction gets a weak baseline version, too weak to beat cloak/dimension-shift factions on its own.

## Decision 02:06 UTC: armour math (supersedes SPEC-DRAFT section 3's additive A + 45% cap)
- Armour is a RATING per class and damage type. Damage taken = D x K/(K + effective rating). EHP grows linearly with rating; no hard cap is needed.
- The class gap / penetration scales the effective rating the attacker sees (larger defender class means a higher rating vs that attacker; attacker penetration lowers it). No RNG penetration roll, no flat per-hit deflection (that would zero rapid-fire weapons and drones).
- UI shows the Vega-style "% resistance" = rating/(rating+K) per damage type.
- Sources that are already a % (temporary buffs, fields, shield passthrough) stack multiplicatively, 1-Π(1-r). Any cap is a safety net only.
- Basis: refs/videos/armor-formula-candlesan.md (project files).

## Game feel visuals (owner 2026-12-19 02:48 UTC)
- Clutter rule clarified: "clutter" = effects that cover a HUGE part of the player's screen. Small local effects are fine.
- APPROVED as good to implement: barrel + hull recoil on heavy weapons; camera push-in on charge skills and ease-out on release / boss kills; min/max range on the range arc; impact particles coloured by damage type; trails on heavy shells. Source: refs/videos/game-feel-slow-motion-candlesan.md.

## Difficulty feel + boss HP (owner 2026-12-19 02:50 UTC)
- Owner quoted the two difficulty-video ideas (once-per-N-seconds save at ~5% hull; slow-mo on a kill made at low hull); read as approved.
- BOSS HP BAR: showing enemy HP gives a sense of time/effort spent and progress. Must be visible at all times: big enemies can be partly off screen, so selected enemies (bosses; likely capitals/flagships/titans) get their NAME + HP BAR at the TOP of the screen, going down live.
- Damage numbers shown where each hit lands, for projectiles AND every other damage source (beams, DoT, drones, fields, explosions, doomsdays).
- Existing code: only the prologue Bloodforge shows "name  NN%" text at the top (ModPrologue); ModQol has a Damage numbers option (coverage of non-projectile sources unchecked).
