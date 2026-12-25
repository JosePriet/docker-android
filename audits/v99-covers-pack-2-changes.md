# v99 covers pack 2: candidate covers-57-2 (2026-12-25)

Request: content-pack candidate for the live v50 (build 57, api 1) with the ship angles, two Bloodforge slides and the two
launch movies. Candidate only: not signed, not in the channel, not committed. No game code changed.

| What | Files |
|---|---|
| 27 ship angles (9 ships x 3, 1024x1024, lossless, bytes unchanged) | work/packcovers/covers/`<ship>`_angle1..3.webp |
| Bloodforge owner picks: v3 front and rear, v1 from below; PNG to lossless WebP, pixels compared equal | work/packcovers/covers/cap_reaver_angle1..3.webp |
| Three Bloodforge slides, black `bg` on every ship slide | work/packcovers/loading/sequence.json, loading/bg_black.webp (30 bytes) |
| Movies, bytes unchanged | work/packcovers/video/prologue_prelude.mp4, genesis_recovery.mp4 |

Zip: `/mnt/project-files/space-corsair/packs-candidate/covers-57-2/covers-57-2.zip`, 34 files + pack.txt, 38,329,928 bytes,
SHA-256 `e512128a51e377e38c0a66a11c00760e4d95f487f8f2e57f8eaf3d5ca1daeca1` (the checks below ran on the previous zip without the third Bloodforge slide).
Rebuild: `python3 -I make.py` in that folder (copies the inputs, stages only what differs from the live covers-57-1.zip, runs
`tools/updates/pack_build.py`; same inputs give the same SHA-256). work/packcovers stays the one full source.

## How the packs combine
- Delta is safe. Oldest first, a later pack's file replaces the same path, all others stay (ModContent.java:144-175, 253-259).
  JSON files are not merged, so the pack carries the whole sequence.json. index.json did not change and is left out.
- covers-57-1 must stay in the channel, before this pack. Without it: no covers, no picker rows.
- Limits: 300 MiB unpacked per pack (ModContent.java:45, 369), movie 9,000,000 bytes (366; ModBriefing.java:110), names
  `[a-z0-9_]{1,64}.webp` (409-411), each JSON 64 KiB (ModCovers.java:52, ModSlides.java:21), 128 index rows, 64 slides.
- Images: longest side up to 8192, sampled down above 1536 (angles, `fg`) or 2400 (covers, `bg`) (ModLaunchArt.java:81-98).
  1024x1024 decodes to 4 MiB.
- Free space asked: 2 x missing packs + 20 MiB (ModUpdate.java:229, 276-278).
- Movies are read when they play (ModBriefing.java:98-117): prelude after Begin, recovery after the prologue ends.
  Finished players see them only through REPLAY PROLOGUE in test mode, but download the 12.2 MB anyway.
- The pack chain is part of the co-op check (ModLan.java:186-231, 686): both players need the same packs.
- A build 57 pack is deleted by the next game build (ModContent.java:198-204). The next build needs a full covers pack.

## Black square
The angles are opaque, border about (0,0,0). The code draws them as they are (ModSlides.java:320-325, ModLaunch.java:119-125).
- Slides: a visible square against the tinted backdrop (0,0,0 against about 29,20,29). Fixed in the pack by `bg_black`.
- Picker: a visible dark panel on the right half (0,0,1 against about 55,29,36, Reaver). Not fixed: the index has no background field.
  Pack-only option: a soft alpha edge in the image files, narrow enough for monolith_3 (32 px margin). Owner decision.
Numbers and pictures come from a drawn mock-up of the code (edge-mock.png), not from a phone.

## Checks
- pack_build.py checks passed.
- JVM tests of build.sh on the assembled DEX (V60U, VPROLOGUE, VLAUNCH and the rest), hull assets, marker gate: all passed.
  Run from build.sh's own lines in a scratch folder, stopping before the APK, so nothing was signed.
- Real game code on the real build 57 chain (10 live packs, SHA-256 equal to the signed manifest, plus this one), VPack.java:
  `ModContent.validate` accepts it, build 58 refuses it, slides 15 to 26 of 28, picker rows 16 to 43, movies readable.
  ModUpdate asks an existing player for 37,600,402 bytes and 96,172,324 free; a fresh install for 411,997,650 and 844,966,820.

## Not tested
Phone or emulator: image decoding, look, Spanish text fit, movie playback, download. `ModCovers.load` and stage V unlocks
(rows were tested through `ModCovers.add` with refit level 0).

## Open
- monolith_2, crimson_throne_2, moth_2, tempest_3 will be replaced: rerun make.py, then update the size and SHA-256 here.
- Mantis angles and cover missing: scene_mantis, ship_mantis, cover_mantis and its 3 angle rows stay skipped.
- Spanish text of the first Bloodforge slide is a new translation (the English is ModFactionData.FLAGSHIP_DESC).
- Seen, not changed: the Nebula Moth has no 2D picker row, live or with this pack, because no pack holds a moth_stage5 image.
- codex/onboarding/loading/sequence.json is an older copy now.
