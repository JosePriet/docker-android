# v89: round-4 Verdant s4/s5 (owner Keep 2026-12-13, new design with an outer gun pod on each side) replaces the old
# sprites, so the genwings47 / gendrones65 diagonal cut lines no longer fit. The movable part is now the whole outer
# pod: a vertical cut at x = CUT (left; mirrored right) between rows Y0..Y1. Parts keep OVERLAP px of hull past the
# cut so the seam stays covered (parts draw under the hull).
#   python3 -I src/genverdant48.py work/packart_stages/modart
# Writes verdant_stage5_hull[_glow_e|_glow_l], verdant_stage5_wingL/R[_glow_l] (ModWings) and verdant_stage4_dhull
# [_glow_e|_glow_l], verdant_stage4_d0/d1[_glow_l] (ModDrones). Prints ModWings.PIVOT and ModDrones.CENTRE rows.
import os, sys
import numpy as np
from PIL import Image

ART = sys.argv[1]
OVERLAP = 12
CUTS = {5: (206, 340, 830), 4: (205, 340, 830)}   # stage: (CUT x, Y0, Y1) of the left pod
N = 1024
Y, X = np.mgrid[:N, :N]
XR = N - 1 - X


def load(n):
    p = os.path.join(ART, n + '.webp')
    if not os.path.exists(p):
        return None
    im = Image.open(p)
    return np.asarray(im.convert('RGBA' if im.mode == 'RGBA' else 'RGB')).copy()


def save(arr, n):
    mode = 'RGBA' if arr.shape[2] == 4 else 'RGB'
    p = os.path.join(ART, n + '.webp')
    Image.fromarray(arr, mode).save(p, 'WEBP', lossless=True, quality=100, method=6, exact=True)
    assert (np.asarray(Image.open(p).convert(mode)) == arr).all(), n


def clear(arr, m):
    out = arr.copy()
    if out.shape[2] == 4:
        out[m, 3] = 0; out[out[..., 3] == 0, :3] = 0
    else:
        out[m] = 0
    return out


for st, (cut, y0, y1) in CUTS.items():
    rows = (Y >= y0) & (Y <= y1)
    outL = (X < cut) & rows; outR = (XR < cut) & rows
    keepL = (X < cut + OVERLAP) & (Y >= y0 - OVERLAP) & (Y <= y1 + OVERLAP) & (X < N // 2)
    keepR = (XR < cut + OVERLAP) & (Y >= y0 - OVERLAP) & (Y <= y1 + OVERLAP) & (X >= N // 2)
    src = 'verdant_stage%d' % st
    hull_n = 'verdant_stage5_hull' if st == 5 else 'verdant_stage4_dhull'
    part = ('verdant_stage5_wingL', 'verdant_stage5_wingR') if st == 5 else ('verdant_stage4_d0', 'verdant_stage4_d1')
    for suf in ('', '_glow_e', '_glow_l'):
        a = load(src + suf)
        if a is None:
            continue
        save(clear(a, outL | outR), hull_n + suf)
        if suf == '_glow_e':
            continue   # engines stay on the hull part
        save(clear(a, ~keepL), part[0] + suf)
        save(clear(a, ~keepR), part[1] + suf)
    al = load(src)[..., 3] > 8
    mL, mR = outL & al, outR & al
    top = np.nonzero(mL.any(axis=1))[0].min()
    print('verdant s%d centres {%.0f, %.0f}, {%.0f, %.0f}  pivot {%d, %d}' % (st, X[mL].mean(), Y[mL].mean(), X[mR].mean(), Y[mR].mean(), cut - 6, top + 14))
