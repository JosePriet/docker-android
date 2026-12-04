# Damage states / hand-drawn wrecks (owner 2026-11-30, route W2): integrates GPT wreck variants into the game.
#   python3 -I scripts/wreck_pack.py <art> <hull canvas px> <dir with wreck_<art>_v1..v3.png [+ wreck_<art>_debris.png]>
# Each GPT image is one whole variant: the broken ship on the hull's canvas, pieces separated by transparent gaps.
# Per variant: one downscale to the hull canvas (Lanczos, premultiplied), pieces = alpha islands (specks under 0.5% of
# the hull area are dropped), ordered bow (top) to stern. Each piece is cropped to its box (other pieces cleared) and the
# boxes are shelf-packed into one power-of-two atlas, written lossless as work/packart/modart/wreck_<art>_v<k>.webp.
# The debris sheet (4 x 2 chunks) is only fitted to the canvas: work/packart/modart/wreck_<art>_debris.webp.
# Metadata goes to work/wreckdata.json; ModWreckData.java is regenerated from it (all hulls) every run.
# work/packart is NOT in the APK (owner 2026-11-30: the APK stays under 90 MB). It ships as a build-independent asset
# pack through the in-game updater: python3 -I tools/updates/pack_build.py work/packart out/wrecks-<n>.zip --id wrecks-<n> --build 0
# Without the pack the game keeps the generic break-up (ModWreck.breakUpVariant returns null when the atlas is missing).
import json, os, sys
import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
ART, CANVAS, SRC = sys.argv[1], int(sys.argv[2]), sys.argv[3]
MODART = os.path.join(ROOT, "work", "packart", "modart")   # asset pack folder, not shipped in the APK
os.makedirs(MODART, exist_ok=True)
DB = os.path.join(ROOT, "work", "wreckdata.json")
JAVA = os.path.join(ROOT, "src", "java", "fr", "testudo", "spacecorsair", "mod", "ModWreckData.java")
PAD, MASK = 2, 16


def fit(path):
    im = np.asarray(Image.open(path).convert("RGBA")).astype(np.float64) / 255
    if im.shape[0] != CANVAS or im.shape[1] != CANVAS:
        assert im.shape[0] >= CANVAS, "never upscale: %s is %d px" % (path, im.shape[0])
        pm = np.dstack([im[..., :3] * im[..., 3:4], im[..., 3]])
        pm = np.dstack([np.asarray(Image.fromarray(pm[..., c].astype(np.float32), "F").resize((CANVAS, CANVAS), Image.LANCZOS))
                        for c in range(4)]).astype(np.float64)
        pm = np.clip(pm, 0, 1)
        a = pm[..., 3:4]
        im = np.dstack([np.where(a > 1e-4, pm[..., :3] / np.maximum(a, 1e-4), 0), a])
    o = (np.clip(im, 0, 1) * 255).round().astype(np.uint8)
    o[o[..., 3] == 0] = 0
    return o


def save(arr, name):
    p = os.path.join(MODART, name + ".webp")
    Image.fromarray(arr, "RGBA").save(p, "WEBP", lossless=True, quality=100, method=6, exact=True)
    assert (np.asarray(Image.open(p).convert("RGBA")) == arr).all(), "lossless round trip failed: " + p
    return os.path.getsize(p)


def pot(n):
    p = 1
    while p < n: p *= 2
    return p


