# v99 covers pack 2: ship angles, Mantis cover, story movies (2026-12-28)

Request (owner work order 2026-12-25, item 3): the leftovers of the launch flow. Art and pack source only, no game code changed.
The pack `covers-57-2` built from this source is a candidate: not signed, not in the channel.

| # | What | Files |
|---|---|---|
| 1 | 30 ship angles: Leviathan, Monolith, Wraith, Bastille, Crimson Throne, Pillager's Due, Imperator, Tempest, Nebula Moth, Mantis; front, rear, below. 1024x1024, lossless | work/packcovers/covers/`<ship>`_angle1..3.webp |
| 2 | Mantis title cover, lossless | work/packcovers/covers/cover_mantis.webp |
| 3 | Bloodforge, three loading slides (a boss, so no picker row) | work/packcovers/covers/cap_reaver_angle1..3.webp |
| 4 | Three Bloodforge slides (EN and ES), black background behind every ship slide | work/packcovers/loading/sequence.json, loading/bg_black.webp |
| 5 | Two story movies: prelude (4.7 MB) and recovery (7.6 MB) | work/packcovers/video/prologue_prelude.mp4, genesis_recovery.mp4 |
| 6 | Brief with the corrections | codex/onboarding/ART-BRIEF-6.md |

## Owner picks
- Bloodforge: angles 1 and 2 = third version, angle 3 = first version. Both movies: Keep; the sound of the recovery movie was remixed after that.
- Depth review 2026-12-26: Keep on 29 of 31 images. Redo on Mantis from below (tail bent upwards) and Nebula Moth from below (hangar bays
  visible on the belly). Both repainted.
- Nine kept images had faults against the in-game ship and were repaired too (list in ART-BRIEF-6.md): mantis_1, mantis_2, cover_mantis,
  monolith_1, imperator_1, imperator_2, secret_reaver_1, secret_reaver_3, crimson_throne_2. The owner has not seen the repaired versions at the
  time of writing: https://claude.ai/artifact/7iZf4JP7iQHYJGKZ5wpKpj

## Soft edges
The painted angles are opaque with a near-black border, which shows as a dark square in the cover picker (faction-tinted panel). The files here
fade the painted glow to transparent outside the hull. Hull pixels keep their colour and full opacity (checked per file at build time).
Art source: gpt-results `32-cover-angles/`. Builder: project storage `space-corsair/packs-candidate/covers-57-2/` (make.py, soft_edge.py).

## Candidate pack
covers-57-2.zip: 38 files + pack.txt, 40,283,304 bytes, SHA-256 `81d624f94ca0acae4561409371c89012dafb12a36e420e95d87f8409f5513360`.
It holds only what differs from the live covers-57-1. Two ways to ship, owner's decision:
- On live v50 (build 57): publish covers-57-2 after covers-57-1, which must stay in the channel. Later packs win per path, JSON is not merged.
  An existing player downloads 40.3 MB and needs 102 MB free. v50 still has the tutorial flash and the white window around the movies;
  the fixes (#104) need a new APK.
- With the next game build: a build 57 pack is deleted by a new build, so the release needs a full covers pack made from work/packcovers.

Limits kept: movies under 9,000,000 bytes, images under 8192 px, pack under 300 MiB, 64 slides, 128 picker rows.
The pack chain is part of the co-op check: both players need the same packs.

## Checks
- pack_build.py checks passed.
- check.sh 58 (v51) on this branch with sc-mod-workspace 780f5ed7 merged: PASS. The APK does not contain these files.
- Real game code on the live build 57 chain (10 packs equal to the signed manifest, plus this one): accepted; refused on build 58; loading slides
  15 to 29, none skipped; picker rows 16 to 47 (30 angles and the Mantis cover); movies readable; covers-57-1 files still readable.
- Movies in the game: emulator scenario MOV1, see v99-movie-handover-changes.md.
- Independent verifier (one subagent), round 1: 9 of 11 repaired images pass, pack sound (hull pixels equal to the source in all 33 angles, no holes, no
  square edges, work/packcovers byte-identical to the zip). mantis_1 and cover_mantis failed: flank blades still pointed at the bow. Both were
  repainted from a pose guide made of the real sprite (mantis_1_v3, cover_mantis_v4) and only those two files changed in the pack.
  Round 2 on these two: both PASS, pack PASS.

## Not tested
A real phone: look of the picker and slides, Spanish text fit, sound by ear, download over the channel.

## Seen, not changed
- moth_2 repeats its gold hooks, tempest_1 and tempest_2 show three X-frames instead of four. Kept by the owner.
- Finished players see the movies only through REPLAY PROLOGUE in test mode, but download the 12.2 MB anyway.
- The faded angles keep a dark outline of about 10 px around the hull. The Bloodforge angles stay opaque: they are only shown on black.
- The Nebula Moth has no 2D picker row, because no pack holds a moth_stage5 image.
- codex/onboarding/loading/sequence.json is an older copy; work/packcovers/loading/sequence.json is the source.
