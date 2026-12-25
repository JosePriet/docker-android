# v50 release: final two-agent check (2026-12-25)

APK: space-corsair-mod-signed-v57.apk (staged as space-corsair-mod-signed-v50.apk), v50, versionCode 1057, source 713677ae,
sha256 f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2, 74,476,064 bytes.
Agents: Claude verifiers (Sonnet, read-only, one after the other) alongside ChatGPT 6.3 Astra High
(`v50-release-directive-audit.md`), as the owner asked on 2026-12-17.

| Pass | Scope | Result |
|---|---|---|
| 1 | Whole release 87bbbee5..f4b4a16b, packs, patches | PASS. Should-fix: new game versions not announced (fixed); pack download cannot be skipped on a bad connection (the owner's brief) |
| 2 | f4b4a16b..7ea3e598 | PASS. Refund loss in the level conversion (fixed) and two minors |
| 3 | 7ea3e598..5a487989 | PASS. A failed prologue restore followed by a test-profile switch (fixed); wallet recovery compares the inventory date (fixed); two minors already in v49 (left open) |
| 4 | 5a487989..713677ae and the release files | PASS. Both fixes confirmed. APK equals its record, no dev key; seq 6 manifest matches hash and size of the APK, patches and packs, keeps every seq 5 pack, has no test URL |

Also checked by script: each patch applied to the released v47, v48 and v49 APK gives this APK byte for byte
(`applyall.py`, independent of the patch maker); manifest signature valid.

## Emulator (REL10, this exact APK): PASS
Run https://github.com/JosePriet/docker-android/actions/runs/51733218768 (branch commit c15f6a00), Android 11, "EMULATOR REL10".
Released v49 with its live packs, in-game update to v50 through the patch, ART PACKS page, 19.11 MB download, automatic
restart, loading slide, title, cover picker (3D covers), notice board, flight, then a v51 test offer and Later. The 10 packs
of seq 6 for build 57 were active (wrecks-56-1 dropped), credits 985,200 before the update, after the packs and at the end,
no fatal exception. Screenshots were checked by eye.
Earlier runs failed on the test script, not the game: 51723046863 (older candidate; the `corsair_nodialog` test flag skips the
launch flow), 51727458752 (tapped the size line instead of Download), 51730760652 (read the pack list from a log that the
same flag turns off).
Not covered: a real phone, mobile-data confirmation, a full disk, Spanish on the launch pages.
