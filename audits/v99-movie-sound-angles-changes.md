# v99 movie sound and two angles removed (2026-12-28)

Owner approval: decision card 2026-12-28 19:12 UTC, "Both, other music resumes after". For v51 (build 58), not released.

| # | What | Files | Asked |
|---|---|---|---|
| 1 | Music from other apps pauses while a story movie plays and resumes when it ends, is skipped or the player leaves the game. If Android refuses the sound (a call), the movie plays as before. The still pictures that replace a movie that cannot play do not pause other apps | src/java/.../ModMovie.java (`focus`), its built smali | yes |
| 2 | Mantis view from below removed ("discard this angle for this ship") | work/packcovers/covers/mantis_angle3.webp, its line in index.json | yes |
| 3 | Pillager's Due view from below removed ("eliminate this angle for this ship, disregard it entirely") | work/packcovers/covers/secret_reaver_angle3.webp, its line in index.json | yes |
| 4 | The note on music in `v99-movie-handover-changes.md` points here | audits/ | follows from 1 |

Both ships keep 4 covers in the picker: title cover, in-game ship, front, rear. Loading slides use the front views and do not change.
The paintings stay on gpt-results `32-cover-angles/`, outside the game.
The numbers in `v99-covers-pack-2-changes.md` (30 angles, 31 new picker rows, covers-57-2) describe the state before this change.

## Pack
`covers-58-1.zip` rebuilt from work/packcovers: 47 files, 55,813,566 bytes (was 57,333,940), SHA-256
`e3f6c3512d0c8ea6ac516ebebf26e100f8b821fc01e231c266c0417efdf4620d`. Not signed, not live. `wrecks-58-1.zip` is unchanged.

## Checks
- check.sh 58 (v51): PASS.
- The game's own pack reader on the v51 chain: both build 58 packs accepted, 29 of 29 loading slides, Mantis and Pillager's Due 4 picker rows each,
  every other ship as before (45 rows in total).
- Emulator, Android 11, run 52424717261, on the final code (9b98d8ee), with a small test music app that follows Android's sound rules:
  - Both movies to the end: the music paused at each start and resumed at each end.
  - Skip on both movies: the music resumed and the game went on (fight, then tutorial).
  - Home during the prelude, four times (after 1, 3, 3 and 6 s; away for 1 to 12 s): the music resumed while away and paused again on return,
    the movie went on and the fight opened. No player error. Before the fix, both earlier runs that did this showed the error
    (51778245016 and 52366528832).
- Independent check (one subagent): scope, angles, pack and notes pass. One defect in the sound code (a frozen media service kept other music
  paused under the still pictures), fixed: the sound is given back at once, without waiting for that service. Recheck and the fix below: PASS.

## Fixed after a second approval
Owner approval: decision card 2026-12-29 01:21 UTC, "Fix it, test again, then merge card". Home during the prelude, then back: the still pictures
could replace the movie. The page paused a movie that had opened but not started, which Android answers with an error (`pause called in state 8`,
error -38). `ModMovie.play` now pauses only a movie that is playing. The bug is older than this change (seen on 2026-12-25).

## Not proven
- After Home and back the rest of the prelude took 30 to 45 s in the emulator, which draws the game behind it in software. Not measured on a phone.
- A frozen media service, a refused request (a call), Android 12+, a real phone with a real music app.
