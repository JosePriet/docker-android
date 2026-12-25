# SC test tools (dev only, feature freeze safe)

Iron Saga-style test tools for Space Corsair. None of this ships in the release APK.

1. **Crash-safe test queue** - `queue.py` (DONE). Journals each job to `<queue>.state`; rerun resumes.
2. **Fast in-engine battle test** - TODO: ModTestMode hook that spawns a chosen hull vs a chosen enemy
   wave in a fixed arena, sim at 4x, writes result JSON to files/testkit/. Drive via adb intent extra.
3. **Test range + damage meter** - TODO: static target dummies (frigate..titan HP), overlay with DPS,
   total dmg, per-weapon breakdown, doomsday cap % check. Gated behind test mode (10 taps on Cheater).
