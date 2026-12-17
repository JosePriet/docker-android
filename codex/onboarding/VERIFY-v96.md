# VERIFY v96 (40e3e14f..e2b3564b)

Verdict: PASS WITH FINDINGS. Review depth: owner picks, market, findings 1/2/6 and bilingual text were checked in source. The 542-line ModLaunch and ModLaunchArt were skimmed by grep, not read line by line. Nothing was run.

## 1. Owner picks
- Splash: ModLaunch.java:43-44 SPLASH=2000, skippable(ms>=1000). Emblem fallback in audit (section 1). OK.
- Offline offer: ModLaunch.java:19 OFFLINE_MS=6000. OK.
- "Continue without downloading" only on shortage: ModLaunch.java:91 insufficient(free,need) (free>=0 && free<need), :211-213 action("low"), re-checked at :282 and :291. OK.
- Packs applied immediately: NOT truly immediate. ModActivation uses the foreground restart behind the preload screen (audit, "Activation"). Brief allowed this fallback. Deferred and documented; needs phone check.
- Notices after title every launch: audit section 10 (ModNotice 46 lines). OK by audit; not traced in code.
- Covers: codex/onboarding/covers/index.json has 21 entries (11 3d, 10 2d), gates boot/owned/owned_s5. ModCovers.java:34-35 titan 3D requires stage>=5. OK.
- Warning text: ModBriefing.java:12-13 EN is exact per BRIEF2. Level ??? at :38. ES at :39-40. OK.
- Begin -> prelude -> warp, no map step: ModBriefing.java:10 and audit "8 and 9". The spec says the prelude is 12-15 s, and TIMES at :14 runs to 18000 ms. Audit says 13.5 s. See finding 5.
- Market: ModMarket.java:9-10 DAILY/WEEKLY both true. 10% daily at :28, 5% weekly at :28. Daily is faction-only via ModWeapons.factionShop (ModWeapons.java:218) and ModOffer.java:56. Weekly is alien-credit only, shop == getInappStation (ModOffer.java:44).

### ModMarket.due(4,true)==19 and due(5,true)==19
Correct. For weekly, quantity() is 5 at unit 4 and 4 at unit 5, so the lot base is 20 alien credits. due() = 20 - 20*5/100 = 19, exactly 5% off, with no rounding loss. A single 4-credit item would round to 0 or 25% off, which is why the lot trick is used. Items at units other than 4 or 5 never get a weekly offer: quantity()==0 and matches() returns false. This restricts the weekly pool a lot; see finding 6.

## 2. VERIFY-ecec5143 findings
- F1 Begin-card watchdog: FIXED. ModPrologue diff shows the ticket/watch watchdog: retry after 3 s, fall through after 6 s (elapsed >= (retried ? 6000 : 3000)). It is independent of physics per the audit. Only the diff was read, not run.
- F2 cardOwner: FIXED. It is now a ModBriefing reference. visible() is cardOwner != null and cleared on dismiss (`if (cardOwner == b) cardOwner = null`). Destroy handling is claimed by the audit; not traced.
- F6 ram: FIXED. ModTitanAI.java:282 DASH 1600 -> 3600. Travel is 1224 and contact is 675, which covers the 1750 standoff. VPrologue.java:35-36 asserts a stationary pilot is hit and a 750 lateral dodge clears. Caveat: this was only tested at ideal dt. Device check is still needed for dodging around cover.

