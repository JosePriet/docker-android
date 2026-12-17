# v95 · Playable prologue

Base `sc-mod-workspace` at c2ca372e. Java source and JVM test only. No hook, APK, save-format, pack or campaign balance change.

## Diagnosis and tuning

* `ModCapitals.spawnBoss` sets a hostile Guardian chasing the player. Its ordinary thrust is 0.05 × 0.9. The anchor seeds patrol points. `ModBal.holdRange` returns for c.boss, so its 2,000 units/s screen correction cannot cause this pull. The initial offset (2800,1120) is about 3,016 units.
* The Reaver branch in `ModTitanAI.run` adds 0.006 × ms to player velocity towards the boss for 2 s (up to 12 velocity units before drag). At <2,600 units Furnace Ram rewrites heading every tick, 9 units/10 ms for 2.6 s, about 2,340 units. Enrage could trigger another charge. The overlapping flak battery fires per mount at 220 ms nominal reload inside 2,400. The blood-drain tether is visual.
* Only the scripted boss gets independent damped cruise velocity, 110 units/s max toward the player, braking around 1,750, backing off at up to 65. Harpoon lasts 650 ms every 14 s, up to 0.52 velocity units. It cannot start during a charge or in the last 2 s before one. The first ram still needs 7 s and range. The red lane locks heading for 1.5 s before a 1.6 s dash at 340 units/s, then cruise builds up again. Starts are ≥20 s apart even on enrage. No position snapping. The 675-unit contact radius and burning trail remain.
* `ModPrologue.hullHit` uses the existing Element.applyDamage entry in `ModResolute.enemyDamage` after player shields. A single hit cannot kill the boss between frame floor checks. For the Corvette, a full 5% hull burst allowance replenishes at 0.95% of max hull per unpaused second, capped at 5%. Hits spend it, misses never heal. This is a tuning choice to bound overlapping damage. With the observed 46,252 hull, about 2,313 burst and 439/s sustained. Continuous saturation through this path reaches 10% after (90−5)/0.95 ≈ 89.47 s. Evasion buys time. Direct life writes outside this hook would escape that model. The 12% boss floor, 10% loss, 4% synchronous player guard, 120 s clock and six-second ending stay in place.

## Entry and restart

`ModIntro` holds game time, flight touches and stock tutorial dialogs while pending. TutorialMissionEngine.restoreState resets SHOW_HELP. `ModUpdate` gives the automatic manifest check up to 4 s before the warning may take focus. An open offer/panel or accepted job still blocks it, even if Close hides the panel mid-transfer. A late result stays in Updates once the warning owns the screen. Later, offline or a dismissed failure permit play. A successful pack install still requires the existing restart to activate. Close without restarting uses the current art. This patch does not implement the proposed boot flow.

Main clears firstStart before the updater can request a restart. A new modqol boolean, v95_prologue_waiting, carries that pending entry through a relaunch. Begin arms the existing game-thread swap. DONE and marker removal share a commit before the pristine backup. Replay has no new persistent marker. The native EN/ES card requires Begin / Comenzar. The existing save block, restore and restart remain authoritative.

## Checks and review

Compiled all mod sources and VPrologue, V60U, VDoom and VReav against the repo jars and stubs with the JDK 21 compiler module, -source 8 -target 8 (no ct.sym for --release 8 here). All four printed VALUES-OK under -Xverify:all from work/dtest with the compiled classes first. VPrologue measured 539–544 units and 89.48–89.60 s at 10/16/33/100 ms. It also checks standoff, side dodge, waiting input/time, thresholds and capped refill. Run VPrologue explicitly alongside the build suite. These are deterministic bounds, not measured player survival.

Still to verify with signed build and device

1. Clean EN/ES installs online and offline. Try Later, Close during transfer, retry and Restart now. Background and resume before Begin. Verify one card, no tutorial speech or countdown underneath, then one L25 Corvette vs L40 Bloodforge. Check the first tutorial instruction after loss and the original pilot after hidden replay.
2. Existing emulator flag corsair_nodialog auto-accepts the card after updates and enables ModTest prologue elapsed/ending logs. Omit it to inspect the card. corsair_noprologue still skips. Compare stationary, circling and lateral dodges over five runs each. Record hull at 30/60/90 s, loss time and reason. Target median ≥90 s for ordinary play, time-out possible when kiting. Check locked lane, contact, enrage and no extra ram.
3. Check an ordinary Pirate Bay flagship, police titan, co-op duel and existing pilot. Run the signed check.sh separately. No emulator, signing key or phone used here.
