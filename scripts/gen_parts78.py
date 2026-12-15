#!/usr/bin/env python3
"""FX item 4 (moving parts, v78b): round cutouts of the spinning / swivelling parts, cut from each hull's own art.
Usage: python3 -I scripts/gen_parts78.py   (run from the repo root; writes work/modart/<art>_part<k>.webp, lossless)
Rows must match ModParts' SPIN rows (generated from the same spec) (u, v, r on the 1024 canvas), in table order."""
from PIL import Image, ImageDraw
SPIN = {
    "cap_ironclad": [[0.184, 0.199, 0.067], [0.816, 0.199, 0.067], [0.17, 0.77, 0.067], [0.83, 0.77, 0.067]],
    "cap_helion": [[0.2171, 0.527, 0.1586], [0.7545, 0.527, 0.1586]],
    "warden_titan_1": [[0.3435, 0.855, 0.061], [0.6565, 0.855, 0.061]],
}
SPAR = {"cap_helion": 0.022}   # half height of the spar band, canvas fraction


def main():
    import json, sys
    rows = json.load(open(sys.argv[1])) if len(sys.argv) > 1 else None
    spin = rows if rows else SPIN
    for art, parts in spin.items():
        im = Image.open("work/modart/%s.webp" % art).convert("RGBA")
        N = im.width
        for k, (u, v, r) in enumerate(parts):
            R = int(round(r * N))
            cx, cy = int(round(u * N)), int(round(v * N))
            box = (cx - R, cy - R, cx + R, cy + R)
            c = im.crop(box)
            S = 4   # anti-aliased round mask
            m = Image.new("L", (2 * R * S, 2 * R * S), 0)
            ImageDraw.Draw(m).ellipse((S, S, 2 * R * S - S, 2 * R * S - S), fill=255)
            m = m.resize((2 * R, 2 * R), Image.LANCZOS)
            if art in SPAR:   # solar discs: the spar toward the hull is redrawn by ModParts (STATIC row), so the cutout gets
                hb = int(round(SPAR[art] * N))   # the clean opposite spoke mirrored over it, or the spar would turn with the disc
                side = 1 if u < 0.5 else -1
                band = c.crop((0, R - hb, 2 * R, R + hb)).transpose(Image.FLIP_LEFT_RIGHT)
                half = band.crop((R, 0, 2 * R, 2 * hb)) if side > 0 else band.crop((0, 0, R, 2 * hb))
                c.paste(half, (R, R - hb) if side > 0 else (0, R - hb))
            a = c.split()[3]
            from PIL import ImageChops
            c.putalpha(ImageChops.multiply(a, m))
            out = "work/modart/%s_part%d.webp" % (art, k)
            c.save(out, "WEBP", lossless=True, quality=100, method=6)
            print(out, c.size)
if __name__ == "__main__":
    main()
