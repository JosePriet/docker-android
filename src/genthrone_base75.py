# v75: new Crimson Throne base (form I) hull from GPT (owner 2026-12-14: the old base was a recoloured Spartan ship).
#   python3 -I src/genthrone_base75.py <gpt crimson_throne.png>
# Writes (lossless WebP, exact) work/modart/crimson_throne.webp, crimson_throne_glow_e.webp, crimson_throne_glow_l.webp
# and prints the ModFxData rows (LIGHTS / NAV / DMG / RADIUS via src/genfxdata.py analyse()) for a hand edit.
# Hull: GPT's hull body is alpha 252-253; alpha >= 248 is snapped to 255 so the hull is solid, RGB under alpha 0 cleared.
# Glow masks (RGB on black, additive, like import_v30): the hull's own emissive orange pixels, weighted by how hot they
# are, copied (never invented); the brass pad rings are left out. Engines (glow_e) = blobs in the stern 10% (the four
# nozzle grilles), the rest = lights (glow_l).
import os, sys, io
import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
OUT = os.path.join(ROOT, 'work', 'modart')


def save(arr, mode, name):
    im = Image.fromarray(arr, mode)
    p = os.path.join(OUT, name)
    im.save(p, 'WEBP', lossless=True, quality=100, method=6, exact=True)
    back = np.asarray(Image.open(p).convert(mode))
    assert (back == arr).all(), name
    print(name, os.path.getsize(p))


src = np.asarray(Image.open(sys.argv[1]).convert('RGBA')).copy()
assert src.shape == (1024, 1024, 4)
al = src[..., 3]
al[al >= 248] = 255
src[al == 0, :3] = 0
save(src, 'RGBA', 'crimson_throne.webp')

f = src.astype(np.float32)
r, g, b = f[..., 0], f[..., 1], f[..., 2]
# emissive amber: red near max, green well up, blue low; heat 0..1 from green (amber -> yellow core)
hot = (al > 128) & (r > 190) & (g > 80) & (b < 140) & (r - b > 110)
heat = np.clip((g - 70) / 110.0, 0, 1) * np.clip((r - 170) / 60.0, 0, 1)
heat[~hot] = 0
# brass turret-pad rings are metal, not lights: clear them (pad centres = ModHardpoints crimson_throne, per mille)
yy, xx = np.mgrid[0:1024, 0:1024]
PADS = (-121, -155, 121, -155, -133, -34, 133, -34, -130, 214, 130, 214)
for px, py in zip(PADS[0::2], PADS[1::2]):
    heat[(xx - (512 + px * 1.024)) ** 2 + (yy - (512 + py * 1.024)) ** 2 < 28 ** 2] = 0
# keep only blobs with real emissive mass (drops stray rust highlights)
lab, k = ndimage.label(heat > 0, structure=np.ones((3, 3)))
keep = np.zeros(heat.shape, bool)
H = heat.shape[0]
eng = np.zeros(heat.shape, bool)
for i, sl in enumerate(ndimage.find_objects(lab)):
    m = lab[sl] == i + 1
    if m.sum() < 12:
        continue
    keep[sl] |= m
    cy = (sl[0].start + sl[0].stop) / 2.0
    if cy > H * 0.90 and sl[0].stop - sl[0].start < H * 0.15:   # nozzles sit at the very stern on this hull
        eng[sl] |= m
# 1 px soft edge so the additive glow does not alias
w = ndimage.grey_dilation(np.where(keep, heat, 0), size=(3, 3)) * 0.5
w = np.maximum(w, np.where(keep, heat, 0))
engz = ndimage.binary_dilation(eng, iterations=1)
lit = (src[..., :3].astype(np.float32) * w[..., None]).astype(np.uint8)
e = np.where(engz[..., None], lit, 0).astype(np.uint8)
l = np.where(engz[..., None], 0, lit).astype(np.uint8)
save(e, 'RGB', 'crimson_throne_glow_e.webp')
save(l, 'RGB', 'crimson_throne_glow_l.webp')
print('engine px', int((e.max(axis=2) > 0).sum()), 'light px', int((l.max(axis=2) > 0).sum()))

# ModFxData rows from the same analyser genfxdata.py uses
code = open(os.path.join(ROOT, 'src', 'genfxdata.py')).read()
ns = {'np': np, 'Image': Image, 'ImageFilter': __import__('PIL.ImageFilter', fromlist=['x'])}
exec(code[code.index('def analyse'):code.index('def jf')], ns)
eng_, li, nav, dmg, rad = ns['analyse'](os.path.join(OUT, 'crimson_throne.webp'))
fmt = lambda v: 'new float[]{' + ', '.join('%sf' % x for x in v) + '}'
print('ENGINES(scan)', fmt([x for t in eng_ for x in t]))
print('LIGHTS', fmt([x for t in li for x in t]))
print('NAV', fmt(nav))
print('DMG', fmt([x for t in dmg for x in t]))
print('RADIUS', rad)
