# v96 · Launch flow

Base 40e3e14f. The owner answers appended to BRIEF2 take precedence. Source and JVM checks here, signing and device review separately.

## Prologue · Verifier finding 6

The scripted dash holds its original heading for 3.6 s at 340 units/s after the 1.5 s warning. Travel of 1,224 plus contact radius 675 covers the 1,750 standoff. A 750-unit sidestep clears the lane. The cruise speed, no-harpoon window, 20 s cooldown, 120 s encounter, 12% boss floor and 10% loss remain. VPrologue checks travel and contact geometry at 10, 16, 33 and 100 ms. Confirm actual contact around cover on device.

## 8 and 9 · Briefing, warp and recovery

Owner warning, unknown level, AI log, alarms, ambush and arrival in 13.5 s. No Map step. Begin and Skip both lead through warp. The 450 ms match cut hands off to the pristine restore. A one-use profile marker outside swapped files opens the 22 s recovery on the restored Main. Loss, demotion and revoked funds are narrative only. Movies are build-specific, exact allowlisted paths, at most 9,000,000 bytes each. Missing, late or failed video uses timed stills. Verify media, activity recreation, hidden replay and the Genesis greeting on device.

Findings 1 and 2. UI watchdog is independent of physics. Retry at 3 s, fall through at 6 s if no window is usable. No clock or touch freeze for an invisible card. Explicit update/launch gates have their own wait. Dismissal and activity destruction release the window. The tutorial's early stock dialogs and post actions are suppressed during the pending/active encounter because the pristine mission is restored. The post-shield budget still excludes direct life writes.

## 3 and 4 · Content consent and download

Main holds game time, touch and tutorial delivery until the launch controller exits. Recreation discards stale GameThread callbacks. A verified required chain has no Later or Back bypass. Only a measured shortage permits Continue without downloading, checked again at selection. The offline path is for an unavailable initial check. Safe mode and crash rollback remain recovery paths. APK upgrades remain in Updates with Android consent. Metered downloads require a second tap. The existing updater rechecks quotes and capacity before transfer, verifies each pack and commits only a complete chain. Pausing preserves the partial and waits for stream I/O to return. Test disconnect, low disk, changed quote, resume, recreation and a bad signature.

Verifier follow-up. Rebinding a cached plan respects safe mode and rollback. Pause is checked at each file, request and commit boundary. The final check closes the pause window atomically.

## 1 · Studio splash

Corsair Enterprise & Co holds 2 s of focused time. Skip becomes available at 1 s. ui/splash_emblem.webp is optional (1024 square with alpha). Fallback posterizes the Corvette, extracts red pixels, adds a halo and fades the emblem.

## 02 / 05 · Check and preload

Bloodforge boot and unlocked Leviathan preload use full-frame covers, with stars and faction light underneath. Shared EN/ES captions, muted condensed text and seven status tints. Offline becomes available after 6 s of a stalled check. Preload decodes the cover and requests registered map, ship, weapon and encounter textures. Progress counts the decoded cover and texture pairs confirmed pending upload or resident. Missing S5 or gun assets use an emblem. Stage pads use ModV38 or fitting fractions. Non-staged flagships use ModCapitalData (eight mounts on Bloodforge). Precomposed scenes must include all guns.

Verifier follow-up. Resolve armoured-only Tempest S5. Advance the bar only for a decoded cover or pairs confirmed pending upload/resident. A 120 ms budget per pair leaves slow or unregistered textures on the lazy path without waiting for a 100% reading.

## 10 · Notices

START opens notices every cold launch unless muted through local midnight, with test profile separate. Read only on the held game frame, omit stale or out-of-sector events and time out the read without blocking Continue. No mission creation. Existing pilots get the warp, new pilots still get Begin before their warp. Skip the board for a connected peer.

## 06 / 07 · Cover contract

The template in codex/onboarding/covers/index.json installs as covers/index.json in a signed build-specific pack. 11 scenes (10 selectable plus Bloodforge for boot), 10 S5 game models, up to three equipped angles per model. Model art keys match modart filenames, with an armoured fallback for Tempest. Bounded JSON, strict paths, ownership via availShips, real refit level for titan scenes even if the index says owned. No unlock writes. Only installed assets are offered. Test and normal preferences are separate.

Title and picker. Add Mantis so ten 3D scenes are selectable in addition to NPC Bloodforge. An explicit indexed gate suppresses that model's local fallback. START never resets a save. Settings and Credits use stock activities. Co-op enters the lobby after notices and release of the launch hold, disabled during the prologue. Use Cover stores only an id. The default formation uses an outpost or S5 Leviathan with equipped S5 Mantis escorts when available, since stock escorts lack S5 files.

Manual notice access returns to title. Only START / Co-op may pass through notices into play. Preload uses the catalog’s S5-unlocked Leviathan scene when available, falling back to the equipped model. An unrelated saved cover never replaces it.

## 11 · Shared market

Both flags on. Daily at 00:00 UTC, one faction and one SKU from its four tiers, displayed only where stocked. Each of 28 combinations occurs once per cycle. A 30,000 cr railgun costs 27,000 cr. Resale at 25% is 7,500 cr, well below the offer. Alien rotation changes Mondays UTC. Stock Price.newInApp values are 1–10 whole credits. Rounding a single 4-credit item gives zero off or 25% off. To grant exactly 5%, rotate one equipment type and show a lot of five at 4 or four at 5, charging 19 instead of 20 alien credits. Exclude currency, consumables and unlocks. No global Price mutations, clock rewards or sale-ledger writes.

