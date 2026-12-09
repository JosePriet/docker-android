# v72 engine glow layers (art only)

Restores the `_glow_e` engine masks removed in PR 34 (audits/v69-hull-redo-art-changes.md) for hornet_stage4, ironclad_frigate_1 and ironclad_capital_1.

- Source: Gemini (Hydrogen) engine sprite sheet, space-corsair/gemini/engine-glow/engine_sprites_sheet1.jpeg (flat #FF00FF background, 2x2: blue/amber, round/slit). Gemini could not draw a glow overlay aligned to a hull, so the sprites are placed by script.
- Script: scripts/gen_engine_glow.py (un-mixes the sprites from magenta, scales, places at engine positions, additive, writes lossless 1024x1024 RGBA like the existing masks).
- Files: work/packart_stages/modart/hornet_stage4_glow_e.webp (stages pack, needs the next stages pack), work/modart/ironclad_frigate_1_glow_e.webp and ironclad_capital_1_glow_e.webp (APK, about 45 KB each).
- Placement: hornet = two round blue glows on the two nozzle lights; frigate = one amber slit under the vent grille; capital = three amber slits under the three vents.
- Not done: light (`_glow_l`) layers stay absent for these hulls. check.sh / emulator not run (art only); look verified by overlay only.
