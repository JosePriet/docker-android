# MOV1: story movies and launch hand-overs of the v51 candidate

Proves in the emulator (Android 11) that `video/prologue_prelude.mp4` and `video/genesis_recovery.mp4` play, that Skip works,
that the timed slides run when the files are absent, and the four v99 fixes (`audits/v99-movie-handover-changes.md`): no
tutorial sector before the prologue fight, no white start window, a slow movie is not cut, rescue slide 2. Not wired into
`emulator-test.yml`: to run it, take the workflow file of the last "MOV1 run" commit (`git log -- .github/workflows`) on a work
branch, then `workflow_dispatch` on that branch (own concurrency group, no push to `emulator-results`). About 40 minutes.

- `prepare.sh`: builds the candidate on the runner with a throwaway key in a disposable clone (the repository is public, so the
  APK is never uploaded) and requires the same files and the same disassembled code as the build recorded there
  (`apk_digest.py`); renders both movies (`tools/cinematic/render.py`, stock art from the v50 APK) and builds the test pack
  with `tools/updates/pack_build.py`. No movie is stored in git.
- `mov1.sh`: the scenario (sourced by `tests/run.sh`, `STAGE=MOV1`, game `sc51cand`). Offline, no `corsair_*` test flag
  while a movie is tested. The pack is copied into `app_content/` as the updater leaves it (packs/ID.zip + active.txt).
  The skip part is recorded (`screenrecord` keeps every changed frame); the slow part stops the software codec service 70%
  of the time; the frozen part stops it for 9 s.
- `device_watch.sh`: runs on the device, samples the UI tree, the media services or the screen with timestamps.
- `check.py`: turns the evidence into `out/mov1_checks.txt`; `tests/ci/verdict.py MOV1` requires every check. `text/` holds
  crops of captions and sector names (v50 run, 1140x540), so every picture is sorted into movie, dark, tutorial or fight.
  On the v50 evidence (run 51749728265) the new checks fail as they should. `NOTE` lines are reported, not judged.

Runs of the v51 candidate 9ea0678d (2026-12-25): 51756819628 and 51761227889 both fail on the hand-over to the fight. The game's
GL thread draws only while its window has the focus, so no fight frame is counted under the launch page: it closes on its 6 s
limit and the old tutorial frame shows. Start window, slow movie and slide 2 pass (the slow movie in the first run only: the
second runner played at full speed). 51756030346 stopped before the emulator started (Python 3.14 on the runner).

For another build change the build number, name and the two digests in `prepare.sh`, the pack id in `mov1.sh` and `verdict.py`.

Emulator limits met here: the goldfish H.264 decoder drops half the frames (run with `-feature -HardwareDecoder`), software
GL plays a movie at about 0.4x while other tools sample the device (hence the small screen and the quiet part), and the
game's own "Slow frames" window pauses the fight (the scenario answers it).
