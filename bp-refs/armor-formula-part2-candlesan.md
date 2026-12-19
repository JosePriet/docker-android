# Tuning K in the armour formula: notes from candlesan part 2 (owner upload, 2026-12-19)
Source: owner MP4, "PART 2: How to tune the Armor formula for YOUR game", 167 s. Taken from 167 stills at 1 per second plus burned-in subtitles. Audio was not heard.

## What the video says
- K in % = X/(X+K) is whatever the designer wants. Each game picks its own: LoL K=100, Genshin K = 500 + 5×Lvl, WoW K = 400 + 85×Lvl. Pick K from the mitigation you want players to have, while showing them nice-looking numbers (+15, +20 on gear).
- **LoL, K=100:** clean round number. 100 armour = take 1/2 damage, 200 = take 1/3.
- **Warcraft 3:** % = 0.06×A/(1+0.06×A), i.e. K ≈ 17. Small armour values still matter: 1 = 6%, 2 = 11%, ... 10 = 38%. Night Elf Archer 0, Orc Grunt 1, Human Footman 2. Great for an RTS with short matches.
- **WoW, progression RPG:** armour grows with level (L21 966, L56 4,630, L60 5,120). K = 400 + 85 × ATTACKER's level. Using the attacker's level matters. If K used the player's own level, mitigation would DROP when the player levels up (L10 35% to L11 32-33%), and players hate that.
- **Four-step K recipe:**
  1. Pick the % mitigation a fully geared player should have. Example 25%, between leather and mail in WoW.
  2. Pick nice numbers for how much armour each gear slot gains per level. Example: chest, helm, legs +4; gloves, boots, belt, shoulders +3; wrist, back +2.
  3. Add up the total per level: 4+4+4 + 3+3+3+3 + 2+2 = 28 armour per level.
  4. Solve for K: 25% = 28/(28+K), so K = 84 per level. That is almost exactly WoW's 85 per level.
- The same curve works for any ever-growing stat, not just armour. Genshin uses DEF/(DEF+500+5×Lvl) for defence and Bonus = 2.78 × EM/(EM+1400) for Elemental Mastery reaction bonuses (vaporize, melt). It turns an ever-increasing progression stat into a capped percentage.

## Applying it to Space Corsair (example numbers for Astra's spec, not final)
- **Choose targets per class, at matched level and class**, e.g. frigate 10%, destroyer 15%, cruiser 20%, battlecruiser 25%, battleship 30%, capital 35%, titan 40% resistance shown in the Vega-style panel. Growth across classes, not tiers (owner).
- **Armour sources with nice numbers:** hull base by class, plus refit stages, armour plates and the special/armour slot. Total them per level like step 3.
- **K by the attacker's level** (WoW lesson), so the player's mitigation never drops on level-up: K = k0 + k1 × attacker level. Solve k1 so the matched-level target holds at every level.
- **Class gap:** add an attacker-class factor on K. A larger attacker class gets a larger K, so armour does less against titans. A smaller attacker class gets a smaller K, so a frigate barely scratches a titan. Example: K_eff = K × 1.35^(attacker class rank − defender class rank), tuned by sim.
- **The same curve can drive** shield recharge bonuses, drone strength or detection strength (the Warden counter to Helion cloak), so stacking a stat never hits 100%.
