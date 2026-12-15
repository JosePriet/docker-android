# v83 per-hull layer record (review card p2-assets)

Owner triage 2026-12-15, Astra game review card p2-assets: "keep one record per hull tying all its generated layers".

## Change
- New `scripts/hull_assets.py` (read-only over the tree, ~0.4 s):
  - Structure: each `_glow_e` / `_glow_l` mask matches its image's size (stock sprites checked against the base APK's drawable); each `wreckdata.json` record has exactly `wreck_<art>_v1..vN`, a debris sheet only when `debris` is set, rects inside 0..1; no wreck file without a record; every lower-case `ModFxData.KEYS` entry and every `ModParts` T/GLOW/CUT key names an image; stage forms have their base hull.
  - Lock `records/hull-assets.lock.json` (128 images): sha of each image and of each layer made from it (glow_e, glow_l, fxdata row, parts rows, wreck record + files, stage forms). An image that changed while a derived layer did not fails as stale. Stage forms are listed but never flagged as stale (a base redraw does not force new forms).
  - Info lines (not failures): hulls whose stage set is incomplete (albatros 1-4, comet 1+5, ...); the stage fallback is card p1-stages (#54).
- `tools/updates/pack_build.py`: a pack with `modart/` is refused while the check fails.
- `scripts/test-hull-assets.sh`: clean tree passes; redrawn hull with stale layers, resized glow mask, wreck record without file, ModParts key without image each fail.

## Not done here
- `build.sh` / `check.sh` hook: both are rewritten by #49. After #49 merges, add `python3 -I scripts/hull_assets.py` to the build and a `HULL-ASSETS OK` marker to check.sh.
- Wreck atlas revision field: card p1-wreck (Astra). When it lands the wreck layer hash picks it up automatically (whole record hashed).

## Checks
- `python3 -I scripts/hull_assets.py`: HULL-ASSETS OK, 128 images.
- `bash scripts/test-hull-assets.sh`: HULL-ASSETS TEST OK.
- pack_build: passes on the real tree; refused with a tampered lock.