def variant(k, img):
    a = img[..., 3] > 16
    lab, n = ndimage.label(a, structure=np.ones((3, 3)))
    sizes = ndimage.sum(a, lab, range(1, n + 1))
    keep = [i + 1 for i in range(n) if sizes[i] >= a.sum() * 0.005]
    pieces = []
    for li in keep:
        m = lab == li
        ys, xs = np.nonzero(m)
        pieces.append((ys.mean(), li, ys.min(), ys.max() + 1, xs.min(), xs.max() + 1))
    pieces.sort()
    # grow every island by 2 px into the cleared gap so the anti-aliased rim stays with its piece
    grown = {}
    for _, li, *_r in pieces:
        grown[li] = ndimage.binary_dilation(lab == li, iterations=PAD)
    crops = []
    for _, li, y0, y1, x0, x1 in pieces:
        y0, x0, y1, x1 = max(0, y0 - PAD), max(0, x0 - PAD), min(CANVAS, y1 + PAD), min(CANVAS, x1 + PAD)
        own = grown[li][y0:y1, x0:x1]
        c = img[y0:y1, x0:x1].copy()
        c[~own] = 0
        crops.append((c, (y0, y1, x0, x1)))
    # skyline packing (bottom-left), tallest first, atlas width = canvas, 2 px between boxes. Shelf packing wasted the
    # space beside a tall piece (graywall v3 needed 1024 x 2048; skyline fits it in 1024 x 1024).
    order = sorted(range(len(crops)), key=lambda i: -crops[i][0].shape[0])
    W = CANVAS
    sky = np.zeros(W, np.int64)
    at = [None] * len(crops)
    for i in order:
        h, w = crops[i][0].shape[:2]
        best = None
        for x in range(0, W - w + 1):
            y = int(sky[x:x + w].max())
            if best is None or y < best[0]: best = (y, x)
        y, x = best
        at[i] = (y, x)
        sky[x:min(W, x + w + 2)] = y + h + 2
    H = pot(int(max(at[i][0] + crops[i][0].shape[0] for i in range(len(crops)))))
    atlas = np.zeros((H, W, 4), np.uint8)
    out = []
    for i, (c, (y0, y1, x0, x1)) in enumerate(crops):
        ay, ax = at[i]
        atlas[ay:ay + c.shape[0], ax:ax + c.shape[1]] = c
        sub = c[..., 3] > 16
        hh, ww = sub.shape
        mask = 0
        for gy in range(MASK):
            for gx in range(MASK):
                cell = sub[gy * hh // MASK:max(gy * hh // MASK + 1, (gy + 1) * hh // MASK), gx * ww // MASK:max(gx * ww // MASK + 1, (gx + 1) * ww // MASK)]
                if cell.size and cell.mean() > 0.85: mask |= 1 << (gy * MASK + gx)
        out.append({"canvas": [x0 / CANVAS, y0 / CANVAS, x1 / CANVAS, y1 / CANVAS],
                    "atlas": [ax / W, ay / H, (ax + c.shape[1]) / W, (ay + c.shape[0]) / H],
                    "mask": "%064x" % mask})
    size = save(atlas, "wreck_%s_v%d" % (ART, k))
    print("v%d: %d pieces, atlas %dx%d, %d bytes" % (k, len(out), W, H, size))
    return out


db = json.load(open(DB)) if os.path.exists(DB) else {}
entry = {"variants": [], "debris": False}
for k in (1, 2, 3):
    p = os.path.join(SRC, "wreck_%s_v%d.png" % (ART, k))
    if os.path.exists(p): entry["variants"].append(variant(k, fit(p)))
dp = os.path.join(SRC, "wreck_%s_debris.png" % ART)
if os.path.exists(dp):
    print("debris:", save(fit(dp), "wreck_%s_debris" % ART), "bytes")
    entry["debris"] = True
assert entry["variants"], "no variants found in " + SRC
assert all(os.path.exists(os.path.join(SRC, "wreck_%s_v%d.png" % (ART, k))) for k in range(1, len(entry["variants"]) + 1)), "variants must run v1, v2(, v3) without gaps"
db[ART] = entry
json.dump(db, open(DB, "w"), indent=1, sort_keys=True)

# ------------------------------------------------------------------ ModWreckData.java (generated)
L = ["package fr.testudo.spacecorsair.mod;", "",
     "/** GENERATED by scripts/wreck_pack.py from work/wreckdata.json: do not edit. Hand-drawn wreck variants per hull art. */",
     "final class ModWreckData {", "    private ModWreckData() {}", "",
     "    /** One piece: canvas box {u0, v0, u1, v1} on the hull canvas, atlas box in wreck_<art>_v<k>, 16 x 16 solid mask (4 longs, row-major). */",
     "    static final class Piece {", "        final float[] canvas, atlas;", "        final long[] mask;",
     "        Piece(float[] c, float[] a, long[] m) { canvas = c; atlas = a; mask = m; }",
     "        /** True when (fu, fv), fractions of the piece box, lies on solid hull (decals stay off the breaks). */",
     "        boolean solid(float fu, float fv) {",
     "            int gx = (int) (fu * 16), gy = (int) (fv * 16);",
     "            if (!(fu >= 0 && fv >= 0)) return false;   // (int) truncates toward 0: -0.05 would land in cell 0",
     "            if (gx > 15 || gy > 15) return false;",
     "            int b = gy * 16 + gx;",
     "            return (mask[3 - b / 64] >>> (b % 64) & 1L) != 0;",
     "        }", "    }", "",
     "    static final class Hull {", "        final Piece[][] variants;", "        final boolean debris;",
     "        Hull(Piece[][] v, boolean d) { variants = v; debris = d; }", "    }", "",
     "    static final java.util.HashMap<String, Hull> HULLS = new java.util.HashMap<String, Hull>();", "",
     "    private static float[] f(float... v) { return v; }", "",
     "    private static long[] m(String hex) {",
     "        long[] r = new long[4];",
     "        for (int i = 0; i < 4; i++)   // no Long.parseUnsignedLong: API 26+",
     "            r[i] = Long.parseLong(hex.substring(i * 16, i * 16 + 8), 16) << 32 | Long.parseLong(hex.substring(i * 16 + 8, i * 16 + 16), 16);",
     "        return r;", "    }", "", "    static {"]
for art in sorted(db):
    e = db[art]
    vs = []
    for v in e["variants"]:
        ps = ["new Piece(f(%s), f(%s), m(\"%s\"))" % (", ".join("%.5ff" % x for x in p["canvas"]), ", ".join("%.5ff" % x for x in p["atlas"]), p["mask"]) for p in v]
        vs.append("new Piece[] {\n                " + ",\n                ".join(ps) + "}")
    L.append("        HULLS.put(\"%s\", new Hull(new Piece[][] {\n            %s}, %s));" % (art, ",\n            ".join(vs), "true" if e["debris"] else "false"))
L += ["    }", "}", ""]
open(JAVA, "w").write("\n".join(L))
print("ModWreckData.java:", len(db), "hulls")
