# v89: glow masks (RGB on black, additive) for redrawn Spartan stage art: the sprite's own emissive blue pixels,
# weighted by brightness (copied, never invented). Engines (glow_e) = light blobs in the stern 12% of the hull's height.
#   python3 -I src/glow_spartan48.py work/packart_stages/modart verdant_stage4 verdant_stage5 ...
import os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

D = sys.argv[1]
for name in sys.argv[2:]:
    a = np.asarray(Image.open(os.path.join(D, name + '.webp')).convert('RGBA'))
    f = a.astype(np.float32); r, g, b, al = f[..., 0], f[..., 1], f[..., 2], f[..., 3]
    w = np.clip((b - 150) / 90.0, 0, 1) * np.clip((b - r - 70) / 80.0, 0, 1)
    w[~((al > 128) & (b > 170) & (b - r > 90))] = 0
    lab, k = ndimage.label(w > 0, structure=np.ones((3, 3)))
    ys = np.nonzero(al.max(axis=1) > 64)[0]; top, bot = ys.min(), ys.max()
    keep = np.zeros(w.shape, bool); eng = np.zeros(w.shape, bool)
    for i, sl in enumerate(ndimage.find_objects(lab)):
        m = lab[sl] == i + 1
        if m.sum() < 12:
            continue
        keep[sl] |= m
        if (sl[0].start + sl[0].stop) / 2.0 > bot - 0.12 * (bot - top):
            eng[sl] |= m
    w = np.where(keep, w, 0)
    w = np.maximum(w, ndimage.grey_dilation(w, size=(3, 3)) * 0.5); w[al < 64] = 0
    lit = (f[..., :3] * w[..., None]).astype(np.uint8)
    engz = ndimage.binary_dilation(eng, iterations=1)
    for suf, arr in (('_glow_e', np.where(engz[..., None], lit, 0)), ('_glow_l', np.where(engz[..., None], 0, lit))):
        arr = arr.astype(np.uint8); p = os.path.join(D, name + suf + '.webp')
        Image.fromarray(arr, 'RGB').save(p, 'WEBP', lossless=True, quality=100, method=6, exact=True)
        assert (np.asarray(Image.open(p).convert('RGB')) == arr).all()
    print(name, 'engine px', int(engz.sum()), 'light px', int((keep & ~engz).sum()))
