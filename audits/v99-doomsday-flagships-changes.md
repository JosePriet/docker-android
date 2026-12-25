# v99: doomsdays reach flagships and police titans (2026-12-25)

- `ModTitan.damageTick` and `guestDoomTick`: the target list also gets `ModCapitals.hostilesInto` (hostile faction flagships, police titans).
  `Mod.enemiesInto` lists only `Ennemis`; these ships are `GuardianCivilShip`, so the owner's caps (2026-11-03: 7 / 10% of a titan,
  10 / 15% of a flagship per shot) never ran for them. Found with the dev test kit (PR 102): Furnace Nova on an overlapping SRS Aegis = 0.
- Neutral flagships stay out: a shot past one starts no war.
- No value changed. Checked by `VDoom` (JVM). Not yet seen in the running game.
