# v51 release: final two-agent check (2026-12-29)

APK: space-corsair-mod-signed-v59.apk (staged as space-corsair-mod-signed-v51.apk), v51, versionCode 1059, source 0c48debc,
sha256 573c7cc1464683375b241732109e4e5082b09cb6961465ad4f6f36b0d7ee0dd7, 74,488,352 bytes.
Agents: two Claude subagents, read-only, working separately. The owner's rule also asks for ChatGPT 6.3 Astra; it was not
reachable (it runs in the owner's PC browser, not connected), so Astra did NOT review this release.

| Pass | Scope | Result |
|---|---|---|
| 1, verifier | Build 58: code v50 to v51, APK, patches, packs, list | PASS on release safety. Should-fix: police titans could start two skills in one frame |
| 2, verifier | Build 59: fix commit, APK, four patches, packs, list | PASS. Smallest gap 3 s for all seven factions and CCEF, no skill starves (timing model). All 555 mod files equal the source's; code outside the mod is identical to v50 |
| 3, cross-check | Build 59: the same fix with its own model, record, update offer | PASS WITH FINDINGS, four minor (see the directive audit) |

Each patch (from v48, v49, v50 and private build 58) rebuilds this APK byte for byte, checked separately by both agents.
Side effect of the gap: a Warden police titan uses its boost disruptor and rail snipe less often, because its five cooldowns no
longer all fit 3 s apart.

## Emulator
Android 11, slow software emulator, no fatal exception in any log.
- REL11, this exact APK: PASS (verdict "EMULATOR REL11"), https://github.com/JosePriet/docker-android/actions/runs/52439263134.
  Released v50 with its live packs, update in the game through the 2.33 MB patch, packs 57.87 MB, loading slides, cover picker (45 pictures,
  ship views), notice board, flight. The 10 packs for build 59 active, credits 985,200 before, after and at the end. New player with the
  same packs: first movie, Skip, prologue fight. Screenshots checked by eye.
- Build 58 to 59, same run: offered as v51, 2.21 MB patch, all ten packs (413 MB) on a phone without packs, credits unchanged.
- Police titan, same run: a Warden police titan fought a player for 4 minutes. 60 skill uses, shortest time between two 2.94 s in the
  log (log times jitter by some hundredths; the game counts 3,000 ms of game time). Its enrage was not reached.
- Internet co-op, two phones on two machines, source 0c48debc with a throwaway key: joined by room code, direct connection, three checks over
  the session on both sides. https://github.com/JosePriet/docker-android/actions/runs/52437022568. The same run put v51 over v50 with adb and
  accepted the three gift codes.
- First tries that failed on the test script, not the game: run 52437170527 (the pack list of a phone without packs is longer than the
  screen, so Download is below the fold and the script did not scroll; v50 has the same page).
Not covered: a real phone, mobile-data confirmation, a full disk, Spanish on screen, the second movie on this build (last run on the code of
#107), police titan enrage.
