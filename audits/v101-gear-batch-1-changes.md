# Gear batch 1: changes (2026-12-31)

Owner request: thread "Add more legendary items". Lists approved 2026-12-31 05:14 to 05:28 UTC (last pick: "Build it, 5% also reaches the hull").

## Asked
1. **45 guns** (nine families x Vanguard L7, Paragon L22, Field L15, Veteran L30, Assault L30): 72 / 92 / 66 / 84 / 90% of the Siege gun's damage per second. Vanguard and Paragon +15% range. Assault is also sold at Omicron Prime for 420,000. Current looks and sounds; gold-bordered icon on Vanguard and Paragon.
2. **12 late shields** at L22 / 30 / 37: Bulkhead and Flicker (legendary), Rampart (exceptional), Patrol Shield (rare). Bulkhead recharges at 45% of Flicker.
3. **Shield damage cut**: legendary 95%, and another 5% of each hit reaches the hull; exceptional 70%; rare 40%. Older shields have none.
4. **Boosters** Slipstream, Afterglow (first 2 s free, back after 3 s without boosting). **Warp drives** Longstride (1.5), Farwake (1.0).
5. **Hullcracker** torpedoes (x1.5 on battleships and bigger, x0.5 on frigates) and **Osmium** missiles, three sizes each.
6. **Missile damage by the player's hull**, every missile: cruiser x1.15, battlecruiser x1.3, battleship x1.5, capital x1.7, titan x1.9 as before.
7. **Drops**: the 11 store legendaries can drop. Dev and debug items never drop. Alien, Megatron and Phoenix Lance gear leaves every random drop; missions, shops and the boss drop keep it. Loot meter legendaries are the sector owner's gun 3 times in 10, always legendary, none in Kre'tari space.

## Not asked (made necessary by the work, or chosen while building)
- List prices of the drop-only guns (they sell for 25%): Vanguard 150,000, Paragon 400,000, Field 60,000, Veteran 200,000. The other 22 items use the game's price formula by rarity and level.
- Fitting screen: shows the shield cut; compares shields by the damage they can absorb instead of raw strength; missile damage includes the hull bonus.
- The alien and Megatron item hints said they drop from alien hulls and Guardian cruisers. They now say missions, shops and bosses.
- Co-op: the host recognises a guest's Hullcracker, so its target bonus works there too; the host's expected-damage figure includes the hull bonus.
- Four places counted a hit's full damage against the shield and now count what is really lost (older shields: same result): the two duel round checks, enemy Reaver healing, and the Resolute emitter trigger.
- New missiles have no blast damage, so the listed damage is the whole hit.
- In a duel, the Hullcracker bonus uses the other player's real ship class.
- The 22 other items use the stock icon of their kind.

## Checks
- `MODVER_NAME=v52-test bash scripts/check.sh 60`: PASS (all markers, including the new VGEAR).
- VGear: item count, numbers, rarities, sizes, shield maths, Afterglow timing, hull bonus on every hull, target bonus, drop pool contents, gear of every rarity near each enemy level 8 to 40, and a printed comparison with today's gear.
- Two reviewers (one Claude subagent, then a cross-check by a second): six real problems found and fixed. Astra did not review it.
- Known, unchanged: the co-op guest's damage limit (one hull of damage a second) applies before the shield cut, so a guest with a late shield is safer than the host under very heavy fire. Store legendaries without a listed shop still say "Legendary gear is never sold", as before.
- Not tested in game: feel, balance, Spanish text fitting the screen, co-op.
