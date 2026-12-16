# v89: integrates the last GPT batch (2026-12-14, gpt-catchup/27-final-batch + round-6 Comet) owner OK 2026-12-16:
#   python3 -I src/import_gpt_final48.py /mnt/project-files/space-corsair/gpt-catchup
# - Comet stage 2-5 (faces down like the base hull): round 6 s3/s4, final batch s2/s5 (top cleanup)
# - Mantis s5 / Verdant s5 wing splits drawn by GPT (hull + left wing; right wing = mirror) replace the genwings47.py cut.
#   Glow masks rebuilt from the GPT pixels (emissive blue, copied never invented); engines (glow_e) = lights inside the
#   old full-sprite engine mask. Prints the new wing pivots (forward inner corner) for ModWings.PIVOT.
#   Monolith s4 split is NOT used: GPT drew it on the pre-round-2 white s4, not the gold s4 in the game.
# - Foundry Sentinel (secret_ironclad) stripped base + s1-s5 (armour crossfade partner of *_armoured).
# - Phoenix Lance item icon (icon_phoenix_lance, APK).
# GPT PNGs are 1254 px: downscaled once to 1024 (LANCZOS, owner rule 2026-10-24); alpha < 16 cleared, RGB under alpha 0
# cleared; lossless WebP (exact) with a decode check.
import os, sys
import numpy as np
from PIL import Image, ImageOps
from scipy import ndimage

G = sys.argv[1].rstrip('/') + '/'
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
APK = os.path.join(ROOT, 'work', 'modart')
STG = os.path.join(ROOT, 'work', 'packart_stages', 'modart')
FB = G + '27-final-batch/results/'


def prep(path, n=1024):
    im = Image.open(path).convert('RGBA')
    if im.size != (n, n):
        im = im.resize((n, n), Image.LANCZOS)
    a = np.asarray(im).copy()
    a[a[..., 3] < 16, 3] = 0
    a[a[..., 3] == 0, :3] = 0
    return a


def save(arr, d, name, mode='RGBA'):
    p = os.path.join(d, name + '.webp')
    Image.fromarray(arr, mode).save(p, 'WEBP', lossless=True, quality=100, method=6, exact=True)
    assert (np.asarray(Image.open(p).convert(mode)) == arr).all(), name
    print(name, os.path.getsize(p))


def glow(a):
    """Emissive blue lights of a Spartan hull (RGB on black, additive): bright, strongly blue pixels, weighted by brightness."""
    f = a.astype(np.float32); r, g, b, al = f[..., 0], f[..., 1], f[..., 2], f[..., 3]
    hot = (al > 128) & (b > 170) & (b - r > 90)
    w = np.clip((b - 150) / 90.0, 0, 1) * np.clip((b - r - 70) / 80.0, 0, 1)
    w[~hot] = 0
    lab, k = ndimage.label(w > 0, structure=np.ones((3, 3)))
    keep = np.zeros(w.shape, bool)
    for i, sl in enumerate(ndimage.find_objects(lab)):
        m = lab[sl] == i + 1
        if m.sum() >= 12:
            keep[sl] |= m
    w = np.where(keep, w, 0)
    w = np.maximum(w, ndimage.grey_dilation(w, size=(3, 3)) * 0.5)
    w[al < 64] = 0
    return (f[..., :3] * w[..., None]).astype(np.uint8)


# Comet
for s, src in ((2, FB + 'helion/comet/comet_stage2.png'), (3, G + '26-redo-round6/results/helion/comet/comet_stage3.png'),
               (4, G + '26-redo-round6/results/helion/comet/comet_stage4.png'), (5, FB + 'helion/comet/comet_stage5.png')):
    save(prep(src), STG, 'comet_stage%d' % s)

# Wing splits
Y, X = np.mgrid[:1024, :1024]
for art in ('mantis', 'verdant'):
    hull = prep(FB + 'wing-splits/%s/%s_stage5_hull.png' % (art, art))
    wl = prep(FB + 'wing-splits/%s/%s_stage5_wingL.png' % (art, art))
    wl[X >= 512] = 0                       # left wing only
    wr = wl[:, ::-1].copy()
    save(hull, STG, art + '_stage5_hull'); save(wl, STG, art + '_stage5_wingL'); save(wr, STG, art + '_stage5_wingR')
    old_e = np.asarray(Image.open(os.path.join(STG, art + '_stage5_glow_e.webp')).convert('RGB')).max(axis=2) > 0
    eng = ndimage.binary_dilation(old_e, iterations=6)
    gh = glow(hull)
    save(np.where(eng[..., None], gh, 0).astype(np.uint8), STG, art + '_stage5_hull_glow_e', 'RGB')
    save(np.where(eng[..., None], 0, gh).astype(np.uint8), STG, art + '_stage5_hull_glow_l', 'RGB')
    gl = glow(wl)
    save(gl, STG, art + '_stage5_wingL_glow_l', 'RGB'); save(gl[:, ::-1].copy(), STG, art + '_stage5_wingR_glow_l', 'RGB')
    m = wl[..., 3] > 128
    ys, xs = np.nonzero(m)
    top = ys.min()
    band = m[top:top + 40]
    bx = np.nonzero(band.any(axis=0))[0]
    print('%s PIVOT {%d, %d}  wingL bbox x %d-%d y %d-%d' % (art, bx.max() - 8, top + 20, xs.min(), xs.max(), ys.min(), ys.max()))

# Foundry Sentinel stripped
SI = FB + 'ironclad/secret_ironclad/'
save(prep(SI + 'secret_ironclad_stripped.png'), os.path.join(ROOT, 'work', 'packart', 'modart'), 'secret_ironclad_stripped')
for s in range(1, 6):
    save(prep(SI + 'secret_ironclad_stage%d_stripped.png' % s), STG, 'secret_ironclad_stage%d_stripped' % s)

# Phoenix Lance icon (APK, like the other item icons)
save(prep(G + '16-phoenix-lance-icon/results/item_phoenix_lance.png'), APK, 'icon_phoenix_lance')
