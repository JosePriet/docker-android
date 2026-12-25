# v98 cinematics (2026-12-25)

Request: launch-flow leftovers, item 3 of the 2026-12-25 work order. Visuals only. No game code changed.

| # | Change | Files |
|---|---|---|
| 1 | Renderer for the two launch-flow movies, built from the shipped sprites. Times equal `ModBriefing.PRELUDE_MS` and `RECOVERY_MS` | tools/cinematic/render.py |
| 2 | Art briefs 2 and 3 brought over from claude/project-thread-vc8jch (they never reached the workspace) | codex/onboarding/ART-BRIEF-2.md, ART-BRIEF-3.md |
| 3 | Note on the delivered masters and how the owner's 2026-12-17 video notes are met | codex/onboarding/CINEMATIC.md |

Replaces the Gemini clip 2 approach: its ships did not match the game, and the Bloodforge sat close by, beside the asteroid.

The movies are not in git and not in any pack. They wait for the owner's review. The v50 branch claude/project-thread-cbznwf already allows exactly these two names in tools/updates/pack_build.py, for build-specific packs.

## Verifier (one Claude subagent, 2026-12-25, on aec54e1a)

Timing, format and size passed, and so did the owner's notes for the ambush. Defects found and fixed in the next commit, then checked on the new frames by the implementer:
console log and emblem cut at the left edge; Bloodforge and an alarm lamp under the Skip button; docking arms floating; account screen emptying in one frame at 18 s; wreck without its turrets and Bloodforge jumping to the corner at 2.5 s; Corvette turrets snapping; lance entering the caption area; near-white warp flash; wrong statement here about what is drawn by code.

Not tested: playback in the game or on a phone, and the sound by ear.

## Follow-up 2026-12-25: rescue sound and nine-ship brief

- `tools/cinematic/render.py`: new sound mix for `genesis_recovery.mp4` (`recovery_sound()`), built from the game's stock
  sounds. `--sound` replaces only the audio track of an existing master; the picture is untouched. Needs scipy.
  Measured -15.6 LUFS, peak -0.9 dBFS. Not checked by ear. Verifier findings fixed: beacon beeps moved onto the light
  flashes (4.4, 9.25, 10.25 s), leftover wav removed after `--sound`, engine counts added to the brief.
- `codex/onboarding/ART-BRIEF-4.md`: angle renders for the other nine ships in the Bloodforge v3 look (owner pick).
- No game code, APK or pack change.
