#!/usr/bin/env python3
"""Build engine glow masks (<art>_glow_e.webp, 1024x1024 RGBA, same canvas as the hull) from the Gemini engine
sprite sheet (space-corsair/gemini/engine-glow/engine_sprites_sheet1.jpeg, flat #FF00FF background, 2x2:
TL blue round, TR amber round, BL blue slit, BR amber slit). Sprites are un-mixed from the magenta, scaled and
placed at hand-picked engine positions. Run: python3 -I scripts/gen_engine_glow.py <sheet.jpeg>"""
import sys
import numpy as np
from PIL import Image

SHEET = sys.argv[1] if len(sys.argv) > 1 else '/mnt/project-files/space-corsair/gemini/engine-glow/engine_sprites_sheet1.jpeg'
S = 2048 / 768.0
# (quadrant, core anchor in sheet px at 768 scale, extent box around the core: left,up,right,down in 768 px)
SPR = {
    'blue_round': ((0, 0), (192, 190), (110, 100, 110, 160)),
    'amber_round': ((1, 0), (576, 190), (110, 100, 110, 160)),
    'blue_slit': ((0, 1), (192, 565), (120, 80, 120, 170)),
    'amber_slit': ((1, 1), (576, 565), (120, 80, 120, 170)),
}
# art -> (output dir, [(sprite, core x, core y, scale)])
JOBS = {
    'hornet_stage4': ('work/packart_stages/modart', [('blue_round', 461, 885, 0.34), ('blue_round', 564, 885, 0.34)]),
    'ironclad_frigate_1': ('work/modart', [('amber_slit', 512, 858, 0.26)]),
    'ironclad_capital_1': ('work/modart', [('amber_slit', 406, 872, 0.17), ('amber_slit', 511, 891, 0.15),
                                           ('amber_slit', 621, 872, 0.17)]),
}


def sprite(name, sheet):
    (qx, qy), (cx, cy), (l, u, r, d) = SPR[name]
    box = [int((cx - l) * S), int((cy - u) * S), int((cx + r) * S), int((cy + d) * S)]
    a = sheet[box[1]:box[3], box[0]:box[2]].astype(np.float32)
    g = a[..., 1] / 255.0
    drop = 1 - (a[..., 0] if name.startswith('blue') else a[..., 2]) / 255.0  # glow colour lowers R (blue) or B (amber) vs magenta
    al = np.clip(np.maximum(g / 0.85, drop * 1.15), 0, 1)
    mag = np.array([255, 0, 255], np.float32)
    col = (a - (1 - al)[..., None] * mag) / np.maximum(al, 0.03)[..., None]
    col = np.clip(col, 0, 255)
    al[al < 0.02] = 0
    out = np.dstack([col, al * 255]).astype(np.uint8)
    return Image.fromarray(out, 'RGBA'), (int(cx * S) - box[0], int(cy * S) - box[1])


def main():
    sheet = np.array(Image.open(SHEET).convert('RGB'))
    for art, (d, parts) in JOBS.items():
        canvas = np.zeros((1024, 1024, 4), np.float32)  # premultiplied accumulate (additive)
        for name, x, y, sc in parts:
            im, (ax, ay) = sprite(name, sheet)
            im = im.resize((max(1, int(im.width * sc)), max(1, int(im.height * sc))), Image.LANCZOS)
            arr = np.array(im).astype(np.float32)
            px, py = int(x - ax * sc), int(y - ay * sc)
            x0, y0 = max(px, 0), max(py, 0)
            x1, y1 = min(px + arr.shape[1], 1024), min(py + arr.shape[0], 1024)
            t = arr[y0 - py:y1 - py, x0 - px:x1 - px]
            a = t[..., 3:4] / 255.0
            canvas[y0:y1, x0:x1, :3] += t[..., :3] * a
            canvas[y0:y1, x0:x1, 3:4] += t[..., 3:4]
        al = np.clip(canvas[..., 3:4], 0, 255)
        rgb = np.clip(canvas[..., :3] / np.maximum(al / 255.0, 1e-3), 0, 255)
        rgb[al[..., 0] < 1] = 0
        Image.fromarray(np.dstack([rgb, al]).astype(np.uint8), 'RGBA').save(f'{d}/{art}_glow_e.webp', lossless=True)
        print(art, d)


main()
