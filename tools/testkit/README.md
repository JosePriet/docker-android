# SC test tools (dev only)

The in-game parts run only on the test profile (10 taps on the "Killed by the dev" achievement, LOGIN), never on a normal
save and never in co-op. The classes are compiled into the APK like the rest of test mode.

| Tool | Where |
|---|---|
| Battle test and test range, from adb | `sc_battle.sh`, in game `ModTestKit`, `ModTestRange`, `ModTestSpeed` |
| Damage meter overlay | `ModTestKit` |
| Crash-safe queue | `queue.py` |

## Commands
```
sc_battle.sh boss  [class] <faction|index> <level> [timeout_s] [speed]   exit 0 win, 1 not won, 2 no result
sc_battle.sh dummy [class] <faction|index> <level>                       target that never dies
sc_battle.sh cmd "reset | meter on|off | speed <1-4> | dump | clear"
queue.py battles.txt [--retry-failed] [--timeout SEC]                    one command per line; rerun resumes
```
Classes: frigate destroyer cruiser battlecruiser battleship capital titan; none = the faction's flagship.
A flagship dummy shoots back; the same ship as class `titan` stays calm, like every class dummy.
Factions: spartan reaver kretari varn ironclad helion warden (0-6).
Commands go in through `/data/local/tmp/corsair_testkit`; answers come back in logcat, tag `ModTestKit`. No root needed.

## Reading the numbers
- `hull` = hull damage by the player and their drones, all sources, no overkill. `shield` = absorbed by enemy shields.
  DPS = both. `taken` = incoming to the player before its own shield.
- `maxDoomPct` = biggest share of the target's hull one capped doomsday took (the 7/10/15% caps). `oneShots` = hits that
  would have killed a dummy at full hull. With a target up only the target counts, otherwise everything the player hits.
- `seconds` is game time, `speed` the speed really reached: one step never exceeds the game's own 100 ms, so a slow device
  gets less than asked.
- **Balance numbers: speed 1 only.** Shield recharge and some cooldowns run on the wall clock and do not speed up.
- Spartan, Varn, Ironclad, Helion and Warden class targets (and Reaver cruiser / capital) are police hulls, the only class
  by class ships the game has for them: elite, 25% less damage taken, no faction counters. Compare like with like.

## Checks
`VTestKit` (JVM, part of `scripts/check.sh`); emulator: `.github/workflows/testkit.yml` + `tests/testkit/run.sh`, runs on a
push that changes `tests/testkit/**`.
