# Damage states (2026-11-30): packs the 33 GPT kill decals (gpt-catchup/11-kill-decals/results, 512 px native crops)
# into one 1024 x 1024 atlas of 128 px cells (8 x 8, row-major, cell = family * 3 + variant - 1), lossless WebP.
# One downscale (512 -> 128, Lanczos on premultiplied colour so the transparent fringe does not darken the marks).
#   python3 -I scripts/scar_atlas.py /mnt/project-files/space-corsair/gpt-catchup/11-kill-decals/results work/modart/scar_atlas.webp
# Family order must match ModScars.FAMILY.
import sys
import numpy as np
from PIL import Image

FAMILY = ["railgun", "autocannon", "artillery", "blaster", "disintegrator", "arc", "laser", "missile", "flak", "lance", "spines"]
CELL, COLS = 128, 8
src, out = sys.argv[1], sys.argv[2]
atlas = np.zeros((COLS * CELL, COLS * CELL, 4), np.float64)
for f, fam in enumerate(FAMILY):
    for v in range(3):
        im = np.asarray(Image.open("%s/decal_%s_%d.png" % (src, fam, v + 1)).convert("RGBA")).astype(np.float64) / 255
        pm = np.dstack([im[..., :3] * im[..., 3:4], im[..., 3]])
        small = np.dstack([np.asarray(Image.fromarray((pm[..., c] * 65535).astype(np.uint16).astype(np.int32), "I")
                                      .resize((CELL, CELL), Image.LANCZOS)).astype(np.float64) / 65535 for c in range(4)])
        small = np.clip(small, 0, 1)
        a = small[..., 3:4]
        rgb = np.where(a > 1e-4, small[..., :3] / np.maximum(a, 1e-4), 0)
        i = f * 3 + v
        y, x = (i // COLS) * CELL, (i % COLS) * CELL
        atlas[y:y + CELL, x:x + CELL] = np.dstack([np.clip(rgb, 0, 1), a])
        atlas[y:y + CELL, x:x + CELL][[0, -1], :, 3] = 0   # never bleed into the next cell under bilinear sampling
        atlas[y:y + CELL, x:x + CELL][:, [0, -1], 3] = 0
o = (atlas * 255).round().clip(0, 255).astype(np.uint8)
o[o[..., 3] == 0] = 0
Image.fromarray(o, "RGBA").save(out, "WEBP", lossless=True, quality=100, method=6, exact=True)
chk = np.asarray(Image.open(out).convert("RGBA"))
assert (chk == o).all(), "lossless round trip failed"
print(out, "cells", len(FAMILY) * 3, "bytes", open(out, "rb").read().__len__())
