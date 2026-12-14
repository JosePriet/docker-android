# v76 FX batch 2 verify (047982ed) - verifier 1
Verdict: no gameplay change found; no blocker. Source read only, nothing built or run.
(1) Gameplay: CLEAN. Read-only accessors only (ModHelion.veiledAny, ModIronclad.armourFrac, ModV34.shieldFrac use get on maps; no put). Loot/wreck positions only read (varn).
 hit/fired/drain only write the S state map. Seam colour swap (ModShipFx) is visual.
(2) Exceptions / NPE
- ModFactionFx.java:131 MEDIUM-LOW: `ObjectRegistry.INSTANCE.game.mapMode` and `ModVfx.quality()` sit before the try at :134, and
  ModLive.living (2 call sites) has no try around over(). A null game would throw into the frame. Move them inside the try.
- ModFactionFx.java:103-111, 114, 120 (called unguarded from ModLive.hit, ModLive.fired, ModReaver.steal) LOW: null-checked and cheap,
  but no try/catch. They are on the combat path, so wrap the bodies in try { } catch (Throwable) {}. A throw here would skip the code after onHit(target) in ModLive.hit.
- :435 varn(): `game.currentLevel.elements` NPE if the level is null (loading / level change). Caught by the :154 catch, so no escape, but it is
  silent and repeats each frame. Add an explicit null check.
- :305/:361 ModScars.anchors(d.myTexture) with a null texture: depends on ModArt.interior(null). Caught; Helion A / Ironclad B then abort their remaining steps.
- Thread note, :69 LOW: static tv/tv2 are shared by hit() (:108, game-update side?) and the draw path. If update and GL run on different threads, a spall or
  wound position can be clobbered for one frame (visual only). Use a local Vector2 in hit().
(3) Logic vs changes file
- :139 heal detection MEDIUM-LOW: any life increase (>0.05% max) counts, including passive regen, so Kretari "bone knit" can re-fire every 1.5 s
  (1.0 s of every 1.5 s lit). It is also computed from s.hx/s.hy even if the ship was never hit (draws at hull centre, hx=hy=0).
  Gate it on s.hitAt being recent and require a larger step or an actual heal event.
- Pooled ships (:82 refreshes only fac): s.life, hitAt, hx/hy, shield, shifted, veiled are not reset when faction changes or the ship respawns.
  A respawn at full life triggers a false heal flash. Reaver "wound weeps" (:242) can show for up to 60 s at the previous ship's hit point. Reset S when fac changes.
  Shift/unveil edge state (:291, :319) starts false and is only updated while drawn (Large for veil), so a first-seen shifted ship fires a phase shed. Cosmetic.
- :343 spall throttle OK: hits arriving within 250 ms of a spall, or after the 200 ms window, are dropped. Intended (at most one per 250 ms).
- band() :162 UV maths OK: v0..v1 clamped, centre offset ((v0+v1)/2-0.5)*w, height w*(v1-v0), nose = negative local y, matches varn's maw -w*0.42.
  It assumes a square w x w layer, same as the existing glow layers. chase() OK (-1 while resting, travel -0.1..1.1).
- pin() :401 OK. Left=red / right=blue alternating at 400 ms; CCEF double pulse 0-90 and 200-290 ms; hit double-pulse 80/80 over 320 ms on the side hs=sign(hx).
  Police/CCEF get pinlights only (switch :150). Drones excluded at :85.
- Low quality: over() returns at :131, so adds nothing. Large gating: large() uses cls>=3 || capital, plus ModVfx.largeOk(). Confirm cls 3 == Battleship in ModWreck.sizeClass.
(4) Per-frame cost
- :142 `art + "_glow_l"` allocates a String every frame for every drawn ship, even for factions that never use it (police, Warden, Ironclad, Varn). LOW-MEDIUM.
  Compute it lazily or cache it in NAMES (ModLive already has a derived-name cache).
- st(e) goes through a synchronized WeakHashMap each frame per ship. Fine. ModArt.ready(gl) is a hash lookup per frame per ship. Fine.
- varn() :435 scans the entire level element list every 160 ms per on-screen Large Varn (early exit at 2 hits, but a scan with few matches is O(n)).
  Acceptable. Consider sharing one scan between Varns per frame if several are on screen.
