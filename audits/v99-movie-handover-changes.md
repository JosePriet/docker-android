# v99 movie handover fixes (2026-12-25, for v51 build 58)

Source: emulator run of the live v50 game (`tests/mov1/`). Visuals and launch flow only. No smali patch, no balance value changed.

| # | Problem | Change | Files |
|---|---|---|---|
| 1 | Tutorial sector showed for about 1 s between the warp page and the prologue fight | The sector swap starts with the warp and is drawn underneath it. The launch page closes once the third HUD frame of the player bay is drawn, at most 10 s after the warp (`HANDOVER_MS`). The fight stands still until the page is gone | ModBriefing `go`/`drawGame`/`frame`, ModPrologue `entering`/`onScreen`/`holding`, ModIntro `dt`/`touch` |
| 2 | White titled window on every cold start and on the restart before the rescue movie | The build gives `.activity.Main` the framework theme `Theme.Black.NoTitleBar.Fullscreen`. `ModEntry.window` puts the system default theme back before Main has any view, so menus and dialogs keep their look, over a dark window background | src/set_theme.py (new), build.sh, ModEntry |
| 3 | A wall clock ended the rescue movie early on slow devices | While a video plays, its position drives the captions and only its completion ends the page. No forward movement for 4 s on screen: the video is dropped and the timed slides finish from there. The video now starts at 0; it seeks only when it opens again after the background | ModBriefing `Follow`/`step`/`play`, ModMovie (new), ModLaunchPanel `step` |
| 4 | Rescue slide 2 showed the debris sprite sheet as a grid | The shipped Corvette in the movie's three pieces over a fire glow, drawn from `orig_player_ship_corvette` | ModLaunchArt `lost` |

Navigation bar: no launch screen hides it, so the movie and slide screens were left the same.

## First candidate (9ea0678d) on the emulator

Runs 51756819628 and 51761227889: fixes 2, 3 and 4 passed. Two defects, both fixed since:

1. **The hand-over always ran into its limit** (8.5 to 8.9 s to the fight, v50 about 3 s), the old tutorial frame still showed,
   and the fight had already run for 7 s. The game's GL thread draws only while its own view was told that it has window
   focus (`GLSurfaceView$GLThread` `mHasFocus`), and the launch dialog holds that focus, so no bay frame was ever counted.
   - `drawGame` now calls `onWindowFocusChanged(true)` on that one view. The dialog keeps the real focus, so touches, keys
     and Back still end there, and a page timer still stops when the app is in the background. Making the dialog
     not focusable was rejected: Back would reach Main, which opens its "leave the game" window.
   - `ModPrologue.holding`: game time is 0, touches are ignored and the hull takes no damage while the page is up or the
     bay is not drawn yet. The same zero step already runs under every launch page.
   - After Home and back during the prelude, the GL surface reloads behind the movie instead of after it.
   - The "Slow frames" window waits while a prologue page is up (ModVfx).
2. **A frozen media service blocked the UI thread for 2.5 to 4.7 s**: `VideoView` stops and releases its player on the UI
   thread, also when it is removed. `ModMovie` replaces it: every `MediaPlayer` call runs on the movie's own thread, `close()`
   returns at once, and the player, the cache file and the thread go in that order when the service answers. Movie files
   left by a killed process are deleted before the next one is written.

The prologue's own logic does not depend on dialog focus: only the wait for the emergency card reads it, and that ends with Begin.

## Checks

- `MODVER_NAME=v51 bash scripts/check.sh 58`: PASS. VPrologue: frames of the old sector do not count, game time and touches
  are held until the third bay frame, then live. VLaunch `follow`: 0.4x playback is never cut, late start, hiccup, stall
  guard, resume from an earlier key frame.
- Manifest: a field dump before and after `set_theme.py` differs only in the new theme; apktool decodes the built APK.

## Not tested

The second version has not run on an emulator or a phone: hand-over time, drawing under the dialog, `ModMovie` playback,
frozen decoder, Home and back, Android 12+. `ModMovie` has no JVM test (Android classes only). No two-agent check was done.

Known: a video that is not ready within 1.5 s is still replaced by the slides (unchanged). Unlike `VideoView`, `ModMovie`
does not ask for audio focus, so music from another app keeps playing during a movie.
