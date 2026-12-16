# v48 release two-agent check (2026-12-16)

APK: space-corsair-mod-signed-v48.apk, sha256 52d5b64d1d330f2035e1b7a4d97da7bd7fb5f3e2bce91753e2ac206cbd432fa7,
74,418,720 bytes, v48 / versionCode 1055, source c369913d. Subagents: Sonnet 5.5 (owner model rule).

## Part 1: everything merged in the last ~3 weeks (`git log --first-parent 37b6243e..0e97a1e3`, PRs ~#15-#87)
- Verifier: PASS with caveats, 0 blockers. check.sh 55 PASS (73,820,621-byte test APK), test-build-integrity OK, hook
  tests pass, REGISTRY OK, WRECK PACKS OK. Should-fix: full stages folder near/over 100 MiB as one archive (v48 ships a
  41.3 MB delta pack instead); no Albatros s5 art (owner item). Minor: FrameParity test not run by check.sh; wrecks-54-1
  not in git (re-shipped via revisioned art-3); prose identifiers in audits.
- Cross-check: agrees (pack margin downgraded to a note). ES complete for 94 new strings; ModTune keys all listed;
  ModDrones, ModWreck, ModUpdate, ModLanLoot, ModLance, channel_publish read in full: no crash or leak found.
  New: N1 release index missed 10 audit files (fixed in docs/RELEASES.md), N2 packs hashed on every start (owner item),
  N3 failed re-plan in ModUpdate.execute could mask the transfer error (fixed c8401e6b), N4-N8 minor.

## Part 2: final candidate (`git log 0e97a1e3..c369913d`: v48 art, Astra audit fixes)
- Verifier: PASS, 0 blockers, 0 should-fix. APK sha = record, source_sha = HEAD, < 90,000,000 bytes, no pack art or key
  in the APK. 13 Java files: no compile/logic errors; ModWings pivots and ModDrones CENTRE match the parts. 104 changed
  WebP lossless, stage art 1024 px. Packs art-3 102,514,929 / stages-4 41,344,372 / wrecks-55-1 2,050,744 bytes, ids and
  builds right, no name shared with the APK. Patches v45/v46/v47 -> v48 valid (SCP1). WRECK PACKS OK, HULL-ASSETS OK.
  Minor: some CENTRE rows ~6 px from the part centroid by design (overlap margin).
- Cross-check: agrees. ModContent later pack wins (ModContent.java:170, :255), so stages-4/art-3 override older packs;
  seq 4 must list them after the legacy packs (done). The 143 revisioned wreck names in ModWreckData equal art-3 +
  wrecks-55-1 and the APK dex. Earned-stage change grants nothing to other hulls. Docs: one wording fix (done).

cross_review=PASS
