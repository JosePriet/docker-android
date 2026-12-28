# Code-built hulls (3D test, 2026-12-28)
Ships modelled in code (three.js: extruded armour plates, boxes, cylinders, procedural panel/grime/normal maps), lit with
shadows + GTAO, rendered top-down in headless Chromium, then written as the normal sprite + glow masks.
- `npm i three@0.170` next to `drive.js`, put `web/` files under `web/`, then `node drive.js out viper,hornet,...` (~80 s per hull, SwiftShader).
- `python3 compose.py out sprites <name> <size>` -> `<name>.png`, `<name>_glow_e.png`, `<name>_glow_l.png` (premultiplied downsample from 2048).
- Footprints, turret rings and nozzles follow the painted hulls so ModHardpoints/ModFxData still line up.
- Test build only: ModV35.CODE3D makes these hulls show form I at every refit (no stage models were made).
