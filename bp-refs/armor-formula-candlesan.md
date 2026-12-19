# Armour math: notes from a candlesan short (owner upload, 2026-12-19)
Source: owner MP4, "The Simple Math Hiding in Your Favorite Games", 180 s. Taken from 180 stills at 1 per second plus burned-in subtitles. Audio was not heard.

## What the video says
- LoL, WoW, Dota 2, Warframe and Diablo 2/3/4 all use the same shape for damage taken: % = X / (X + K).
  - Diablo 2 hit chance = 2 × AR/(AR+DR).
  - LoL damage × 100/(100+Armor).
  - WoW % = Armor/(Armor + 400 + 85×Lvl).
- **Flat subtraction** (StarCraft) is simple, e.g. 50 dmg vs 10 armour = 40. Diablo 3 tried it first and hit a problem: big variance by attack speed. A slow hit of 100 every 2 s and a fast hit of 10 five times a second both do 50/s. With 10 armour the slow one does 90 per hit and the fast one does 0. That is fine when unit count is small (StarCraft). In games with hundreds of units, attack speed should be an aesthetic choice, not a balance point. Flat armour also needs special rules for DoT/poison (500 over 15 s), ground fire and thorns/reflected damage.
- **Naive %** (1 armour = 1%) gets MORE valuable the more you have. On a 200-damage hit, 0 to 10 armour cuts damage by 10%, but 80 to 90 halves what gets through. 100 means invulnerable, so a hard cap is forced and armour can't keep growing with progression.
- **X/(X+K):** "diminishing returns" is the wrong way to read it. Look at hits survived, not %. With 1000 life, 100-damage hits and K = 100: armour 0/100/200/.../1000 gives 0/50/67/75/80/83/86/88/89/90/91%. Hits to kill are 10/20/30/.../110. Every 100 armour buys exactly +10 hits. Survivability (effective HP) is directly proportional to armour, with no cap needed. That is why so many games use it.

## What it means for Space Corsair's planned defence systems
- **BP-style flat deflection per hit** (BP-DAMAGE-FORMULA.md) is the StarCraft approach. It would make "a frigate barely hurts a titan" work, but it also zeroes rapid-fire weapons (chain/rapid lasers, drones, DoT ticks) against armoured targets. That is the exact Diablo 3 problem. Avoid it, or keep it tiny.
- **SPEC-DRAFT** adds armour A as additive % points and caps the total at 45%. That is the naive-% shape, and the cap exists because of it. Alternative that needs no cap:
  - Each class gets an armour RATING (grows by class, per owner) and damage taken = D × K/(K + rating). EHP grows linearly with rating.
  - The class gap / "penetration" scales the rating the attacker sees. Example: effective rating = rating × (1 + 0.25 × max(0, defender class - attacker class)) × (1 - attacker pen), or a K that depends on attacker class. A frigate barely scratches a titan, and a titan shreds a frigate, with no RNG roll and no attack-speed penalty.
  - The UI can still show a Vega-style "% resistance" per damage type = rating/(rating+K). Players see %, the math stays linear in EHP.
  - Sources that are already % (shield passthrough, temporary buffs, field debuffs) stack multiplicatively, 1-Π(1-r), as BP's defence does. That shape never reaches 100%, so a cap is optional, a safety net only.
  - DoT, fields and thorns go through the same multiplier, so no special cases. Per the owner, BP DoT ignored deflection, so decide explicitly whether DoT ignores armour.
- Decision for the owner/Astra before the damage spec is coded: rating with X/(X+K) (recommended), or additive % plus a 45% cap (current draft).
