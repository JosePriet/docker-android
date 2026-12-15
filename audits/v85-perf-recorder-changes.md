# v85 performance recorder (review card p1-perf)

Owner triage 2026-12-15, Astra game review card p1-perf: "run a long battle test on a low-end phone; log frame-time percentiles, stalls, peak memory, GL errors and dropped effects at 0, 10 and 20 CCEF clears, and again after backgrounding; find out whether a 30 FPS floor holds".

The test itself needs a phone. This change adds the measuring tool so the run produces numbers.

## Change
- New `ModPerf` (off for players). On in test mode (10 taps on "Cheater") or with `/data/local/tmp/corsair_perf` on the emulator.
  - `ModVfx.watch` feeds each frame's wall time into a 1-ms histogram (galaxy map and the slow-frame dialog excluded).
  - Java heap and native heap peaks sampled once a second; GL errors read once a second on the GL thread (`ModArt.frameEnd`).
  - Every 5 min of flight, and before any gap over 1 s (pause, loading, backgrounding), one line: `PERF <why>: min, frames, p50 / p90 / p99 / max ms, over 33 ms %, stalls (>100 ms), heap MB, native MB, GL errors, FX drops cap+soft, CCEF clears, quality`.
  - Logcat tag `ModPerf`; in test mode also an Inbox note (the test profile's inbox), readable on the phone without a cable.
- Cost when off: one cached switch check every 5 s.

## Phone run (for the phone test)
1. Test mode on. Quality as shipped (High), then repeat on Low.
2. Fly a CCEF sector at 0 clears for 10+ min of fighting; then at 10 and 20 clears. Clears only come from real hunts (no phone switch sets them); on the emulator, `corsair_ccef` + `corsair_ccef_kill` run hunts quickly.
3. Background the app 1 min, return, fight 5 more min.
4. Read the PERF lines in the Inbox. Pass = p90 at or under 33 ms (30 FPS) and few stalls per 5 min.

## Checks
- `bash scripts/check.sh 60`: PASS. VBudget +7 cases (percentiles, the line format).
