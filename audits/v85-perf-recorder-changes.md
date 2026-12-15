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

## p2-switch (same PR): profile the radar-buffer and frame-index experiments
Review card p2-switch: "profile the radar and frame-index switches before turning them on; identical replay, memory and frame time on host and guest phones".
- `ModFx.PERF_RADAR_BUFFER` / `PERF_FRAME_INDEX` stay off for players. `ModPerf.applySwitches()` sets them only in test mode (pref `perf_switches`, bits 1/2) or from emulator files `corsair_perf_radar` / `corsair_perf_index`; logging out of test mode turns both off within 5 s.
- Test mode gets a third button under REPLAY PROLOGUE: "PERF: OFF / RADAR / INDEX / BOTH" (cycles; test-only label, not translated).
- Each PERF line names both switch states and the co-op role (no / host / guest), so OFF and ON runs on the two phones can be compared line by line.
- Phone run: host and guest both in test mode, same sector, 10 min each at OFF, RADAR, INDEX, BOTH. Compare p90/p99, stalls and heap per role. Replay parity is already covered by `FrameParity` on the JVM; on phones, watch for visible desync.
