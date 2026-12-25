# MOV1: story movies in the released v50 game

Proves in the emulator that `video/prologue_prelude.mp4` and `video/genesis_recovery.mp4` play in the live v50 APK, that
Skip works, and that the timed slides run when the files are absent. Not wired into `emulator-test.yml`: to run it, use
the workflow file of commit 8663d2f4 on a work branch, then `workflow_dispatch` on that branch (own concurrency group, no
push to `emulator-results`). About 25 minutes.

- `prepare.sh`: renders both movies from the repo (`tools/cinematic/render.py`, stock art from the APK) and builds the
  test pack with `tools/updates/pack_build.py`. No movie is stored in git.
- `mov1.sh`: the scenario (sourced by `tests/run.sh`, `STAGE=MOV1`, game `sc50rel`). Offline, no `corsair_*` test flag
  while a movie is tested. The pack is copied into `app_content/` as the updater leaves it (packs/ID.zip + active.txt).
- `device_watch.sh`: runs on the device, samples the UI tree or the media services with timestamps.
- `check.py`: turns the evidence into `out/mov1_checks.txt`; `tests/ci/verdict.py MOV1` requires every check.

Emulator limits met here: the goldfish H.264 decoder drops half the frames (run with `-feature -HardwareDecoder`), software
GL plays a movie at about 0.4x while other tools sample the device (hence the small screen and the quiet part), and the
game's own "Slow frames" window pauses the fight (the scenario answers it).
