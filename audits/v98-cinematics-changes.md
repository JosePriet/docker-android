# v98 cinematics (2026-12-25)

Request: launch-flow leftovers, item 3 of the 2026-12-25 work order. Visuals only. No game code changed.

| # | Change | Files |
|---|---|---|
| 1 | Renderer for the two launch-flow movies, built from the shipped sprites. Times equal `ModBriefing.PRELUDE_MS` and `RECOVERY_MS` | tools/cinematic/render.py |
| 2 | Art briefs 2 and 3 brought over from claude/project-thread-vc8jch (they never reached the workspace) | codex/onboarding/ART-BRIEF-2.md, ART-BRIEF-3.md |
| 3 | Note on the delivered masters and how the owner's 2026-12-17 video notes are met | codex/onboarding/CINEMATIC.md |

Replaces the Gemini clip 2 approach: its ships did not match the game, and the Bloodforge sat close by, beside the asteroid.

The movies are not in git and not in any pack. They wait for the owner's review. The v50 branch claude/project-thread-cbznwf already allows exactly these two names in tools/updates/pack_build.py, for build-specific packs.
