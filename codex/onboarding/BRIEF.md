# Brief: pre-game boot / download / title flow + prologue fixes (owner 2026-12-17)

Repo JosePriet/docker-android, base `sc-mod-workspace` (c2ca372e). Push ONLY to branch `claude/project-thread-vc8jch-onboarding` (create it from sc-mod-workspace). Claude reviews, runs check.sh with the real key, opens the PR. Read CLAUDE.md, HANDOFF.md, AGENTS.md. This repo is PUBLIC: never commit third-party game art or screenshots.

Owner reference screenshots (Space Corsair v49 fresh install SC1-SC7, Iron Saga IS1-IS10) are attached to the chat as two contact sheets. Iron Saga is a reference for the FLOW and polish only: do not copy its art, layout or text. Space Corsair is offline, single player plus co-op, no real-money shop, no accounts.

## What the owner saw on a fresh v49 install (SC1-SC7)
1. The pack download is a stock AlertDialog "Update available" over the title screen (ModUpdate). After tapping "Download update" the game drops straight into the prologue with no warning (SC2: Game updates dialog still open while the tutorial astrodroid talks).
2. Prologue (ModPrologue, L25 corvette vs L40 Bloodforge in FFA_THE_PLAYER_PAY): the giant flagship drifts/pulls toward the player far too fast for its size; the player lasts under a minute; "HULL BREACH - THE CORSAIR IS LOST", then a hard cut to black and the Genesis tutorial. No explanation of why the player is back to zero.

## Owner's description of the reference flow (Iron Saga)
Publisher splash -> still key art while it boots -> different key art while it downloads update resources, holding the player there until assets are ready (status line + progress bar: "Getting configuration list", "Update: 16.8MB" + Done, "Downloading 360/444", "Loading... 3.07/16.59MB") -> full load -> a separate START screen with different art (accept terms, account, "Change Cover", big Enter button) -> zoom-blur transition -> main hub -> "Notice" board (weekly news, banners, events, Don't show today) -> weekly/monthly deals -> the real game. Owner: "a great UI design ... figure out something similar for Space Corsair."

## Task 1 (design, first): Space Corsair boot flow
Design the Space Corsair equivalent in the game's own style (dark sci-fi HUD, cyan/gold accents like ModRefitScreen, faction emblems, existing hull/flagship art). Proposed order, change it if you have a better idea, justify:
1. Studio splash (mod team mark, 1-2 s).
2. Boot screen: full-screen key art (existing big art: Bloodforge, Leviathan, Crimson Throne, X-0 Thanatos skull, stations) + status line + slim progress bar.
3. Content screen (replaces the AlertDialog): required packs listed with total size, Wi-Fi/mobile data note, free space, Download / Play with built-in art; progress per pack and total, rotating key art + lore tips while it downloads (resume, retry, offline). Holds the player until required packs are installed, then applies them without an extra restart if possible (ModContent loads packs at start today; check what a restart is needed for).
4. Resource preload screen (warm the bitmaps the hub and first sector need).
5. TITLE / START screen: different key art, big START button, Continue / New game, Settings, Updates, Co-op, Credits, "Change Cover" (pick title art from ships the player has unlocked). No email login: progress is local; propose a local backup/export of the save instead if useful.
6. Transition into the game (zoom blur / warp streak).
7. Station "Notice" board on first entry each day/version: patch notes for this version, active sector events / CCEF sweeps / bounties, "Don't show today".
8. Deals: there is no real-money shop. If you include an equivalent, make it an in-game credit/parts offer (e.g. weekly rotating discounted gear at the station market). Mark it OPTIONAL: it is a gameplay change the owner must pick.
Deliver: codex/onboarding/DESIGN.md (screens, order, states, timings, text EN+ES, which existing art each screen uses, hooks into ModUpdate/ModContent/ModPrologue/title activity, risks) and one mockup PNG per screen in codex/onboarding/mockups/ rendered from repo art (landscape 2340x1080). Claude turns these into a picks page for the owner before any code.

## Task 2 (code now, small): prologue fairness
- Find why the Bloodforge closes distance so fast (speed, AI pursue, pull/ram skill "BLOODFORGE: FURNACE RAM", anchor/tether effect) and make a capital-size approach believable: slow, heavy, the player can kite. The owner earlier settled: boss unkillable at 12% floor, hull-loss ending at 10%, 120 s clock. Keep those. Target: an average player survives most of the 120 s.
- Add a clear warning card before the prologue starts (after content download): short story line + "Begin" button, EN+ES.
- JVM/emulator-testable flag for the new timings if practical.

## Task 3 (plan only): loss transition
After the prologue ends, a 20-25 s cinematic explains the loss (corsair breaks apart, pod recovered by Genesis salvage, licence revoked, savings seized, back to zero) while Genesis assets load in the background. Write a shot-by-shot storyboard (6-8 shots, durations, on-screen text EN+ES, which game art it should match) in codex/onboarding/CINEMATIC.md that Claude can hand to Google's video model. Also specify the in-game player: video file format/size budget (APK limit 90 MB, so it ships in a content pack), skip button, fallback to a still-image slideshow when the pack is missing.

## Output
Commits on `claude/project-thread-vc8jch-onboarding`; audits/v95-onboarding-changes.md for Task 2. Reply with commit hashes and a short summary.
