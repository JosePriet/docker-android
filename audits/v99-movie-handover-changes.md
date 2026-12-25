# v99 movie handover fixes (2026-12-25, for v51 build 58)

Source: emulator run of the live v50 game (`tests/mov1/`). Visuals and launch flow only. No smali patch, no gameplay value changed.

| # | Problem | Change | Files |
|---|---|---|---|
| 1 | Tutorial sector showed for about 1 s between the warp page and the prologue fight | The dark launch page stays up after the warp until the third HUD frame of the player bay is drawn, at most 6 s of time on screen (`HANDOVER_MS`), then closes either way | ModBriefing `go`/`frame`, ModPrologue `entering`/`onScreen`/`bayFrames` |
| 2 | White titled window on every cold start and on the restart before the rescue movie | The build gives `.activity.Main` the framework theme `Theme.Black.NoTitleBar.Fullscreen`. `ModEntry.window` puts the system default theme back before Main has any view, so menus and dialogs keep their look, over a dark window background | src/set_theme.py (new), build.sh, ModEntry |
| 3 | A wall clock ended the rescue movie early on slow devices | While a video plays, its position drives the captions and only its completion ends the page. No forward movement for 4 s on screen: the video is dropped and the timed slides finish from there. The video now starts at 0; it seeks only when it opens again after the background | ModBriefing `Follow`/`step`/`play`, ModLaunchPanel `step` |
| 4 | Rescue slide 2 showed the debris sprite sheet as a grid | The shipped Corvette in the movie's three pieces over a fire glow, drawn from `orig_player_ship_corvette` | ModLaunchArt `lost` |

Navigation bar: no launch screen hides it, so the movie and slide screens were left the same.

## Checks

- `MODVER_NAME=v51 bash scripts/check.sh 58`: PASS. New cases: VPrologue (frames of the old sector do not count, third bay
  frame does), VLaunch `follow` (0.4x playback is never cut, late start, hiccup, stall guard, resume from an earlier key frame).
- Manifest: a field dump before and after `set_theme.py` differs only in the new theme; apktool decodes the built APK.
- Slide 2: looked at in a desktop render of the same numbers, not on Android.

## Not tested

Nothing here has run on an emulator or a phone: the handover, the start window on Android 11 and 12+, video position and
completion on a real decoder, background and return during a movie, slide 2 on screen. No two-agent check was done.

Known and unchanged: a video that is not ready within 1.5 s is still replaced by the slides.