BUY uses ModWeapons stocked station identity plus the actual SKU count. STORE uses StaticStation.getInappStation and stable sorted ALL_INAPP equipment. The toolbar opens an explicit offer review. Confirmation rechecks the tab, period, station, stock, pilot inventory, price, balance and capacity. Stock Inventory.buy calls removeCredit even after removeCreditInApp. The gear shelf reserves stock, adds cargo, debits exactly one wallet and passes the purchase to the mission and achievement listeners. The ordinary single-item path is unchanged.

## Activation

The launch hook runs before decor setup, but Main creates Game and loads the level synchronously before the posted panel. Quoting and activating the verified chain already invoke the one-shot ModContent.ensure. No safe pre-init swap exists at this hook. The held launch uses the foreground restart pattern from ModPrologue under a focused preload screen. An intentional exit marks the old guard paused. A one-shot chain key skips splash and the network check only on a matching active chain outside rollback/safe mode. This is a process restart. Actual Android transition visibility needs phone testing.

Updates menu downloads use a separate completion signal and wait for a focused preload page. A manual manifest check is distinct from a pack transfer. In-game activation saves through ModGameQueue at a game frame or under the pause lock, flushes profile preferences, and uses the same foreground restart as launch. The pending signal survives activity recreation. A failed save leaves the app alive with Retry. Explicit undo and safe-mode toggles retain their maintenance controls.

## Review at 0507e733

1. Both offers reserve and verify shop stock before adding gear or charging the selected wallet. A failed step checks actual quantity and wallet deltas before compensation. Only successful settlement reaches mission and achievement listeners. VLaunch injects a silent no-op, throws before and after removal, cargo rejection, a throw after cargo insertion and a throw after debit. It checks both wallets and inventories against the stock game classes.

2. Station layout tracks the HorizontalScrollView as the root child and checks the toolbar inside it. Direct toolbars still work. Detachment cancels the deferred refresh and unregisters the listener. Bring the root child forward in either layout. Check narrow-screen scrolling, tab changes and rotation on Android.

3. The prelude runs 13.5 s, with the AI log at 0 s, alarms at 4.5 s and Corvette arrival at 9 s. Its own timeline now supplies scene boundaries and playback duration. The separate recovery lasts 22 s and its final shot starts at 18 s. VLaunch checks the exact durations and scene transitions.

4. Weekly selection prefers stocked gear at 4 or 5 alien credits. When unavailable, use the nearest eligible unit price to that range. Break ties by stable item name and week, ignoring insufficient stock. The smallest exact lot is 20 divided by gcd(20, unit price), capped by the stock int total. A 6-credit item gives 10 for 57 instead of 60. No consumables, currency, ship unlocks or fractional wallet state. VLaunch loads the real ALL_INAPP catalog, checks the eight preferred types, forces fallback and tie scenarios and checks exact minimal lots for unit prices 1–100. Both rotations use device UTC and can be shifted by changing the clock.

## Art handoff

All sizes are pack targets. The APK needs no new media. Use the paths in codex/onboarding/covers/index.json, with that file installed as covers/index.json.

| Screen | Remaining slots |
| --- | --- |
| 1 | Optional ui/splash_emblem.webp, one transparent 1024 × 1024 |
| 2 | covers/cover_bloodforge.webp, one 2340 × 1080 |
| 3–4 | No unique assets. Use existing ship, turret and faction art |
| 5 | Reuse the unlocked Leviathan scene from 6, otherwise render the model or emblem |
| 6–7 | Ten 2340 × 1080 scenes named covers/cover_{leviathan,throne,monolith,moth,imperator,bastille,tempest,pillager,wraith,mantis}.webp |
| 7 | Ten S5 models reuse stage assets. Supply modart/moth_stage5.webp at 1024 × 1024. Tempest resolves its existing armoured variant. Up to 30 transparent 1536 × 1536 renders named covers/{ship}_angle{1,2,3}.webp use the ten model ship keys in the index, including crimson_throne and secret_reaver |
| 8 and recovery | video/prologue_prelude.mp4 and video/genesis_recovery.mp4, two 1280 × 720 movies at 24 fps for 13.5 and 22 seconds respectively, each at most 9,000,000 bytes |
| 9–11 | No unique assets. Procedural warp, existing outpost and station controls |

## Validation

Java 8 source/target compilation, dx at minimum SDK 14, smali assembly and dex2jar JVM checks cover VLaunch, VPrologue, V60U, VDoom and VReav. The signed build, APK byte limit, playback with production media and foreground lifecycle on a phone still require release verification.

## Activation review at 9853a27a

Findings 1–3 and 6. The activation reply belongs to the installed update across activity recreation. It uses the application context and the queue's existing activity-independent reply path. Other queue clients keep their activity checks. Once saved, the result waits in memory until a live, focused preload page claims it. Losing focus no longer re-arms the timer or commits preferences again. The replacement can join a running save or consume its result after a gap with no window. A cold process reads the installed chain normally. A failed activation clears the panel flag. A retry after a failed restart reuses the saved result.

VLaunch drains a real queued job, delays the UI callback across recreation and checks one save, ten unfocused checks, one restart, retry, timeout and held launch. Save and profile flush stay on the game or station-pause thread. Focus handling and the foreground restart stay on the UI thread.

Finding 4. A failed purchase now compares the final cargo, shop stock and selected wallet with the original values. The rate-limited market.rollback.incomplete diagnostic records silent mismatches. If verification throws, market.rollback.unreadable records it. VLaunch simulates cargo insertion followed by an exception and a silent removal failure. The shop stays depleted while the gear remains in cargo, and the diagnostic fires without logging inventory details.

Finding 5. Every StationActivity, including generated subclasses, receives a scroll wrapper at toolbar construction. The wrapper stays attached across BUY, SELL and STORE even if stock or eligibility changes. Its creation no longer depends on finding an offer button. Non-station toolbars retain their original parent.
