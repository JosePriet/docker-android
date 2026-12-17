# Brief 2: implement the launch flow with the owner's picks (2026-12-17)

Base: branch `claude/project-thread-vc8jch` (950cfece = sc-mod-workspace + your prologue fix + DESIGN/mockups/CINEMATIC, check.sh PASS). Push ONLY to `claude/project-thread-vc8jch`. Claude reviews, runs check.sh with the real key, opens the PR. A verifier subagent checks every commit (owner rule): keep commits small and each one testable. Write audits/v96-launch-flow-changes.md. New player text EN + ES. APK < 90,000,000 bytes: all new art goes in packs, code falls back when it is missing.

All 11 screens are KEEP, with these owner changes (verbatim intent):

1. Splash: text "Corsair Enterprise & Co" (fictional in-universe maker, no "mod team"). 2.0 s, skippable after 1.0 s. Instead of the plain red corvette: a stylized emblem/logo version of the corvette whose red parts glow brightly for a few seconds, fading as the screen leaves. Draw the emblem procedurally from the corvette art (silhouette + red-part mask + glow) or use `ui/splash_emblem.webp` when a pack provides it.
2. Boot / loading backgrounds: a full-screen art slot that will hold heavily stylized 3D-style battle art (art comes later from GPT/Gemini into a pack; until then fall back to today's composition). Faction + ship name smaller. Replace the sector caption with a short fancy lore line per ship (EN/ES table, e.g. "Bloodforge, one of the greediest inventions of the Crimson Reaver faction, known for destroying hundreds of ships in its pursuit of glory and blood in battle!"). Type darker and slimmer; grim mood ("space is scary"). The status line and progress bar take the faction colour of the ship shown (Reaver red, Spartan blue, Kre'tari purple, etc.; one table). Offer offline play after the check stalls 6 s (was 4 s).
   RULE everywhere: an in-game ship shown on any of these screens uses its S5 form and has its faction turrets drawn on every socket (reuse the fitting/turret placement code); never empty sockets.
3. Content screen: remove "Play with built-in art". Show "Continue without downloading" ONLY when the device lacks the free space for the packs (space checked before any install). Otherwise the player stays until packs are installed.
4. Download: keep as designed.
5. Preload: grimmer/darker type (same family as 2).
6. Title: keep Co-op, Settings, Updates, Change Cover. Covers come from a pack list (`covers/index.json`: id, file, kind 3d|2d, faction, ship, lore EN/ES, unlock rule); owner wants at least 20 (10 3D-style scenes, 10 in-game 2D models with a lore line). Fall back to the current mockup composition when none are installed.
7. Change Cover: per ship, up to 3 2.5D angle images; titans may have one 3D image that unlocks at S5 in the save. Only ships the pilot owns. Same index file.
8. Prologue warning: text EN = "This is an emergency mission. If you can deal with the crimson reaver ship, you'll be set for life, you'll receive millions of credits and be known everywhere in space....it should be a piece of cake." Show the target level as "???". Instruction line = "Go to the sector on your ship's Map and finish the mission quickly then get back". (ES: translate faithfully, same tone.)
   Flow after Begin: a short PRELUDE animation (~10 s, file `video/prologue_prelude.mp4` in a pack, slideshow fallback; plan the shots in CINEMATIC.md: distress call / bounty offer, Corvette warps toward it, the Bloodforge looms) -> then the player opens the Map with the target sector marked and jumps there to start the fight (Claude's default pending owner answer; keep it behind one flag so it can fall back to warping straight in).
   After the fight: the recovery video already planned (ship lost, mission failed, demoted in rank, back to the first ship) into the Genesis tutorial.
9. Warp: keep.
10. Notices: decision b: show right after the title, every launch (Don't show today still works).
11. Market: (a) DAILY pick: appears only when entering a station that sells a specific faction's goods; never at regular stations that sell only base-game weapons. (b) optional WEEKLY discounted item from the credits-only section. Owner answer pending on whether these are two offers; implement both behind separate flags, off by default for (b).
Packs: owner wants packs applied immediately after download, no restart, like Iron Saga. Try the "launcher before game init" route from DESIGN.md note 4; if any reader already cached pack content, do an automatic restart hidden behind the preload screen (no prompt).

Order: 8 (warning text + prelude hook + map flag), 3, 1, 2/5 (type, lore table, faction colours, S5+turrets, 6 s), 10, 6/7 (index + fallbacks), 11, packs-immediate. Push after each. Reply with hashes + what still needs art.

## Owner answer 2026-12-17 05:50 UTC: market (replaces item 11)
- Faction-goods shops: one shared DAILY discounted item belonging to one faction (the same pick across shops selling that faction's goods). Never at regular base-game shops.
- ALIEN CREDIT shop (the stock shop paid in alien credits): one item at a slight discount, rotating WEEKLY.
- Both on by default (owner asked for them). Discount sizes: faction daily 10%, alien weekly 5% unless you find a reason in the economy sim to pick otherwise; say what you chose.

## Owner answer 2026-12-17 05:52 UTC: map step (replaces the map part of item 8)
"Go to the sector on your ship's Map..." is FLAVOR TEXT only, read while loading in. No map step: after Begin -> prelude -> warp straight into the fight as today. Drop the map flag.

## Owner answer 2026-12-17 05:54 UTC: prelude content (item 8)
Shots in the owner's order: (1) the player browses the ship AI's logs and finds the distress-call notification; (2) the sudden ambush: several warning systems trigger at once (alarms, red HUD warnings); (3) the Corvette warps in to where the Crimson Reaver flagship (Bloodforge) lies waiting to ambush you. Length not set by owner: plan 12-15 s. Add it to CINEMATIC.md as a second storyboard (same delivery format, Skip, slideshow fallback).
