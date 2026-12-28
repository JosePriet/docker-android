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
