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
- Emulator, Android 11, run 52366528832, with a small test music app that follows Android's sound rules: it paused when the prelude started and
  resumed when it ended, the same for the rescue movie, and it resumed after Home during the prelude.

- Independent check (one subagent): scope, angles, pack and notes pass. One defect in the sound code, fixed (see Not proven); recheck: PASS.

## Not proven
- The emulator run used the first version (164eb598). The independent check then found that a frozen media service kept other music paused under
  the still pictures. The sound is now given back at once, without waiting for that service. This last version passed check.sh 58 and the
  second independent check, but has not run in the emulator.
- Skip in the emulator: the test tap missed the button. Skip and the normal end run the same code (`ModBriefing.go("end")`).
- A refused request (a call), Android 12+, a real phone with a real music app.

## Found, not changed
Home during the prelude, then back: the movie may be replaced by the still pictures, and other music then plays again. The page pauses a movie
that has opened but not started yet, which Android answers with an error (`pause called in state 8`, error -38). The build before this change did
the same (run 51778245016, 12:01:16). Waits for the owner's decision.
