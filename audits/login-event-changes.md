# Beginner login event (7 days): changes

Owner approval: 2026-12-31 04:59 UTC, thread "Plan beginner login event" (yes to A a, B Hornet, C fixed, D new and existing saves, E random, F keep amounts).
Base: sc-mod-workspace b9a17bad. Not released. No emulator run.

## Asked
1. `ModLogin.java` (new): 7 rewards, one per calendar day the game is opened.
   - Credit days scale with the level at claim time (owner 2026-12-31 05:20-05:21 UTC): level 1 amount x bounty per kill at the level / bounty at level 1 x (1 - cut), rounded to 1,000; cut 0 at level 1, even steps to 20% at level 20, then to 50% at level 40. Totals: L1 185,000; L5 662,000; L10 1,295,000; L20 2,486,000; L30 3,225,000; L40 3,470,000. The owned-Hornet payout stays a fixed 80,000.
   - Day 1: 10,000 credits (at level 1). Day 2: 3 instant repair kits. Day 3: 25,000. Day 4: random rare item at or below the pilot's level (prefers items within 6 levels). Day 5: 50,000. Day 6: Hornet (flyable from level 10); if already owned, its price (80,000) in credits. Day 7: random legendary item the pilot can equip now, plus 100,000.
   - Day 7 pool leaves out faction weapons, faction secrets, ship-locked gear (alien, Megatron, Phoenix Lance), the DEV kit and the stock debug shield. Day 4 leaves out ship-locked gear and DEV items.
   - Missed days lose nothing. A claim needs a new phone date and 12 hours since the last claim. A clock set back blocks claims until it passes the last claim again. Year change handled.
   - New and existing saves. State in the per-save `modqol` prefs (`login_n`, `login_day`, `login_ms`); the test profile has its own.
   - Popup with the 7 days and a Claim button, shown 4 s into flight. Paid on the game thread, then the game is saved, then the claim is recorded; a "Reward received" popup follows. EN and ES text inline.
2. `Mod.tick`: one call to `ModLogin.tick`.
3. Test `VLogin` (day counting, clock rules, year change, end after day 7, reward pools at every level 0-40 never empty and only equippable-now items); added to `build.sh` and its marker `VLOGIN VALUES-OK` to `scripts/check.sh`.

## Not asked
1. Co-op: the popup waits until the player has flown solo for 45 s (longer than the 30 s reconnect window), so a co-op session is never paused by it. Rewards are still per phone and per save.
5. Day 4 and day 7 prefer gear that fits the current hull's weapon slot; if none fits, any item from the pool is given.
6. If the game resumes behind a still-open popup (back from another app), it is paused again; a second popup is never stacked.
2. The popup is not shown during the prologue or the launch hold.
3. The game checks about once a minute in flight, so a game left open past midnight still offers the next day; a popup lost when Android rebuilds the screen is offered again (found by the verifier).
4. The stock legendary gear (Bad Ass Laser, Diamond Shield, Fermium Laser, Agressor mod, Spartan Blocker Plus, extra booster and hyperdrive) is on the game's old in-app list. Normal loot skips that list, so the day 7 pool does not, or it would be empty.

## Facts found
- Stock gear equip levels are on the old 0-16 scale (Bad Ass Laser 3, Corrosive 5, Blocker Plus 6, Agressor 9 and 13, Diamond Shield 10 and 15, Fermium 12 and 15). Levels 0-2 can only get the extra booster or extra hyperdrive engine.
- Normal loot (`ModLoot.index`) skips the in-app list, so those stock legendaries never drop from kills.

## Checks
- `MODVER_NAME=v52-test bash scripts/check.sh 60`: PASS, VLogin 21 ok, all other markers present.
- Two-agent check (Sonnet): verifier found the popup was not re-offered in a long-lived process; cross-check found stacking popups after returning from another app, gear not fitting the hull's slot, and the popup during a co-op reconnect. All four fixed and re-checked. Astra was not used.
- Not proven by the build: how the popup looks, Spanish text fit, real-device clock behaviour.
