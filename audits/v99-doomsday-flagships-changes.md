# v99: doomsdays reach flagships and police titans (2026-12-25)

- `ModTitan.damageTick` and `guestDoomTick`: the target list also gets `ModCapitals.hostilesInto` (hostile faction flagships, police titans).
  `Mod.enemiesInto` lists only `Ennemis`; these ships are `GuardianCivilShip`, so the owner's caps (2026-11-03: 7 / 10% of a titan,
  10 / 15% of a flagship per shot) never ran for them. Found with the dev test kit (PR 102): Furnace Nova on an overlapping SRS Aegis = 0.
- Neutral flagships stay out: a shot past one starts no war. So do flagships busy fighting pirates (same rule as the missiles).
- Full cap per shot (owner 2026-12-25 "yeah, fix it"): the cap was split over 22 ticks for every doomsday, but only the Leviathan sequence
  fires 22. Now `ModTitan.shotTicks` counts the real ones: Leviathan 22 (unchanged), other titans' lance 20, Furnace Nova 14, X-0 15.
  A target hit by the whole shot now loses the full cap: nova 6.4% -> 10% of a flagship or capital, other lances 9.1% -> 10%, X-0 6.8% -> 10%
  (titans: up to 7%). Same for bosses and for a co-op guest's shots. The cap percentages themselves are unchanged.
- `tests/testkit/run.sh` now requires the nova to take 10% of a flagship and of a capital; `testkit.yml` also runs on this branch, one queue per branch.
- The testkit run fires the nova before the turret test, taps until it goes off, leaves the station after an accidental docking, and counts
  the nova's damage for "meter counts player damage" (a turret miss is now a warning).
- Checked by `VDoom` (JVM) and the testkit emulator workflow (run 51816238011, all pass): Furnace Nova takes 88,000 of a flagship's 880,000 hull.
  The lance numbers are from the JVM check only.