## 3. Findings
1. nit, ModOffer.java:54/67: the day is computed from System.currentTimeMillis. Rolling the device clock lets the player pick which daily/weekly offer appears. The 10% / 5% discounts are small and resale is 25%, so there is no money loop. Optional fix: ignore it, or note it.
2. nit, ModOffer.java:96-100: `used` is set before validation. After a failed funds/cargo check (the Toast at :104), the dialog closes and the player reopens it, so there is no lock-up. No fix is needed. For cleanliness, reset `used` on failure.
3. risk (low), ModOffer.java:108-113: the stock is removed after the cargo add and wallet debit. A throw inside the removeObject/mission/achievement block is caught only for the listeners. The removeObject itself is unguarded, so a throw there leaves the goods and money applied without stock removed. That is not exploitable beyond one unit, since the dialog is single-use. Fix: remove the stock before addObject, or wrap it and roll back.
4. risk (low), ModUi.java:243-247: the bar is wrapped in a HorizontalScrollView only when the marketOffer tag exists, and the later global-layout listener assumes `bar` is a direct child of `root`. This was not traced; confirm on a phone that the StationActivity layout still positions the bar correctly.
5. nit, ModBriefing.java:14 vs audit: the prelude storyboard TIMES reach 18000 ms, the audit says 13.5 s, and BRIEF2 says 12-15 s. Reconcile the number (audit or TIMES).
6. nit, ModMarket.java:25-26: the weekly alien offer only exists for stackable gear priced exactly 4 or 5 alien credits. If ALL_INAPP has none, visible() returns null (ModOffer.java:50) and the weekly offer never shows silently. VLaunch should assert at least one candidate. Check that gear.size() > 0 on the real item set.
7. nit, ModBriefing.java:12: INSTRUCTION is a bare EN constant. Its ES is inline at :40. Fine; both languages exist.

## 4. Robustness
- Pack art missing: ModLaunch.java:78 catches OutOfMemoryError and falls back to the maker name. The audit says Missing S5/gun assets use an emblem. ModCovers has no installed-art fallback checked here ("Only installed assets are offered", audit). No null deref was found in the diffs skimmed.
- Threading: every `new Thread` in ModLaunch (lines 71,145,155,395,517) was seen next to a.runOnUiThread, so UI work is posted to the UI thread. This was grep-level only.
- Market money exploits: none found. Nothing mutates the shared enum Price, charging is single-wallet, the dialog is single-use, and stock is decremented.
- Save corruption: the audit says the profile marker is outside swapped files. Not traced.

## Fix round (0507e733..3cbddc88)
Verdict: PASS WITH FINDINGS (no blockers). Static review of the diffs; build and JVM tests were reported green.

