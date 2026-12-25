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
  of the time.
- `device_watch.sh`: runs on the device, samples the UI tree, the media services or the screen with timestamps.
- `check.py`: turns the evidence into `out/mov1_checks.txt`; `tests/ci/verdict.py MOV1` requires every check. `text/` holds
  crops of captions and sector names (v50 run, 1140x540), so every picture is sorted into movie, dark, tutorial or fight.
  On the v50 evidence (run 51749728265) the new checks fail as they should. `NOTE` lines are reported, not judged.

Hand-overs after Skip are recorded in the candidate and in the released v50 on the same runner (`new1 old1 new2 old2`), with Home
in the warp, on the dark page and in the fight, and with Skip right after Begin. The first fight frame must show the boss at 100%
and the 7 s bounty line must stay, so the fight stood still under the page. Three freezes stop the media services for 12 s; thread
dumps (`mov1_threads_*.txt`) show what each thread waits for.

Runs of the v51 candidate (2026-12-25). 9ea0678d: 51756819628 and 51761227889 fail on the hand-over (6 s limit, old tutorial frame).
42a689a6: 51767167659, 51772133218 and 51778245016. The gate was red in all three. With the final checker on the saved evidence the
third passes completely, the first misses only parts added later, and the second also keeps one real miss: with all media services stopped
while the game was still loading, the page hung for 10 s. Its cause was not recorded. In the third run the dumps show the movie thread
and, in one freeze, the GL thread (the game's own music start) waiting for the media service, never the UI thread.

For another build change the build number, name and the two digests in `prepare.sh`, the pack id in `mov1.sh` and `verdict.py`.

Emulator limits met here: the goldfish H.264 decoder drops half the frames (run with `-feature -HardwareDecoder`), software
GL plays a movie at about 0.4x while other tools sample the device (hence the small screen and the quiet part), and the
game's own "Slow frames" window pauses the fight (the scenario answers it).
