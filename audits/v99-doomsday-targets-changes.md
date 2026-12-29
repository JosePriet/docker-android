# v99: doomsdays hit everything except allies (2026-12-28)

Owner rules of 2026-12-28 (19:02, 19:07, 19:10 and 19:14 UTC). They replace the target list of `v99-doomsday-flagships-changes.md`
(neutral flagships and flagships fighting pirates are no longer spared). Code: new `ModDoom`; `ModTitan`, `ModStationGuns`, `ModTitanAI`.

| Target, one full shot | Damage |
|---|---|
| Enemy ships and turrets, also retracted rocket turrets | destroyed; titans, capitals, bosses: their cap, unchanged |
| Hostile flagships, police titans | their cap, unchanged |
| Civilians, police patrols, faction escorts fighting the player | destroyed |
| The same ships when not fighting the player, or fleeing | 15% of the hull |
| Flagships not hostile to the player | 15% of the cap: 1.5%, Leviathan 2.25% |
| Burrowed enemies, mission pirate stations | 15% |
| Normal stations | 15%, never below 10% hull |
| Asteroids, mines, solid wrecks | destroyed, unchanged |
| Co-op guest outside PvP, drones on the player's side | none |
| Portals, loot, astronauts | none |

- The status is read on the first damage tick of a shot and holds until the shot ends.
- First shot on a non-hostile ship: no anger, wanted level or standing loss, unless it destroys the ship. From the second shot, as with guns.
- CCEF ships on a zone sweep (they hunt criminals, not the player) count as non-hostile until provoked; found by the review subagent.
- Capped damage now counts as damage by the player on civil ships: flagship anger, the 25 standing loss, pursuit, 2,000,000 reward.
- The Spartan flagship's dome no longer stops a doomsday. Ships warping out stay untouchable.
- Station hull: doomsdays only, repaired at 20% a minute, bar above a damaged station (green, red while disabled). At 10% the
  station is disabled: turrets off until the hull is whole. Shops stay open. Leaving the sector restores it. Not synced in co-op.
- Co-op guest relay (still off): same rules, and it now breaks rocks, mines and wrecks on the host.

Waiting for the owner, not in this change: turret strength and doomsday resistance by sector level cap, a delay before repairs start,
and when a disabled station's turrets come back.

Checked: `VDoom` (JVM) and the testkit emulator run 52394599500 (all pass): Furnace Nova takes 10% of a hostile flagship (88,000 of
880,000), 1.5% of the same ship when not hostile (13,200), 10% of a capital, and destroys a frigate. Civilians, patrols, stations, their
bar and co-op were not run in the emulator.
