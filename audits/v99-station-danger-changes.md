# v99: station settings by sector danger (2026-12-29)

Owner approval: plan card answered "Approve, players' ships only", 2026-12-29 01:37 UTC. Follows `v99-doomsday-targets-changes.md` and
replaces its station rows. Code: `ModStationGuns`, `ModDoom`, `ModTitan`, `ModLive`, `ModLanCheck`, `ModShips`.

- Turret damage x1 at sector level cap 3 or lower, rising evenly to x2 at 40, on every target.
- Players' ships resist station turrets by class: damage x 100 / (100 + rating), no cap. Ratings: frigate 25, destroyer 50, cruiser 100,
  battlecruiser 150, battleship 250, capital 400, titan 600, industrial 100. The co-op guest gets it on the host, by its declared ship.
  Artillery splash and Kre'tari acid from station shots are resisted too (found by the review subagent; they skip the normal hit path).
  Enemies, flagships and drones take full turret damage.
- Doomsdays do nothing to a normal station unless the player is wanted in the sector (`ModPolice.heat() > 0`, the condition that makes its
  turrets fire at the player). Read on the first damage tick of a shot, holds until the shot ends. Mission pirate stations: unchanged.
- A full shot takes 15% of a station's hull at level cap 3 or lower, falling evenly to 7.5% at 40.
- Repairs start 3 minutes after the last hit and take up to 5 minutes. Turrets return at 100% hull. Bar unchanged.

Checked: `scripts/check.sh 57` with new `VDoom` cases. Not run in the emulator. No in-game text shows the resistance.
