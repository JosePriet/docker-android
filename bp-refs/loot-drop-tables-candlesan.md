# Loot drop tables: notes from a candlesan short (owner upload, 2026-12-19)
Source: owner MP4, "Making an RPG with Loot? Let me save you some time", 158 s. Taken from 160 stills at 1 per second plus burned-in subtitles. Audio was not heard.

## The four steps the video walks through
1. **One big table.** Put every item in one list, roll a number, map it to a row. Quick, but every item has the same chance.
2. **Duplicate entries.** Give common items more rows, e.g. common 6, uncommon 4, epic 2, legendary 1. Hard to maintain: adding rows means renumbering the whole table.
3. **Frequency weights.** Each item gets a weight and code works out the ranges (Long Sword 6 = 1-6 ... Thunderfury 1 = 25). Fine for a simple game, but the weights are coupled:
   - Adding 3 new commons at weight 6 dilutes the pool. Epic falls from 8% to 4.7% and legendary from 4% to 2.3%, without anyone touching them.
   - A live-ops hotfix that disables one buggy item (weight 0) raises every other item, legendaries included (2.3% to 2.7%). Players get used to the higher rate. Re-enabling the item later cuts it again, so players feel nerfed.
4. **Rarity first, then item.** There is a separate table per rarity, with explicit rarity weights (Common 70 / Uncommon 20 / Epic 8 / Legendary 2). Roll the rarity, then roll within that rarity's sub-table. This is robust because rarity odds no longer move when items are added.
   - It can still drift as the game evolves: moving an item between rarities, or a patch adding a Junk tier (weight 20, salvage for crafting), changes legendary from 2% to 1.7%. Legendary rate is the number players care about most.
5. **Recommended: cascading rolls.** Roll legendary first at a fixed chance (say 2%). Only on a miss, roll epic, then uncommon, then common, then junk. The first tier that hits picks from its own table. The top tier's chance is LOCKED and never moves when lower tiers or items change. This gives precision and stability during live ops.
6. **Complex games** add conditionals per table (boss kill, location, time), plus nested tables.

## Space Corsair today (ModLoot.roll, sc-mod-workspace)
- It is already effectively step 5. Legendary (pL), Exceptional (pE) and Rare (pR) each get an explicit probability, checked top-down, with Fine/Basic 50/50 as the fallback. The item is then picked inside the rolled rarity (pick(rarity, level)). Adding new items does not dilute legendary odds.
- Odds come from formulas: level + class + sector bonus, caps L 8% / E 25% / R 45%, elites at least R 55% / E 30% / L 6%. They are not a fixed table. Nothing drifts by accident, but they aren't one locked number either.
- Gaps against the video:
  - There is no Junk/salvage tier.
  - Beyond elites and sector mods, there are no conditional tables per source (boss, mission, faction).
  - The odds aren't shown to the player.

## Owner decision 2026-12-19 01:59 UTC
- No junk/salvage tier: the game has no junk or salvage equipment to find.
- YES, as a design idea: separate loot tables for bosses, difficult missions and factions. Odds are shown to the player before they commit to a boss fight or hard mission, since high-rarity loot is expected there. Globally the display is vague (e.g. tier words or a bar). Exact odds appear only where a country requires them.
- Claude note: odds-disclosure laws (China, Korea, Japan, Belgium/NL, app-store rules) target PAID random items (loot boxes). Free gameplay drops in an offline mod with no purchases fall outside them. Exact numbers could sit behind a toggle or info button instead of a region check.
