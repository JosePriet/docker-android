# SC test tools (dev only, feature freeze safe)

Iron Saga-style test tools for Space Corsair. In-game parts run only on the test profile
(`ModTestMode.on`: 10 taps on the "Cheater" achievement, LOGIN); on a normal save they do nothing.

| Tool | Where | State |
|---|---|---|
| Crash-safe test queue | `tools/testkit/queue.py` | done, tested locally |
| Damage meter overlay | `ModTestKit` (hook end of `ModLive.hit`, tick in `Mod.tick`) | built, `check.sh` PASS, needs emulator run |
| Test range (immortal dummy) | `ModTestKit` `dummy <faction> <lvl>` | built, needs emulator run |
| Fast battle test | `ModTestKit` `boss <faction> <lvl>` + `tools/testkit/sc_battle.sh` | built, needs emulator run |

## Commands
Written to `/sdcard/Android/data/fr.testudo.spacecorsair/files/testkit/cmd` (one per line; read every 0.5 s, then deleted):
- `meter on|off`: overlay top left: DPS (5 s window), average, peak, dealt, taken, hits, biggest hit as % of target
  max hull (doomsday cap check), target hull %, share per weapon family.
- `dummy <faction key|index> <level> [distance]`: faction flagship next to the player, hull refilled at 5% (never dies).
- `boss <faction key|index> <level> [distance]`: flagship boss fight; `result.json` written on win / loss / timeout.
- `timeout <s>` (default 180), `reset`, `dump` (write current numbers), `clear` (drop the dummy).

Results: `testkit/result.json` in the same dir, also logcat tag `ModTestKit`.

## Batch example
```
# battles.txt
bash tools/testkit/sc_battle.sh boss 0 30 120
bash tools/testkit/sc_battle.sh boss 1 30 120
python3 tools/testkit/queue.py battles.txt   # rerun after a crash: resumes at the first unfinished fight
```

## Not done
- No time acceleration (game speed-up for faster fights).
- Spawns faction flagships only (ModCapitals.spawnBoss); other hull classes as targets need a spawn helper.
- Not run on an emulator yet.
