# v81 · P2 audio · danger cues always heard, per-cue load isolation

Base `sc-mod-workspace` 629936b5. Review item "Test a new audio priority mix and isolate load errors per cue" (gpt-results/30-game-review/REVIEW.md, P2). Written by Claude; Astra review pending.

## What changed (`ModSound.java`)

- `priority(name)`: SoundPool priority per cue. `hull_alarm`, `elite_siren` = 3; `shield_down`, `hull_breach`, `warp_in`, `flagship_horn`, `doom_charge`, `lev_doom_charge`, `mission_fail` = 2; everything else 1; the engine rumble loop stays 0. With all 8 streams busy, SoundPool stops the lowest-priority (oldest) stream for a new sound and drops a new sound that every playing stream outranks, so weapon spam can no longer cut or block the alarm and siren.
- Loading: each cue loads inside its own try/catch. A broken pack copy, missing asset or failed `SoundPool.load` now skips that cue only (logged as `sfx` dev event); before, one exception released the whole pool and every mod sound went silent. A cue whose load id is 0 is no longer registered.

## Checks

`bash scripts/check.sh 60` with the production key: PASS (all JVM markers, signed APK). VElite adds the priority checks: siren/alarm 3, warnings 2, weapons 1, every name in `ModSound.NAMES` in range.

Not testable on the JVM: real SoundPool eviction and audibility under sustained fire. Phone test: hold fire with a heavy weapon while the hull alarm triggers, and while an elite pursuit starts.
