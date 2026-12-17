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
