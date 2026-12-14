# v76 FX batch 2 two-agent check (047982ed, fixes 513d82c2)
Roles: verifier 1 reviewed 047982ed (audits/v76-fx-batch2-verify-1.md); this cross-checker confirmed its fixes and re-read the batch 2 diff independently. Source read only, nothing built or run.
Verdict: PASS. No gameplay value change, no uncaught exception on draw or combat paths, ModFx.cosmetic always restored. Two LOW leftovers, no blocker.
(a) Verify-1 findings
- ModFactionFx.java:146-149 quality()/mapMode before try: FIXED (moved inside the try at :148; cosmetic set only after the early return).
- :103-141 hit/fired/drain unguarded on the combat path: FIXED (each has its own catch Throwable; call sites ModLive.hit and ModReaver.steal are covered).
- varn() null level: FIXED (:462 checks currentLevel and elements).
- Heal detection (:158): FIXED (life rising, hp < 0.98, within 20 s of a hit, once per 4 s). No longer fires on passive regen or at hull centre.
- Pooled respawn state (:153-154): FIXED for a faction change (fresh S). For same-faction respawn, hitAt/hx/hy persist: LOW, stale Reaver wound light for up to 60 s is possible. Rightly left as cosmetic.
- First-seen shifted/veiled edges (:318, :346): FIXED via s.seen (set after the switch for Kretari/Helion, so it only arms from the second drawn frame).
- tv/tv2 sharing: FIXED (hit() uses its own hv).
- "_glow_l" string per frame: FIXED (GLOW cache, built only for factions that use it).
- ModScars.anchors null texture: left, caught by the catch (cosmetic abort). Acceptable.
- varn() scan every 160 ms: left, acceptable. cls 3 = Battleship was not re-checked: LOW, unverified.
(b) Independent read
- Gameplay: CLEAN. veiledAny, armourFrac and shieldFrac are get-only on maps (ModHelion:296, ModIronclad:929, ModV34:587). The three added call sites (ModLive:370, :389, :402, :650 and ModReaver:276) only call ModFactionFx and discard the result.
- cosmetic flag: over() saves was at :146, sets true at :149 inside the try, and restores in finally (:176) on every path including the early return and exceptions. OK.
- LOW :153 ST.put(e, n) inside a faction re-read: n.facAt copied, so the 3 s recheck still holds. Maths unchanged from verify-1's check (band UV, pin timing). No new maths errors found.
- LOW: the new GLOW HashMap (:180) is unsynchronised. It is only touched on the draw thread via over(), the same as before; if a second GL thread ever draws, use a ConcurrentHashMap. Not an issue today.
