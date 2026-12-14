# v75 Crimson Throne base art (2026-12-14)

Owner request 2026-12-14 23:23 UTC: the Crimson Throne base (form I) art was an old recoloured Spartan ship and looked out of place next to the redo s1-s5 stages; replace it. Art only, plus the data derived from the sprite. Two-agent check skipped (art, owner rule 2026-11-21).

Source: GPT-6.2 Sol High, `gpt-results/28-crimson-throne-base/reaver/crimson_throne/crimson_throne.png` on branch `claude/project-thread-pshhji` (commit 2f2009d7), 1024 x 1024, nose up.

| # | Change | Asked |
|---|---|---|
| 1 | `work/modart/crimson_throne.webp`: new base hull, lossless WebP (exact). GPT's hull body was alpha 252-253; alpha >= 248 snapped to 255 so the hull is solid; RGB under alpha 0 cleared. No resize, no lossy step. | yes |
| 2 | `crimson_throne_glow_e/_glow_l.webp` rebuilt from the new hull's own emissive amber pixels (copied, weighted by heat, 1 px soft edge). glow_e = the four stern nozzle grilles; glow_l = bow slit, spine reactor grille, side running lights. Brass pad rings excluded. | yes |
| 3 | Turret pads: `src/padscan.py` finds 6 pads at (-0.1207,-0.1549) (0.1216,-0.1548) (-0.1325,-0.0336) (0.1330,-0.0338) (-0.1294,0.2137) (0.1304,0.2138); `ModHardpoints` crimson_throne holds -121/-155, 121/-155, -133/-34, 133/-34, -130/214, 130/214 per mille: all within 1.5 px, unchanged. GPT's reported centres agree. Missile points (0,-273), (0,247), (+-150,60) all sit on the new hull: unchanged. | check |
| 4 | `ModFxData` crimson_throne row: ENGINES moved to the new nozzle centres x -0.0776/-0.0229/0.0259/0.0806 (y 0.478 = nozzle stern edge, width 0.04; `genfxdata.py` override updated); LIGHTS, NAV, DMG re-scanned with genfxdata's `analyse()`; RADIUS unchanged (0.4883). | follows from 1 |
| 5 | Police/capital aura: `mfx_pa_crimson_throne.webp` and the `ModPoliceEdges` crimson_throne outline regenerated with `src/genpoliceaura43.py` (the Throne flies as the Reaver police capital, `ModPoliceData`). The run also rewrote the 5 STAGE5 hulls' masks/edges (their stage5 art now lives in the stages pack); those were reverted, only crimson_throne kept. | follows from 1 |
| 6 | `src/genthrone_base75.py`: the reproducible script for 1, 2 and the 4 scan. | tooling |

Not changed, open for the owner:
- Wrecks `wreck_crimson_throne_v1..v3` + debris (asset pack) are still drawn from the OLD base design (antler prongs, caged core). They show only after the Throne dies and were already off-model for s1-s5. Matching wrecks need new GPT/Gemini art.
- Titan turret/missile sprites `hw_turret/hw_missile_crimson_throne`, gallery screenshots in `src/gallery.py` (old v19 renders, not in game).
- No other copies of this art: no police/variant files; derelict site and police capital use the same `crimson_throne` art and pick this up.

Checks:
- `MODVER_NAME=v47-test bash scripts/check.sh 54`: PASS. Test APK 73,344,821 bytes (73.3 MB, under 90), sha256 a5dc8132e917482cd3a913d3d34da721607b0bdaaf3480d9d9bd91020ab8e2dd, copy `space-corsair/v75-throne-base/space-corsair-v75-throne-base-test.apk` (not a release).
- Visual: old / new / s1 side by side `space-corsair/v75-throne-base/old-new-s1.png`; glow overlays checked by eye.
- Needs in-game check: glow placement and engine plumes on the phone.
