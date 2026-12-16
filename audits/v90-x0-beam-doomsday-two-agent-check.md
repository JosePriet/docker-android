# v90 X-0 beam + doomsday destroys everything: two-agent check (2026-12-16)

Scope: commit 99255963 (src/java, i18n, VDoom test). Big code change, so verifier + cross-check (Sonnet, low effort).

## Verifier
No crash or force-kill bugs. Confirmed: drawn cone = hit test (same beamHalfAt/growLen/inLance); Leviathan/Throne bands unchanged; % caps
untouched; finish() only after a landed hit and never on the player, ally, co-op stand-in or invincible ships; breakable() classes right;
doomShot created before use; Leviathan string {0}-{8} = 9 fill args, ES key = EN string; doomTest gated by a /data/local/tmp file.
Risks raised: (1) guest X-0 sends a constant band to the host; (2) guest lances do not break rocks on the host; (3) breakable() accepts any
non-invincible Asteroid/Mine (incl. a disabled ReprogramableMine); (4) nit: rock fragments spawned mid-tick are hit next tick.

## Cross-check
1 refuted: damageTick only calls ModLan.sendDoom when k != DEV, so the X-0 lance never goes over the network.
2 confirmed as a gap, not a regression (guestDoomTick hits enemies only; the co-op doomsday relay is the off-by-default BH04 prototype).
3 confirmed, low: destroying a defused mine is harmless; kept.
4 no overflow: float lethal(); float-to-int saturates for addDamageMadeByPlayer, Achievement adds into a long (damage achievements finish
sooner: nit); Reaver lifesteal bounded by shield + life.
5 no re-entrancy issue: loops run over a private copy; onDestroyed only queues level removals / removes from ModWreck.live.
6 risk: finish() does not skip isMissionObjective. Resolution: enemy mission objectives in enemyCache are kill targets (bounties, finale
ships), which the doomsday should destroy; protect/escort objectives are civil ships, not in enemyCache, so the lance never touches them.
Kept as is.

Result: no code changes required.