Checked and fixed:
- ModOffer.settle (ModOffer.java:111-145): stock is removed first and verified by delta, then cargo is added and verified, then the wallet is debited and verified. Rejects qty<=0, charge<=0, stock<qty, balance<charge and stock==bag. The finally block undoes cargo, stock and credit by measured delta, including a throw after mutation. No double charge, no free goods, no negative stock or price found.
- ModUi.java:243-272: the listener's attached() checks host.getParent()==lroot and, when wrapped, lbar.getParent()==host. It unregisters itself when detached and removes the pending callback first. The bringToFront at ModUi.java:273 targets the HorizontalScrollView host. No NPE or leak path found.
- Prelude is 13.5 s (ModBriefing.java:16, in the owner's 12-15 s range). Recovery is separate at 22 s. audits/v96-launch-flow-changes.md lines 11, 61 and 77 match the code, and VLaunch.java:129-134 tests both.
- Weekly offer (ModOffer.weeklyPick, ModMarket.quantity): the lot is 20/gcd(20,unit), so base is a multiple of 20 and 5% is exact. It picks the nearest-distance stocked gear and rotates by period. Daily is unchanged at 10% (ModMarket.due).
- Preload art (ModLaunch.java:399-411, ModCovers.loading): a null item or a null render falls back to art(scene.art) and then the formation art. UI work is posted via runOnUiThread and guarded by live(id).
- EN and ES: all new tr() strings have both languages.

Findings:
1. risk, ModActivation.java:~73 and ModLaunch.java:376: when the panel has no window focus, done() calls panel.apply(). That sets activating=true and re-arms animate(500,"activate"), so a save plus pref commit runs every 500 ms until focus returns. deliver() skips apply() while activating is true, so it cannot unblock this. Fix: wait for focus without re-saving. Cache the "saved" result and only call restart() once focused, or have the focus callback call restart() directly.
2. risk, ModGameQueue.Reply.canDeliver (ModGameQueue.java:19-23) with ModActivation.activate:~66: if the Activity is changing configuration when the save completes, done() is dropped. The save is not lost, but no restart happens on that pass. Recovery relies on deliver() running again on the new Activity, and that works only while pending stays true. pending is cleared only inside restart(). This is fine in practice, but the path is untested. Fix: add a VLaunch case for recreate-during-save, or have deliver() also handle the non-owner panel.
3. nit, ModLaunch.java:370-373: failedActivation() calls reset() but leaves activating=true. A later deliver() then skips apply(); the Retry button still works. Fix: set activating=false in failedActivation().
4. nit, ModOffer.settle: the rollback calls stock.forceAddObject only if bag.getQuantityOf(type)==held. If bag.removeObject silently fails, the stock is not restored. This needs two failures in a row, so it is very unlikely. Fix: log the unrestored state in the rollback.
5. nit, ModUi.java:243: the scroll wrapper is created only when a market offer exists at first toolbar creation. If the offer appears on a later screen refresh, the bar stays unwrapped. This predates the round. Fix: always wrap, or rewrap in update().
6. nit, ModActivation.java:51-80: the save runs on the game or station-pause thread, so the prefs commit() is off the UI thread, which is fine. restart(), startActivity and System.exit run on the UI thread from done(). No wrong-thread UI work found.

## Fix round 3 (9853a27a..2b1c4f3a)
Verdict: PASS WITH FINDINGS (no blockers). Static review of the diffs; build and JVM tests reported green, not re-run.

Fixed, with evidence:
- Focus-loss re-arm loop: ModActivation.Handoff (ModActivation.java:14-50) is a process-wide state machine. done() sets saved and calls changed() -> activate(); advance() returns WAIT while unfocused (line 24) and never re-saves once saved (line 29). The only restart trigger on regaining focus is ModLaunch.onWindowFocusChanged (ModLaunch.java:373-380), which posts activate() and is gated on activationPage==page. apply() no longer runs from done(), so no 500 ms loop and no repeated save or commit. restarting/saving guards stop a double restart or double save.
- done() dropped during recreation: Handoff passes a null Activity (ModActivation.java:22), and ModGameQueue.Reply.canDeliver returns true for null (ModGameQueue.java:19-20), so the result is no longer dropped. Handoff is static, so a new Activity's panel picks up saved=true and goes straight to RESTART, without a second save or pack apply. activate() also returns while isChangingConfigurations() (line 60), and deliver() (line 59-64) only reuses a panel bound to the same Activity.
- Nits: activating and activationPage are reset in failedActivation (ModLaunch.java:383-384); Retry now uses its own key, "retryActivation" -> apply() (ModLaunch.java:296). The rollback check logs incomplete state (ModOffer.java:143-151). The toolbar wrapper is now created for every StationActivity (ModUi.java:176,245).

Findings:
1. risk (low), ModActivation.java:41: restartFailed() clears restarting but leaves saved=true. After a failed restart() the player can keep playing, and a later Retry or deliver() skips the save, so progress made since the first save is not flushed before the process restarts. Fix: set saved=false in restartFailed().
2. nit, ModActivation.java:44-47 and 73: a result that arrives with no live panel (failed=true) is shown on the next panel's first activate() as an immediate failure, without a retry of the save. This is acceptable and Retry works. Optionally clear failed in track().
3. nit, VLaunch: the new tests were not run here. Confirm they cover save-done-while-unfocused (exactly one save, then one restart on focus) and recreate-during-save (no second save).
4. nit, ModOffer.java:143-151: the incomplete rollback is only logged and the state is not repaired. This is the intended safe default (no duplicate goods), so no change is needed.

No threading problem found: the Handoff state is mutated on the main thread (done() is dispatched by ModGameQueue via the UI handler); the save runs on the game or pause thread and uses the application Context, not the Activity, so there is no Activity leak.

Claude triage of fix round 3: the restartFailed()/saved finding is by design. The retry happens while the game is held behind the preload screen, so no gameplay progress exists after the completed save; VLaunch asserts "restart retry reuses completed save". Setting saved=false fails that test. Accepted, no change. check.sh PASS at 2b1c4f3a (v57 test APK sha256 cb52f8f2...5f98).
