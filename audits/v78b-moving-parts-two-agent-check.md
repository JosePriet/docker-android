# v78b moving parts (13 hulls): two-agent check (2026-12-15)
Scope: ModParts table and new motions (SWAY, SPIN, SLIDE, STATIC, DILATE rework), ModFactionFx.pulling, scripts/gen_parts78.py and 8 cutouts. Both agents Sonnet, read-only.

## Verifier
- Static init order, cutout indices vs SPIN rows and files, STATIC after SPIN, pol_ skip, no per-frame allocation, calls inside the try, time bases: OK.
- Fixed: sway phase jumped when the boost state changed (now a per-ship accumulated phase); ring angle grew without bound (wrapped at 360); spar band in the cutout (0.026) taller than the redrawn spar (0.016), now both 0.022.

## Cross-check
- All 13 rows match the changes table; static picks and excluded gameplay absent. Cutouts lossless (VP8L), 420 KB, APK 73.8 MB; Sentinel armour textures missing -> base hull. pulling / armourFrac read-only.
- Fixed: audit wording for the Reaver flagship spikes.

Result: PASS after fixes; check.sh PASS.
