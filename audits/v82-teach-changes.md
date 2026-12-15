# v82 teaching fixes (review card p2-teach)

Owner triage 2026-12-15, Astra game review card p2-teach. B8 (seven commander hails) is fixed separately in PR #53.

## Changes
- Prologue (`ModPrologue`): once the Bloodforge reaches its 12% floor, a pulsing line stays under its bar for the rest of the fight: "ARMOUR LOCKED - SURVIVE UNTIL THE CLOCK RUNS OUT". The 4.5 s flash and the countdown are unchanged. No rule change: the floor, timer and end beat are the same.
- Automatic abilities (`ModTeach`, new): 4 s after a sector or hull change in flight, if the hull has automatic faction abilities (Blood drain, Feather drones, Kamikaze wings, Helion veil/cloak, Dimension shift, Ironclad armour), the AI posts one line naming them (pop-up + Inbox). Each distinct set is said once (pref `teach_auto_<hash>` in `modqol`). Never during the prologue.
- `ModShips.Hull.passiveText()` split out of `skillText()` (same text, same order), so the notice and the hull info read the same source.
- ES: `i18n/gpt/v82_teach_es.json` (2 keys, Claude ES), loader line in `build_es_json.py`.

## Checks
- `bash scripts/check.sh 60`: PASS. V49 +4 cases (name extraction, empty/malformed html, the notice text).

## Text overflow lint (not fixed here; needs a phone)
`codex/tools/b2-09/lint_text.py` on sc-mod-workspace 629936b5 flags 68 SUSPECTED overflows (heuristic: Spanish wider than 110% of the English plus one em). Most are dialog text that wraps. Check these on a narrow phone in Spanish at large font size during the phone test:

| Site | English |
|---|---|
| `ModShipTree.java:1092` | <font color='#d21aff'><b>SKILL</b></font>  |
| `ModClaim.java:49` | Accept reward |
| `ModIronclad.java:437` | Armour at {0}%. Refit the missing plates for {1} credits? |
| `ModLan.java:3433` | Connecting... This can take up to a minute. The host has to accept. |
| `ModQol.java:332` | Corsair mod options |
| `ModShips.java:730` | DEV ONLY: this hull comes from a gift code. |
| `ModQol.java:979` | DEV items cannot be sold. |
| `ModVfx.java:337` | Don't ask again |
| `ModUpdate.java:297` | Download update |
| `ModComms.java:365` | Faction flagship |
| `ModComms.java:445` | Faction standings |
| `ModLanUi.java:363` | Flag images: flag-icons, (c) 2013 Panayiotis Lipiridis, MIT License. |
| `ModLan.java:3393` | For each open internet game the lobby service keeps on disk: its code, |
| `ModComms.java:440` | Gain standing with story missions (+15, finale +20), contracts (+8) an |
| `ModUpdate.java:572` | Game updates |
| `ModDev.java:151` | Gift code |
| `ModDev.java:153` | Gift code |
| `ModUi.java:210` | Gift code |
| `ModVfx.java:137` | Hit-stop and slow motion on big hits (single player) |
| `ModFitting.java:1428` | IN CARGO — TAP FIT TO SWAP (the fitted item returns to your hold) |
| `ModLan.java:3469` | Join a game |
| `ModLanUi.java:833` | Join by code |
| `ModVfx.java:334` | Keep  |
| `ModQol.java:1011` | Keep it |
| `ModLan.java:3450` | LAN co-op |
| `ModLan.java:503` | LAN co-op |
| `ModUpdate.java:303` | Later |
| `ModLan.java:3482` | No game found. Type the host's address (shown on the host's LAN co-op  |
| `ModLanUi.java:722` | No public games right now. Host one, or look again in a moment. |
| `ModRefitPanel.java:24` | No ship to refit. |
| `ModFitting.java:1479` | No {0} in your cargo hold. Buy one at a station market or the cash sho |
| `ModClaim.java:53` | OK |
| `ModComms.java:367` | OK |
| `ModComms.java:445` | OK |
| `ModLan.java:3394` | OK |
| `ModLanUi.java:443` | OK |
| `ModQol.java:717` | OK |
| `ModUi.java:477` | OK |
| `ModLan.java:3393` | Privacy |
| `ModLanUi.java:697` | Public games (internet) |
| `ModRefitPanel.java:45` | REFIT |
| `ModRefitPanel.java:48` | REFIT |
| `ModUi.java:289` | Rarity: All |
| `ModIronclad.java:436` | Repair armour? |
| `ModLan.java:3407` | Report player |
| `ModClaim.java:51` | Reward received |
| `ModLanUi.java:322` | Save |
| `ModQol.java:345` | Screen shake:  |
| `ModQol.java:353` | Screen shake:  |
| `ModQol.java:995` | Sell |
| `ModUi.java:482` | Sell |
| `ModUi.java:204` | Sell junk |
| `ModUi.java:477` | Sell junk |
| `ModUi.java:480` | Sell junk |
| `ModQol.java:993` | Sell {0} item? |
| `ModUi.java:481` | Sell {0} stacks of Common gear below level {1} for about {2} credits? |
| `ModQol.java:994` | Sell {0} x {1}? This cannot be undone. |
| `ModSkill.java:849` | Skill |
| `ModVfx.java:329` | Slow frames |
| `ModComms.java:335` | TALK TO COMMANDER |
| `ModTestMode.java:334` | TEST MODE: this profile is separate from your normal save. |
| `ModQol.java:1005` | The sale failed. Nothing was sold. |
| `ModLan.java:3478` | Type address |
| `ModLanUi.java:833` | Type the 4-character code your friend sees on the host screen. |
| `ModLanUi.java:601` | Unmute |
| `ModLanUi.java:603` | Unmute |
| `ModUpdate.java:296` | Update available |
| `ModUpdate.java:540` | Updates |
