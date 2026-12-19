# Battle Pirates damage pipeline (public sources, 2026-12-19)

Official = KIXEYE support FAQ. Everything else = player analysis (Forsaken Cove blog), era noted.

1. Hit chance (OFFICIAL, KIXEYE FAQ 211): evade = 1-(1-e1)(1-e2)...; accuracy = base x (1+sum bonuses); hit = accuracy x (1-evade). 30%+40%+15% evade = 64.3%; 80 acc -> 28.56% hit.
2. Per-hit modifiers (player, 2018): damage x (1-splash reduction) x (1-turret/type defence; turret = 50%).
3. Deflection (player 2016, citing KIXEYE forum): flat subtraction PER SALVO, per damage type (ballistic, corrosive, concussive, explosive, penetrative, radioactive) plus Assault (ship sources)/Siege (land sources). 500 vs 200 = 300; 2x250 vs 200 = 100. Bypass: remaining deflection = D x (1-bypass).
4. Pass-through (player 2018, summarising KIXEYE dev post): only when deflection zeroes the hit; the larger pass-through value applies, capped at the hit's damage.
5. Survival (player 2019, replaced resistances): survival % values add; effective armour = armour x (1+survival). Points->% conversion per tier: T6 ~28, T7 ~32, T8 ~64 per 1%.
6. Damage bonuses (player 2018): turret D = base x (1+specials) x (1+transformers) x (1+faction) x (1+fire support); ship bonuses add together.
7. DoT / corrosive (player, BP Professor blog, Oct-Nov 2015, from Dark Alliance data tables):
   - Each hit adds a stack. Each stack ticks 6 dmg every 0.2 s (30 dmg/s actual, 60/s on the blueprint, which shows doubled figures) for 6 s. One stack = 360 blueprint damage.
   - Stacks have a per-weapon/target cap (example: 135 stacks = 4,050 dmg/s actual). Build-up past the cap is wasted.
   - Ticks are a fixed amount per stack: no falloff with range, unlike splash. Supercharge multiplies the stack value (Styx x3 = 1,080 per hit).
   - In 2015 nothing resisted corrosive, so only evade (not being hit) countered it. Splash and fire pools ignore evade.
   - Owner (played BP, 2026-12-19): a new hit refreshes ALL stacks, and they all expire together (one shared timer). Owner believes, unconfirmed, that DoT ticks ignore deflection.
   Sources: http://bpprof.blogspot.com/2015/10/death-from-below-prizes-what-to-get.html , http://bpprof.blogspot.com/2015/11/ , http://bpprof.blogspot.com/2015/09/the-scourge-what-do-we-know.html
   Not reached: KIXEYE forum "BP By the Numbers" (community.kixeye.com/discussion/522918). Blocked to automated fetch.

Conflicts: order is evade -> resist -> deflection [2016] vs splash -> defence -> deflection [2018]. The FAQ's accuracy text says additive, but its example is multiplicative.

Sources:
- https://kixeyesupport.helpshift.com/hc/en/5-battle-pirates/faq/211-how-do-accuracy-and-evade-interact-with-one-another/
- https://forsakencove.blogspot.com/2016/12/deflect-who-deflect-what-deflect-this.html
- https://forsakencove.blogspot.com/2018/01/deflection-pass-through-and-you.html
- https://forsakencove.blogspot.com/2018/01/so-you-wanted-to-pvp-math-huh.html
- https://forsakencove.blogspot.com/2019/04/battle-pirates-maybe.html

Takeaways for Space Corsair: flat per-hit deflection is what makes rapid-fire weak against big ships. That does the "frigate barely hurts titan" job with no penetration roll. Pass-through stops a hit from ever doing exactly 0. Multiplicative stacking (evade, defence) gives a natural cap.
