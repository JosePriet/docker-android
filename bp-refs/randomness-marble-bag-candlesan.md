# "Random isn't fair": the Marble Bag (candlesan short, 156 s)

Source: owner upload 2026-12-19. Read from 1 fps stills plus burned-in subtitles (no audio). A few subtitle fragments fall between frames; nothing lost changes the point.

## What the video says
- Pure RNG streaks wreck games: crits, drop rates, roguelike choices. Players blame the game, not luck.
- Example: 25% crit, 4 swings. Chance of zero crits = 0.75^4 = 31.6%. At 10% crit, 1 in 10 players goes 8+ swings with none. "Your math is right but your game is still going to feel broken."
- Cause: stateless `Random.value < 0.25f` has no memory. Bad streaks cause rage quits.
- Fix, the Marble Bag (same thing as a shuffled deck):
  - 25% = 2 red + 6 blue marbles. Shuffle (Fisher-Yates: walk from the end, swap each item with a random earlier-or-same index), draw without replacement, refill and reshuffle when empty.
  - Randomness gets memory: over one bag the rate is exact, so streaks self-correct while staying unpredictable.
- Nested bags (his jam game Piggy Pileup, a word game):
  - Bag 1 picks vowel or consonant (6 V / 9 C).
  - Then a vowel bag (58 marbles) or consonant bag (80 marbles) with hand-tuned letter counts so English words stay spellable.
  - One marble in the consonant bag is a "ticket": drawing it draws from a third bag of rare letters J K Q X Z. Rare letters become both rare and spread apart on purpose.
- Code shown: generic C# `MarbleBag<T>` (fullListing, current, Reset() shuffles a copy, Next() pops the last item, refills when empty). He names it a bag not a deck to keep the namespace clear.
- Closing line: "Random isn't the same as fair."

## Space Corsair mapping
- ModLoot uses stateless `Math.random()` everywhere (family pick, rarity roll, faction item 30%, drop chance). A bag fits:
  - Rarity roll per loot table (owner's per-boss / per-mission / per-faction tables): one bag per table, so shown odds are what the player actually gets over a run.
  - Drop chance per enemy class (e.g. 1 rare per N kills in a bag of N).
  - The "ticket" trick = legendary / faction item: a ticket marble in the rare bag that opens a second bag, so jackpots are rare but never back-to-back and never absent for too long.
- Crits / proc chances / evade (if added with the armour rework): bag per ship per effect, small bags (4-8) so streaks end fast.
- Odds display stays honest: exact odds behind the info button can show the bag size ("1 in 8, guaranteed within 8 kills").
- Co-op: keep bags host-side (host already rolls loot) so guests can't desync.
- Save the bag state with the save file so quitting doesn't reset a near-full bag (or reset it on purpose: design call).
- Not decided by owner yet. Design note only.
