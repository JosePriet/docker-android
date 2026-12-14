# v75 FX batch 1 verify-1 (commit 57748064, Sonnet 5.5, read-only)
Verdict: no gameplay change found; 2 logic issues (medium), rest low.

(1) Gameplay values: none. All new code only reads Element fields and queues sprites. ModShield.dent/impact(share) only change drawn width; ModLive.hit passes `out/capacity` as an argument only; ModScars burns() only gates decal draws. PASS.

(2) Exceptions into the frame:
- OK: ModShipFx.hitAt (ModScars.java:115) is inside damage()'s try/catch Throwable. ModShipFx.shot (ModVfx.java:535) inside spawned()'s try. ModShipFx.npcHit (ModLive.java ~655) inside hit()'s try. drawSeams (ModScars.java:314) inside draw()'s try. over() has its own catch. engine() has its own catch. npcShield has its own catch.
- LOW ModShipFx.java:184-200 steer(): try/finally with no catch, called from ModLive.damage (ModLive.java:493) with no visible wrapper. Risk is small (ModFx.strip, ModArt.ready) but breaks the "every effect wrapped" rule. Add catch Throwable.
- LOW ModShipFx.java:318-343 drawSeams: same (finally only); covered by the ModScars.draw try today, but not self-wrapped.
- LOW ModLive.java:444 emergency(): unwrapped, pure math on hp/t, safe.
- LOW ModShipFx.java:63 npcHit: t.position null not checked (guarded by outer try, fine).

(3) Logic vs intent:
- MEDIUM ModShield.java:329-343 + 178: the sequential break draws only when `frac<=0 && !rebooting`. updateStep starts the reboot (rebootLeft=REBOOT_MS) on the same frame the charge hits 0 whenever used<allowed (the normal case), so the break wave is skipped and the old reboot relight shows instead. The wave only appears when no reboot remains (slow/damaged state) or via the emulator test flag path ... that also reboots. Owner expects the break on every collapse; draw the wave during the first BREAK_MS+160 of the reboot (e.g. gate on now-fizzleAt) before the relight takes over.
- MEDIUM ModShipFx.java:127-137 speedStep: when boosters switch off, the ship is still coasting above the old cap; the `!boost` branch then does `if (v>cap) cap=v`, so cap is inflated to the boosted speed. Result: overCap() goes false and the next sector's pop needs v > 1.08x the boosted speed, so the ring never fires again (and the steady ring ends the moment boost stops). Fix: only learn cap while v is not decelerating from boost (e.g. skip learning for ~1-2 s after boost, or never raise cap in a frame where v < lastV), and keep cap across onLevel (it does; resetEngine only on spec change). VFx1 test probably does not cover boost-off coasting.
- LOW ModShield.java:244 impact(): only called when currentValue>0 AFTER the hit (ModLive.java ~649). The killing hit leaves currentValue 0, so breakDeg is the previous impact, not the last one; with no earlier impact it is 0 deg (static init). Intent says "last impact point". Set breakDeg unconditionally in ModLive.hit for the player.
- LOW ModShipFx.java:376-379 shot(): when best>=0, bd>=900 and no free slot, old may equal best: then i==best, heat from a different muzzle is carried over (dt=age). Rare, cosmetic.
- LOW ModShipFx.java:401 over(): heat decay uses age since last shot but stored heat is never decayed; stamp wraps at 1e6 ms (16.7 min), so a stale mount with heat could glow briefly after wrap. Cosmetic.
- OK: breakAt (0 at impact, 650 ms at opposite, symmetric both sides); seamsOf (pure, dedup, capped 6, first variant fills quota so later variants unused, acceptable); npcShield break/ripple time math; ModFx.local/hitAt rotation signs are inverse and consistent; barrel mount match radius 30 units, 4 mounts, CONT_MS 450 as stated.
- NOTE ModShipFx.java:7 header says Low = nothing but the quality gate: on() false at Low skips all new glows incl. fault light; emergency tint stays (ModLive.java:444 not gated by quality), matching the changes file. shards() gated High + largeOk + cls>=3 as stated.

(4) Performance:
- LOW ModShipFx.java:214-217 emergency() allocates float[4] per hull per frame below 25% hp; seamRgb (310-315) allocates float[3] per frame for non-heat families. Use static arrays.
- OK: WeakHashMaps keyed by Element (SH, TURN, HIT, HEAT) are bounded; SEAMS is a HashMap keyed by wreck art name (bounded by hull count). No per-frame allocation in engine/steer/over beyond the above. Shards: 3 particles per segment once per break, High only.
- LOW ModShipFx.java:87 npcShield: break draws up to 12 sprites for 850 ms per broken NPC shield; fine.
