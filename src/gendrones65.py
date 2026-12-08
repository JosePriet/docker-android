# v65 Spartan drone boats (owner picks 2026-12-02; spec space-corsair/proposals/ability-picks/specs/spartan-drones.md, follow-up
# q6 A: "code goes in now with feathers cut from the current stage art; GPT art replaces them when it lands").
#   python3 -I src/gendrones65.py work/packart_stages/modart [preview.png]
# Cuts drone parts out of the refit-stage sprites (1024 px canvas kept, like genwings47.py, so a part drawn at the hull's
# size and position lines up with the hull) and writes the hull without them:
#   <art>_stage<s>_dhull[_glow_e|_glow_l]   hull with the drone parts cut out
#   <art>_stage<s>_d<k>[_glow_l]           drone part k (k = 0.. in launch order; even = left, odd = right)
# Mantis s3/s4: one feather pair (the s5 wing cut line). Mantis s5: pair 1 = the existing stage5 wingL/R (ModWings),
# pair 2 = the outer mid-side feather band, cut from <art>_stage5_hull. Verdant s1-s3: one wing (left outer pod),
# s4: two wings (the s5 wing cut line). Verdant s5 uses the existing wingL/R.
# Each part keeps OVERLAP px of hull past the cut so the seam stays covered while it sits in place.
# Prints the part centres (px) for ModDrones.CENTRE.
import os, sys
import numpy as np
from PIL import Image

ART = sys.argv[1]
OVERLAP = 10


def load(n):
    p = os.path.join(ART, n + '.webp')
    return np.asarray(Image.open(p).convert('RGBA')).astype(float) if os.path.exists(p) else None


def save(arr, n):
    Image.fromarray(np.clip(arr, 0, 255).astype(np.uint8), 'RGBA').save(os.path.join(ART, n + '.webp'), 'WEBP', lossless=True, quality=100, method=6, exact=True)


N = 1024
Y, X = np.mgrid[:N, :N].astype(float)
XR = N - 1 - X
LEFT = X < N / 2


def line_side(x1, y1, x2, y2, xx):
    ln = float(np.hypot(x2 - x1, y2 - y1))
    return ((x2 - x1) * (Y - y1) - (y2 - y1) * (xx - x1)) / ln   # > 0: below-left of the line (outer rear)


def wingcut(x1, y1, x2, y2, shift=0):
    """Left/right masks (with overlap) and the exact outer masks of the genwings47 cut line, moved shift px inward."""
    sl, sr = line_side(x1, y1, x2, y2, X) + shift, line_side(x1, y1, x2, y2, XR) + shift
    return (sl > 0) & LEFT, (sr > 0) & ~LEFT, (sl > -OVERLAP) & LEFT, (sr > -OVERLAP) & ~LEFT


def band(x1, y1, x2, y2, y0, y3):
    """Left of the line (x1,y1)-(x2,y2) between rows y0..y3 (mirrored right)."""
    def m(xx, ov):
        xl = x1 + (x2 - x1) * (Y - y1) / float(y2 - y1)
        return (xx < xl + ov) & (Y >= y0 - ov) & (Y <= y3 + ov)
    return m(X, 0) & LEFT, m(XR, 0) & ~LEFT, m(X, OVERLAP) & LEFT, m(XR, OVERLAP) & ~LEFT


MANTIS = (236, 600, 480, 931)
VERDANT = (178, 540, 440, 947)
# (art, stage, source, cut, parts): parts = 'pair' (left + right) or 'left' (left only, the right one stays on the hull)
JOBS = [
    ('mantis', 3, 'mantis_stage3', wingcut(*MANTIS, shift=55), 'pair'),
    ('mantis', 4, 'mantis_stage4', wingcut(*MANTIS, shift=55), 'pair'),
    ('mantis', 5, 'mantis_stage5_hull', band(372, 330, 338, 660, 330, 660), 'pair'),
    ('verdant', 1, 'verdant_stage1', band(226, 0, 226, 1023, 330, 880), 'left'),
    ('verdant', 2, 'verdant_stage2', band(226, 0, 226, 1023, 330, 880), 'left'),
    ('verdant', 3, 'verdant_stage3', band(226, 0, 226, 1023, 330, 880), 'left'),
    ('verdant', 4, 'verdant_stage4', wingcut(*VERDANT, shift=35), 'pair'),
]
prev = []
for art, st, src, (outL, outR, keepL, keepR), parts in JOBS:
    base = load(src)
    if base is None:
        print('missing', src)
        continue
    hullname = art + '_stage%d_dhull' % st
    if parts == 'left':
        outR = np.zeros_like(outR)
    k0 = 2 if (art == 'mantis' and st == 5) else 0   # mantis s5: parts 0/1 are the stage5 wingL/R
    for suffix in ('', '_glow_e', '_glow_l'):
        srcimg = load(src + suffix)
        if srcimg is None:
            continue
        hull = srcimg.copy(); hull[outL | outR, 3] = 0
        save(hull, hullname + suffix)
        if suffix == '_glow_e':
            continue   # engines stay on the hull part
        pl = srcimg.copy(); pl[~keepL, 3] = 0
        save(pl, art + '_stage%d_d%d' % (st, k0) + suffix)
        if parts == 'pair':
            pr = srcimg.copy(); pr[~keepR, 3] = 0
            save(pr, art + '_stage%d_d%d' % (st, k0 + 1) + suffix)
    a = base[..., 3] > 8
    for nm, m in (('L', outL), ('R', outR)):
        mm = m & a
        if mm.sum() == 0:
            continue
        print('%s s%d %s centre %.0f %.0f px %d' % (art, st, nm, X[mm].mean(), Y[mm].mean(), mm.sum()))
    prev.append((src, hullname, art + '_stage%d_d%d' % (st, k0)))
for art in ('mantis', 'verdant'):   # s5 wings (existing parts): centres only
    for nm in ('wingL', 'wingR'):
        w = load(art + '_stage5_' + nm)
        if w is not None:
            m = w[..., 3] > 8
            print('%s s5 %s centre %.0f %.0f' % (art, nm, X[m].mean(), Y[m].mean()))
if len(sys.argv) > 2:
    tiles = []
    for src, h, d in prev:
        row = []
        for n in (src, h, d):
            im = Image.open(os.path.join(ART, n + '.webp')).convert('RGBA')
            bg = Image.new('RGBA', im.size, (40, 40, 60, 255)); bg.alpha_composite(im)
            row.append(bg.resize((256, 256)))
        tiles.append(row)
    sheet = Image.new('RGB', (768, 256 * len(tiles)))
    for r, row in enumerate(tiles):
        for c, t in enumerate(row):
            sheet.paste(t.convert('RGB'), (c * 256, r * 256))
    sheet.save(sys.argv[2])
