#!/usr/bin/env python3
"""Ironclad capital (Crucible, ironclad_capital_1) stern-vent animation frames, made from the hull art itself
(owner note 2026-12-08, Hull Redo Review: "the propulsion system could have a short animation that shows those vents
opening to allow the fuel inside to burn and visually show the effect of the engine's fire").

Writes, all 1024x1024 RGBA lossless WebP on the hull canvas (drawn over the hull by ModVents):
  <art>_vent_01..06      alpha-blended louvre layer, openness 1/6..6/6: each slat folds toward its lip (hinge), the
                         revealed rows show the dark burner throat
  <art>_ventfire_01..06  additive fire seen through the gaps of the matching louvre frame
  <art>_ventglow         additive soft bloom over the three vents (flicker layer)
Run: python3 -I scripts/gen_vent_anim.py   (from the repo root)"""
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ART = 'ironclad_capital_1'
SRC = f'work/modart/{ART}.webp'
OUT = 'work/modart'
FRAMES = 6
FOLD = 0.82          # slat face lost when fully open (edge-on louvre)
SS = 4               # polygon supersampling
# grille slat areas (hull px), measured on the 1024 canvas; right = left mirrored about x 511.5
VENTS = {
    'L': [(379, 792), (449, 792), (449, 858), (395, 858)],
    'C': [(486, 832), (539, 832), (538, 880), (533, 889), (492, 889), (487, 880)],
}
VENTS['R'] = [(1023 - x, y) for x, y in VENTS['L']]
THROAT = np.array([16, 11, 9], np.float32)


def poly_mask(pts):
    m = Image.new('L', (1024 * SS, 1024 * SS), 0)
    ImageDraw.Draw(m).polygon([(x * SS, y * SS) for x, y in pts], fill=255)
    return np.array(m.resize((1024, 1024), Image.LANCZOS)).astype(np.float32) / 255.0


def slats(lum, mask):
    """Slat row runs [a, b] (b = lip) from the masked row-mean luminance (gaps are the dark rows)."""
    rows = np.where(mask.max(1) > 0.5)[0]
    y0, y1 = rows.min(), rows.max()
    prof = np.array([lum[y][mask[y] > 0.5].mean() for y in range(y0, y1 + 1)])
    out, a = [], None
    for i, v in enumerate(prof):
        y = y0 + i
        if v >= 30 and a is None:
            a = y
        if (v < 30 or y == y1) and a is not None:
            b = y if v >= 30 else y - 1
            if b - a >= 2:
                lip = a + int(np.argmax(prof[a - y0:b - y0 + 1]))
                out.append((a, max(lip, b)))
            a = None
    return out, y0, y1


def main():
    hull = np.array(Image.open(SRC).convert('RGBA')).astype(np.float32)
    lum = hull[..., :3] @ np.array([0.299, 0.587, 0.114], np.float32)
    rng = np.random.default_rng(68)
    noise = np.array(Image.fromarray((rng.random((64, 64)) * 255).astype(np.uint8)).resize((1024, 1024), Image.BICUBIC)).astype(np.float32) / 255.0
    grille = {k: poly_mask(p) for k, p in VENTS.items()}
    runs = {k: slats(lum, m) for k, m in grille.items()}
    for k, (r, a, b) in runs.items():
        print(k, 'rows', a, b, 'slats', len(r), r)
    xs = np.arange(1024, dtype=np.float32)
    for f in range(1, FRAMES + 1):
        o = f / FRAMES
        lay = np.zeros((1024, 1024, 4), np.float32)
        fire = np.zeros((1024, 1024), np.float32)
        for k, m in grille.items():
            r, y0, y1 = runs[k]
            cols = np.where(m.max(0) > 0)[0]
            cx, half = (cols.min() + cols.max()) / 2.0, (cols.max() - cols.min()) / 2.0
            gap_rows = []
            prev = y0 - 1
            for a, lip in r:
                t = a - 0.5 + (lip - a + 1) * (1 - (1 - FOLD * o))   # folded slat starts here
                ta = int(np.ceil(t))
                for y in range(prev + 1, lip + 1):
                    if y >= ta:
                        u = (y - t) / max(lip + 0.5 - t, 0.5)          # 0..1 down the folded face
                        sy = int(round(a + u * (lip - a)))
                        shade = 1.0 - 0.35 * o * (1 - u)                 # the tilted face catches less light
                        lay[y, :, :3] = np.where(m[y][:, None] > 0, hull[sy, :, :3] * shade, lay[y, :, :3])
                    else:
                        gap_rows.append(y)
                prev = lip
            gap_rows += list(range(prev + 1, y1 + 1))
            for y in gap_rows:
                lay[y, :, :3] = np.where(m[y][:, None] > 0, THROAT, lay[y, :, :3])
                # fire: hotter toward the vent's centre line and its stern end, tongues from the noise
                hx = np.clip(1 - np.abs(xs - cx) / (half + 1), 0, 1) ** 0.6
                hy = 0.55 + 0.45 * (y - y0) / max(y1 - y0, 1)
                fire[y] = np.maximum(fire[y], m[y] * hx * hy * (0.6 + 0.6 * noise[y]) * (o ** 0.6))
            for y in range(y0, y1 + 1):
                lay[y, :, 3] = np.maximum(lay[y, :, 3], m[y] * 255)
        Image.fromarray(np.clip(lay, 0, 255).astype(np.uint8), 'RGBA').save(f'{OUT}/{ART}_vent_{f:02d}.webp', lossless=True)
        fi = np.clip(fire, 0, 1)
        rgb = np.stack([255 * np.ones_like(fi), 90 + 150 * fi ** 1.5, 30 + 120 * np.clip(fi - 0.6, 0, 1)], -1)
        alpha = 255 * np.clip(fi * 1.25, 0, 1)
        rgb[alpha < 1] = 0
        Image.fromarray(np.dstack([rgb, alpha]).astype(np.uint8), 'RGBA').save(f'{OUT}/{ART}_ventfire_{f:02d}.webp', lossless=True)
    # bloom: the three grilles blurred out, a little past the stern edge
    g = Image.fromarray((np.clip(sum(grille.values()), 0, 1) * 255).astype(np.uint8))
    b = np.array(g.filter(ImageFilter.GaussianBlur(14))).astype(np.float32) / 255.0
    b = np.clip(b * 1.6, 0, 1) * 0.85
    rgb = np.stack([255 * np.ones_like(b), 110 + 90 * b, 40 + 30 * b], -1)
    alpha = 255 * b
    rgb[alpha < 1] = 0
    Image.fromarray(np.dstack([rgb, alpha]).astype(np.uint8), 'RGBA').save(f'{OUT}/{ART}_ventglow.webp', lossless=True)


main()
