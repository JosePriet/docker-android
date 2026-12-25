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

## Second candidate (42a689a6) on the emulator

APK v51 build 58, 74,480,160 bytes, not released. Runs 51767167659, 51772133218, 51778245016, checked by one verifier agent.
**The CI gate was red in all three runs.** The checker was corrected afterwards (it now recognises the game's "Slow frames"
window, and allows 9 s instead of 7.5 s until the slides take over from a frozen movie). Replayed on the saved evidence, run 3
passes completely, run 1 misses only parts added later, run 2 keeps one real miss (finding 1).

- Hand-over after Skip: 1.4 to 2.8 s (v50 on the same runners 2.1 to 3.5 s). No tutorial frame. The fight opens at about 2:00
  with the boss at 100%.
- Home and back in the prelude and on the dark page, frozen media services, frozen decoders, both movies, captions, Skip, slides
  without a pack, start windows and two cover angles: pass. No crash, no file or thread left behind.

Open, all low:
1. Run 2: media services frozen, probably while the game was still loading. The page hung for 10 s and recovered. Cause not
   recorded; the game's own music player is suspected.
2. Home at the moment the page closes: the fight runs about 11 s unseen on return. v50 does the same for Home during the fight.
3. Skip right after Begin: 9 to 12 s dark on the slow emulator (v50 about 7.5 s with "loading"). The fight still opened correctly.

## Not tested

Real phone (speed, sound), Android 12+, Spanish, a media service that never returns. `ModMovie` has no JVM test (Android classes
only).

Known: a video that is not ready within 1.5 s is still replaced by the slides (unchanged). Unlike `VideoView`, `ModMovie`
does not ask for audio focus, so music from another app keeps playing during a movie.
