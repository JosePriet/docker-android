#!/usr/bin/env python3
"""Renders the two launch-flow movies from the game's own sprites (codex/onboarding/CINEMATIC.md).

  python3 -I render.py REPO STOCK_DRAWABLES OUTDIR [prelude|recovery] [--stills | --sound]

STOCK_DRAWABLES: res/drawable-nodpi-v4 from any built APK (asteroids and star backdrops).
Its sibling ../raw holds the stock sounds.
Needs numpy, scipy, opencv-python-headless and ffmpeg. Captions and Skip are native (ModBriefing): nothing here
is lettered, and the lower fifth stays free of plot action. Shot times equal ModBriefing's.
"""
import math, os, subprocess, sys
from concurrent.futures import ProcessPoolExecutor
import cv2
import numpy as np

W, H, FPS = 1280, 720, 24
cv2.setNumThreads(1)
AMBER, CYAN, RED, FIRE = (1, .68, .22), (.35, .85, 1), (1, .16, .1), (1, .45, .12)
PRELUDE, RECOVERY = [0, 4.5, 9, 13.5], [0, 2.5, 5.5, 8, 11.5, 14.5, 18, 22]
ART = STOCK = None
_c = {}


def memo(f):
    def g(*a):
        k = (f.__name__,) + a
        if k not in _c: _c[k] = f(*a)
        return _c[k]
    return g


def clamp(x, a=0., b=1.): return max(a, min(b, x))
def ease(x): x = clamp(x); return x * x * (3 - 2 * x)
def ramp(t, a, b): return ease((t - a) / (b - a))
def mix(a, b, k): return a + (b - a) * k
def rgb(c): return np.array(c, np.float32)


@memo
def img(name, size=0):
    """Premultiplied RGBA float sprite; `s:` = stock drawable."""
    p = f'{STOCK}/{name[2:]}.png' if name.startswith('s:') else f'{ART}/{name}.webp'
    a = cv2.imread(p, cv2.IMREAD_UNCHANGED)
    if a is None: raise FileNotFoundError(p)
    if a.dtype != np.uint8: a = (a / 257).astype(np.uint8)
    if a.ndim == 2: a = cv2.cvtColor(a, cv2.COLOR_GRAY2BGR)
    if a.shape[2] == 3: a = np.dstack([a, np.full(a.shape[:2], 255, np.uint8)])
    a = cv2.cvtColor(a, cv2.COLOR_BGRA2RGBA).astype(np.float32) / 255
    a[..., :3] *= a[..., 3:]
    return cv2.resize(a, (size, size), interpolation=cv2.INTER_AREA) if size else a


@memo
def cell(name, n, i):
    a = img(name); s = a.shape[0] // n
    return a[i // n * s:(i // n + 1) * s, i % n * s:(i % n + 1) * s].copy()


@memo
def dot(size=128, p=2.2):
    y, x = np.mgrid[:size, :size].astype(np.float32)
    r = np.hypot(x - size / 2 + .5, y - size / 2 + .5) / (size / 2)
    a = np.clip(1 - r, 0, 1) ** p
    return np.dstack([a] * 4)


def put(f, s, x, y, w, rot=0., a=1., tint=None, add=False, h=None, blur=0):
    """Draw s centred at x,y, w px wide (h optional), turned rot degrees clockwise."""
    if a <= .003 or w < .5: return
    h = h or w * s.shape[0] / s.shape[1]
    sx, sy = w / s.shape[1], h / s.shape[0]
    while max(sx, sy) < .5 and min(s.shape[:2]) > 8:
        s = cv2.resize(s, (s.shape[1] // 2, s.shape[0] // 2), interpolation=cv2.INTER_AREA)
        sx, sy = w / s.shape[1], h / s.shape[0]
    c, n = math.cos(math.radians(rot)), math.sin(math.radians(rot))
    ex, ey = (abs(c) * w + abs(n) * h) / 2 + 2 + blur * 3, (abs(n) * w + abs(c) * h) / 2 + 2 + blur * 3
    x0, x1 = max(0, int(x - ex)), min(f.shape[1], int(x + ex) + 1)
    y0, y1 = max(0, int(y - ey)), min(f.shape[0], int(y + ey) + 1)
    if x0 >= x1 or y0 >= y1: return
    u, v = s.shape[1] / 2 - .5, s.shape[0] / 2 - .5
    m = np.float32([[c * sx, -n * sy, x - x0 - c * sx * u + n * sy * v], [n * sx, c * sy, y - y0 - n * sx * u - c * sy * v]])
    o = cv2.warpAffine(s, m, (x1 - x0, y1 - y0), flags=cv2.INTER_LINEAR, borderValue=0)
    if blur: o = cv2.GaussianBlur(o, (0, 0), blur)
    col = o[..., :3] * a
    if tint is not None: col = col * rgb(tint)
    r = f[y0:y1, x0:x1]
    r[:] = r + col if add else r * (1 - o[..., 3:] * a) + col


def glow(f, x, y, w, c, a=1.): put(f, dot(), x, y, w, 0, a, c, True)


def streak(f, x0, y0, x1, y1, w, c, a=1.):
    put(f, dot(), (x0 + x1) / 2, (y0 + y1) / 2, math.hypot(x1 - x0, y1 - y0), math.degrees(math.atan2(y1 - y0, x1 - x0)), a, c, True, h=w)


def beam(f, x0, y0, x1, y1, w, c, a=1.):
    """Even-width beam with soft edges and a white core."""
    k = np.zeros((H, W), np.uint8)
    p, q = (int(x0 * 8), int(y0 * 8)), (int(x1 * 8), int(y1 * 8))
    cv2.line(k, p, q, 255, max(1, int(w)), cv2.LINE_AA, 3)
    g = cv2.GaussianBlur(k, (0, 0), w * 1.2).astype(np.float32) / 255
    f += g[..., None] * rgb(c) * 1.6 * a
    f += (cv2.GaussianBlur(k, (0, 0), max(.6, w * .25)).astype(np.float32) / 255)[..., None] * rgb(c) * .4 * a
    cv2.line(k * 0, p, q, 255, 1)
    k[:] = 0; cv2.line(k, p, q, 255, max(1, int(w * .35)), cv2.LINE_AA, 3)
    f += (k.astype(np.float32) / 255)[..., None] * .8 * a


@memo
def stars(seed, n, big):
    r = np.random.default_rng(seed); f = np.zeros((H * 2, W * 2, 3), np.float32)
    for _ in range(n):
        x, y, b = r.integers(4, W * 2 - 4), r.integers(4, H * 2 - 4), r.random() ** 3
        c = mix(rgb((.7, .8, 1)), rgb((1, .85, .7)), r.random()) * (.25 + b)
        if big and b > .5: glow(f, x, y, 8 + 14 * b, c, .9)
        else: f[y, x] += c; f[y, x + 1] += c * .4
    return f


def sky(cx, cy, z=1., neb=(.35, .06, .05), seed=1, amt=1.):
    """Parallax space: nebula, far and near stars."""
    f = np.zeros((H, W, 3), np.float32) + rgb(neb) * .05
    put(f, img('../packart/modart/bg_nebula_1'), W * .62 - cx * .03, H * .4 - cy * .03, 1700 * z, 20, .55 * amt, neb, True)
    put(f, img('../packart/modart/bg_nebula_2'), W * .3 - cx * .05, H * .65 - cy * .05, 1300 * z, 140, .5 * amt, neb, True)
    for s, n, p, b in ((seed, 1500, .06, 0), (seed + 9, 260, .14, 1)):
        a = stars(s, n, b); m = np.float32([[z, 0, W / 2 - z * (W + cx * p)], [0, z, H / 2 - z * (H + cy * p)]])
        f += cv2.warpAffine(a, m, (W, H), flags=cv2.INTER_LINEAR, borderMode=cv2.BORDER_WRAP)
    return f


def fbm(n, seed, base=4, octs=6):
    r = np.random.default_rng(seed); o = np.zeros((n, n), np.float32); a = 1.
    for k in range(octs):
        g = r.random((base * 2 ** k + 3,) * 2).astype(np.float32)
        o += a * cv2.resize(g, (n, n), interpolation=cv2.INTER_CUBIC); a *= .5
    return o / 2


@memo
def rock(seed, n):
    """Lit, cratered asteroid (key light upper left, as in the ship sprites)."""
    r = np.random.default_rng(seed); y, x = np.mgrid[:n, :n].astype(np.float32) / n * 2 - 1
    th, rad = np.arctan2(y, x), np.hypot(x, y); edge = np.full_like(x, .8)
    for k in range(2, 9): edge += r.normal() * .075 / k ** .7 * np.cos(k * th + r.random() * 6.28)
    q = np.clip(rad / edge, 0, 1); hgt = np.sqrt(1 - q ** 2) * .62 + (fbm(n, seed) - 1) * .2 + (fbm(n, seed + 1, 24, 4) - .95) * .05
    for _ in range(46):
        a, d, s = r.random() * 6.28, r.random() ** .6 * .72, .025 + .15 * r.random() ** 3
        e = np.hypot(x - d * np.cos(a), y - d * np.sin(a)) / s
        hgt += s * (.42 * np.exp(-((e - 1) / .22) ** 2) - .55 * np.clip(1 - e ** 2, 0, 1))
    gy, gx = np.gradient(hgt, 2 / n); nz = 1 / np.sqrt(gx ** 2 + gy ** 2 + 1)
    l = np.clip((gx * .62 + gy * .6 + .5) * nz, 0, 1.3)
    tone = mix(rgb((.36, .33, .32)), rgb((.52, .45, .41)), fbm(n, seed + 2, 5, 4)[..., None])
    c = tone * (.05 + 1.25 * l[..., None]) + rgb((.3, .07, .04)) * np.clip((-gx * .7 - gy * .3) * nz, 0, 1)[..., None] * .5
    al = np.clip((1 - rad / edge) * n / 5, 0, 1)
    return np.dstack([np.clip(c, 0, 1) * al[..., None], al]).astype(np.float32)


def field(f, cx, cy, z, par, n, seed, lo, hi, t, dark=1., blur=0):
    """Tumbling small rocks; par = parallax depth."""
    r = np.random.default_rng(seed)
    for i in range(n):
        x, y, s, sp, k = r.random() * 2200, r.random() * 1300, mix(lo, hi, r.random() ** 2), r.normal() * 14, r.integers(5)
        X = ((x - cx * par) % 2200 - 460 - W / 2) * z + W / 2; Y = ((y - cy * par) % 1300 - 290 - H / 2) * z + H / 2
        put(f, rock(40 + int(k), 220), X, Y, s * z, 0 * sp + r.random() * 30 + t * sp * .3, 1, (dark,) * 3, blur=blur)


REAVER = [(-.1, -.1387), (.1, -.1387), (-.101, .0059), (.101, .0059), (-.102, .0664), (.102, .0664), (-.106, .1807), (.106, .1807)]  # ModCapitalData.mounts
CORV = [.225, .0625, -.1]  # PlayerShipSpecBuilder.getCorvette canonPos / drawableSize


def turn(x, y, rot):
    c, s = math.cos(math.radians(rot)), math.sin(math.radians(rot)); return x * c - y * s, x * s + y * c


def bearing(x0, y0, x1, y1): return math.degrees(math.atan2(x1 - x0, y0 - y1))


def bloodforge(f, x, y, w, rot, aim, t, a=1., dark=1.):
    """Returns turret muzzle points."""
    k = .75 + .25 * math.sin(t * 3)
    for i in range(6):
        ex, ey = turn((i - 2.5) * .062 * w, .455 * w, rot); glow(f, x + ex, y + ey, w * .13, FIRE, .5 * a * k)
    put(f, img('cap_reaver'), x, y, w, rot, a, (dark,) * 3)
    for g in ('e', 'l'): put(f, img('cap_reaver_glow_' + g), x, y, w, rot, (.4 if g == 'e' else .12) * k * a, None, True)
    out = []
    for mx, my in REAVER:
        px, py = turn(mx * w, my * w, rot); px += x; py += y
        b = bearing(px, py, *aim) if aim else rot
        put(f, img('hw_turret_cap_reaver'), px, py, w * .09, b, a, (dark,) * 3)
        c, s = turn(0, -w * .045, b); out.append((px + c, py + s))
    return out


@memo
def corvette_sprite():
    return img('orig_player_ship_corvette')


def corvette(f, x, y, w, rot, aim=None, thrust=1., a=1., t=0., track=1.):
    fl = thrust * (.85 + .15 * math.sin(t * 47))
    for ex in (-.0605, .0566):  # ModFxData CORVETTE nozzles
        for L, wd, c, k in ((.5, .11, (.2, .5, 1), .9), (.28, .055, (.8, .95, 1), 1.)):
            x0, y0 = turn(ex * w, .4 * w, rot); x1, y1 = turn(ex * w, (.42 + L * fl) * w, rot)
            streak(f, x + x0 * .9, y + y0 * .9, x + x1, y + y1, w * wd * 1.4, c, k * a * min(1, fl))
    put(f, corvette_sprite(), x, y, w, rot, a, (1.05,) * 3)
    for g in ('e', 'l'): put(f, img('orig_player_ship_corvette_glow_' + g), x, y, w, rot, (.4 if g == 'e' else .15) * a, None, True)
    for my in CORV:
        px, py = turn(0, my * w, rot)
        put(f, img('turret_autocannon_l'), x + px, y + py, w * .15, mix(rot, bearing(x + px, y + py, *aim), track) if aim else rot, a, (1.2,) * 3)


def shield(f, x, y, w, t, hits, a=1.):
    """Blue bubble. hits = [(time, bearing in degrees)]; the hit side flares."""
    put(f, dot(256, .5), x, y, w, 0, .05 * a, (.2, .5, 1), True)
    put(f, img('vfx_shield_bubble'), x, y, w * 1.27, 0, .35 * a, (.3, .65, 1), True)
    for h, b in hits:
        k = t - h
        if not 0 <= k < .6: continue
        k = 1 - k / .6; dx, dy = turn(0, -w * .47, b)
        put(f, img('vfx_shield_bubble'), x, y, w * 1.27, 0, .9 * k * a, (.4, .75, 1), True)
        glow(f, x + dx, y + dy, w * (.35 + .5 * k), (.45, .8, 1), k * a); glow(f, x + dx, y + dy, w * .22, (1, .8, .7), k * a)
        put(f, cell('fx_sparks_sheet', 4, int((1 - k) * 11.9)), x + dx, y + dy, w * .9, b, k * a, (.7, .9, 1), True)


def boom(f, x, y, w, t, dur=1.2, c=FIRE, rot=0):
    if not 0 <= t < dur: return
    k = t / dur
    glow(f, x, y, w * (1.3 - .5 * k), c, (1 - k) ** 1.5 * 1.3); glow(f, x, y, w * .5, (1, .9, .7), max(0, 1 - k * 2.5) * 1.6)
    put(f, cell('vfx_explosion_sheet', 8, int(k * 56)), x, y, w * .9, rot, .9 * (1 - k), c, True)
    put(f, cell('fx_smoke_sheet', 4, int(k * 15.9)), x, y, w * (.6 + .5 * k), rot, .5 * (1 - k), (.8, .35, .2), True)


# ---------- consoles (no letters: the game draws the text) ----------
def rect(f, x0, y0, x1, y1, c, a=1., th=-1):
    k = np.zeros((H, W), np.uint8); cv2.rectangle(k, (int(x0), int(y0)), (int(x1), int(y1)), 255, th, cv2.LINE_AA)
    f += (k.astype(np.float32) / 255)[..., None] * rgb(c) * a


def poly(f, pts, c, a=1., th=2, closed=True):
    k = np.zeros((H, W), np.uint8); p = (np.array(pts) * 8).astype(np.int32)
    if th < 0: cv2.fillPoly(k, [p], 255, cv2.LINE_AA, 3)
    else: cv2.polylines(k, [p], closed, 255, th, cv2.LINE_AA, 3)
    f += (k.astype(np.float32) / 255)[..., None] * rgb(c) * a


def solid(f, pts, c):
    k = np.zeros((H, W), np.uint8); cv2.fillPoly(k, [(np.array(pts) * 8).astype(np.int32)], 255, cv2.LINE_AA, 3)
    m = (k.astype(np.float32) / 255)[..., None]; f[:] = f * (1 - m) + m * rgb(c)


def ring(f, x, y, r, c, a=1., th=2, a0=0, a1=360):
    k = np.zeros((H, W), np.uint8)
    cv2.ellipse(k, (int(x * 8), int(y * 8)), (int(r * 8), int(r * 8)), 0, a0, a1, 255, th, cv2.LINE_AA, 3)
    f += (k.astype(np.float32) / 255)[..., None] * rgb(c) * a


def clip_box(x0, y0, x1, y1, k=22): return [(x0 + k, y0), (x1, y0), (x1, y1 - k), (x1 - k, y1), (x0, y1), (x0, y0 + k)]


@memo
def panel():
    """Dark metal console: grain, seams and rivets."""
    g = fbm(W, 5, 6, 6)[:H] * .5 + cv2.GaussianBlur(np.random.default_rng(3).random((H, W)).astype(np.float32), (41, 1), 0) * .5
    y, x = np.mgrid[:H, :W].astype(np.float32)
    f = np.dstack([g * .055, g * .07, g * .1]) * (1.1 - .7 * np.hypot((x - W / 2) / W, (y - H / 2) / H))[..., None]
    for X in (40, W - 40): cv2.line(f, (X, 0), (X, H), (.005, .006, .01), 3); cv2.line(f, (X + 3, 0), (X + 3, H), (.09, .11, .15), 1)
    for X in (20, W - 20):
        for Y in range(40, H, 80): glow(f, X, Y, 14, (.09, .1, .13))
    return f


def screen(f, x0, y0, x1, y1, c, a=1.):
    k = np.zeros((H, W), np.uint8); cv2.fillPoly(k, [np.int32(clip_box(x0, y0, x1, y1))], 255, cv2.LINE_AA)
    m = (k.astype(np.float32) / 255)[..., None]; f[:] = f * (1 - m) + m * rgb((.008, .02, .035)) * (1 + 0 * a)
    f += cv2.GaussianBlur(k, (0, 0), 24).astype(np.float32)[..., None] / 255 * rgb(c) * .035 * a
    poly(f, clip_box(x0, y0, x1, y1), c, .6 * a, 2)


def scan(f, t, a=.08):
    f *= (1 - a * (np.sin(np.arange(H) * math.pi * 2 / 3 + t * 5) * .5 + .5))[:, None, None]


def console(t, red):
    """Prelude shots 1-2: AI log left, scope right."""
    f = panel().copy(); u = t - 4.5; C = tuple(mix(np.array((.25, .75, 1)), np.array(RED), red))
    pulse = (.5 + .5 * math.cos(u * 10.5)) if red else 0
    screen(f, 90, 60, 500, 540, C); screen(f, 540, 60, 1190, 540, C)
    r = np.random.default_rng(7); off = 640 * ease(t / 3.2)
    lines = [(r.integers(90, 330), r.random() < .2) for _ in range(40)]
    for i, (w, hot) in enumerate(lines):
        y = 90 + i * 32 - off
        if not 74 < y < 518: continue
        a = .4 * clamp(min(y - 74, 518 - y) / 30)
        rect(f, 118, y, 126, y + 8, AMBER if hot else C, a * 1.6); x = 142
        rr = np.random.default_rng(i)
        while x < 142 + w: k = int(rr.integers(14, 58)); rect(f, x, y, min(x + k, 470), y + 8, C, a); x += k + 9
    if t > 3 and not red:
        k = ramp(t, 3, 3.3); y = 282; b = .6 + .4 * math.sin(t * 9)
        rect(f, 108, y - 14, 482, y + 26, AMBER, .22 * k * b); poly(f, [(108, y - 14), (482, y - 14), (482, y + 26), (108, y + 26)], AMBER, k, 2)
    cx, cy, R = 865, 335, 188
    jam = red * (1 if u < .5 else .35)
    for q in (.33, .66, 1): ring(f, cx, cy, R * q, C, .3, 1)
    for q in range(0, 180, 30):
        d = math.radians(q); dx, dy = math.cos(d) * R, math.sin(d) * R; poly(f, [(cx - dx, cy - dy), (cx + dx, cy + dy)], C, .08, 1, False)
    sw = t * 110 % 360
    for i in range(26):
        d = math.radians(sw - i * 1.6); poly(f, [(cx, cy), (cx + math.cos(d) * R, cy + math.sin(d) * R)], C, .22 * (1 - i / 26), 2, False)
    ox, oy = cx + 76, cy - 56
    put(f, corvette_sprite(), cx, cy, 50, 45, .9, (.6, 1.5, 2.) if not red else (2, .7, .6)); glow(f, cx, cy, 70, C, .3)
    vis = ramp(t, .8, 1.6)
    sig = 1 if not red else clamp(1 - u / .7) * (1 if int(u * 24) % 3 else .2)
    put(f, img('poi_outpost_2'), ox, oy, 96, 12, .9 * vis * sig, (.5, 1.1, 1.4))
    glow(f, ox, oy, 60 + 20 * math.sin(t * 7), AMBER, vis * sig)
    for k in range(2):
        q = (t * .8 + k / 2) % 1; ring(f, ox, oy, 20 + 90 * q, AMBER, (1 - q) * .9 * vis * sig, 2)
    if red:
        for i, (b, d0) in enumerate(((-38, 1.1), (15, 1.3), (62, 1.2), (118, 1.25), (200, 1.15), (255, 1.3))):
            k = ramp(u, .15 + i * .16, .5 + i * .16); d = R * mix(d0, .62 + .05 * (i % 3), clamp(u / 4)); q = math.radians(b)
            px, py = cx + math.cos(q) * d, cy + math.sin(q) * d
            if k and d < R * 1.02:
                poly(f, [(px + turn(0, -11, b - 90)[0], py + turn(0, -11, b - 90)[1]), (px + turn(8, 8, b - 90)[0], py + turn(8, 8, b - 90)[1]), (px + turn(-8, 8, b - 90)[0], py + turn(-8, 8, b - 90)[1])], RED, k * 1.2, -1)
                glow(f, px, py, 54, RED, .6 * k)
        k = ramp(u, 1., 1.7); s = mix(150, 46, k); rot = 45 * (1 - k)
        if u > 1:
            for q in range(4):
                e = [turn(*p, rot + q * 90) for p in ((-s, -s + 18), (-s, -s), (-s + 18, -s))]; poly(f, [(cx + a, cy + b) for a, b in e], (1, .3, .2), .7 + .5 * pulse, 3, False)
        if u > 2.2:
            for i, b in enumerate((-38, 62, 200)):
                q = math.radians(b); n = (u * 1.3 + i / 3) % 1
                poly(f, [(cx + math.cos(q) * R * .6, cy + math.sin(q) * R * .6), (cx + math.cos(q) * 58, cy + math.sin(q) * 58)], RED, .3, 1, False)
                d = mix(R * .6, 50, n); glow(f, cx + math.cos(q) * d, cy + math.sin(q) * d, 30, (1, .6, .3), 1.2)
        # the raider's mark comes up over the log
        k = ramp(u, .3, 1.) * (1 if int(u * 24) % 11 else .5)
        f[70:532, 98:492] *= 1 - .85 * ramp(u, .3, .9)
        put(f, img('emblem_reaver'), 295, 290, 300, 0, k, (1.1, .5, .45)); glow(f, 295, 290, 520, RED, .16 + .2 * pulse * k)
        # three alarm lamps: radar, lock, fire
        for i in range(3):
            on = ramp(u, .1 + i * 1.05, .2 + i * 1.05); x = 640 + i * 225
            poly(f, clip_box(x - 88, 118, x + 88, 130, 5), RED, on * (.5 + .9 * pulse), -1); glow(f, x, 124, 200, RED, on * .25 * (.4 + pulse))
        f += rgb(RED) * .035 * pulse
        if jam:
            q = np.random.default_rng(int(t * FPS)); n = q.random((H // 6, 1)).astype(np.float32)
            for _ in range(int(9 * jam)):
                y = int(q.integers(70, 510)); h = int(q.integers(3, 22)); f[y:y + h, 540:1190] = np.roll(f[y:y + h, 540:1190], int(q.normal() * 34), 1)
    scan(f, t)
    z = mix(1, 1.07, ease(t / 4.5)) if not red else 1.07 + .008 * math.sin(u * 1.5)
    X, Y = 640, 300
    return cv2.warpAffine(f, np.float32([[z, 0, W / 2 - z * X], [0, z, 300 - z * Y]]), (W, H), flags=cv2.INTER_LINEAR, borderMode=cv2.BORDER_REPLICATE)


def ambush(u, total=4.5):
    """Prelude shot 3: out of warp; the Bloodforge slides out from behind the giant asteroid, far off."""
    out = 1.0
    if u < out:  # warp tunnel along the flight line (left to right, 78 deg)
        f = np.zeros((H, W, 3), np.float32) + rgb((.01, .02, .06)); r = np.random.default_rng(11)
        for i in range(230):
            y, sp, L, b = r.random() * H, 1800 + 3600 * r.random(), 160 + 520 * r.random(), r.random()
            x = (r.random() * 3000 - u * sp) % 3000 - 700
            streak(f, x, y, x + L, y, 2 + 5 * b, mix(np.array((.25, .5, 1)), np.array((.8, .95, 1)), b), .7)
        glow(f, W * .9, H * .42, 900, (.3, .6, 1), .35 + .5 * u)
        corvette(f, mix(330, 390, u), 330 + 3 * math.sin(u * 50), 170, 90, None, 1.5, 1, u)
        f += clamp((u - .86) / .14) ** 2 * .8 * rgb((.7, .85, 1)); return f
    v = u - out; T = total - out
    cam = 900 * (1 - (1 - clamp(v / T)) ** 2.4)  # hard brake, then drift
    z = mix(1.12, 1., ease(v / 1.4)); f = sky(cam, 0, 1)
    X = lambda wx, p: (wx - cam * p - W / 2) * z + W / 2
    Y = lambda wy: (wy - H / 2) * z + H / 2
    field(f, cam, 0, z, .25, 26, 21, 8, 30, u, .35)
    cx, cy = X(200 + 120 * (1 - (1 - clamp(v / T)) ** 2.4), 0), Y(420)
    # Bloodforge: farther than the rock, so it slides out from behind as the view moves
    rise = ramp(v, .5, 2.7); bx, by = X(1015, 0), Y(mix(240, 255, rise))
    sh = .25 + .85 * ramp(v, .8, 2.)
    hits = [(1.0 + 1.0 + k, 0) for k in (.95, 1.07, 1.5, 1.62, 2.05, 2.17)]
    mz = bloodforge(f, bx, by, 470 * z, -90 - 8, (cx, cy), u, 1, sh)
    k = ramp(v, .15, 2.1); rx, ry = X(mix(1020, 560, k), 0), Y(mix(250, -80, k))  # nearer than the ship: passes left and up
    put(f, rock(3, 900), rx, ry, 760 * z, u * 1.2, 1, (.9,) * 3)
    field(f, cam, 0, z, .8, 15, 5, 14, 62, u, .7)
    hit = []
    for i, (h, _) in enumerate(hits):
        m = mz[(i * 3) % 8]; fl = .42; s = h - fl; b = bearing(cx, cy, *m); hit.append((h, b)); q = (u - s) / fl
        if -.1 < u - s < .12: glow(f, *m, 90, FIRE, 1.2); glow(f, *m, 36, (1, .9, .7), 1.2)
        ex, ey = turn(0, -92 * z, b)
        if 0 <= q < 1:
            hx, hy = mix(m[0], cx + ex, q), mix(m[1], cy + ey, q); p = max(0, q - .16)
            streak(f, mix(m[0], cx + ex, p), mix(m[1], cy + ey, p), hx, hy, 17, RED, 1.5); glow(f, hx, hy, 46, FIRE, 1.1); glow(f, hx, hy, 14, (1, .9, .8), 1.3)
    corvette(f, cx, cy, 128 * z, 90 - 6 * ramp(v, .2, 1.2), (bx, by), 1.15 - .5 * ramp(v, 0, 1.), 1, u, ramp(v, 1., 1.7))
    shield(f, cx, cy, 190 * z, u, hit, ramp(v, .7, 1.2))
    if v < .5:
        k = 1 - v / .5; glow(f, cx - 60, cy, 1100, (.4, .7, 1), k * .9); f += k ** 3 * .75 * rgb((.7, .85, 1))
        put(f, img('fx_ring'), cx - 40, cy, 200 + 900 * (1 - k), 0, k * .7, (.4, .7, 1), True)
    return f


# ---------- recovery ----------
CRACK = [[(0, 0), (1, 0), (1, .36), (.62, .40), (.55, .46), (.44, .41), (.36, .47), (0, .43)],
         [(0, .43), (.36, .47), (.44, .41), (.55, .46), (.62, .40), (1, .36), (1, 1), (.56, 1), (.50, .82), (.45, .74), (.40, .60), (.30, .62), (0, .55)],
         [(0, .55), (.30, .62), (.40, .60), (.45, .74), (.50, .82), (.56, 1), (0, 1)]]


@memo
def shard(i):
    full = corvette_sprite()[..., 3]; n = full.shape[0]; c = np.zeros((n, n, 3), np.float32); put(c, corvette_sprite(), n / 2, n / 2, n)
    for my in CORV: put(c, img('turret_autocannon_l'), n / 2, n * (.5 + my), n * .15)
    s = np.dstack([c * (full > 0)[..., None], full]); m = np.zeros((n, n), np.uint8)
    p = np.array(CRACK[i]) * n; r = np.random.default_rng(4)
    cv2.fillPoly(m, [p.astype(np.int32)], 255, cv2.LINE_AA)
    s *= (m.astype(np.float32) / 255)[..., None]; a = s[..., 3]
    ed = cv2.GaussianBlur(255 - m, (0, 0), 5).astype(np.float32) / 255 * (a > .3)
    ed *= cv2.erode((full > .5).astype(np.uint8), np.ones((9, 9))).astype(np.float32)
    hot = np.dstack([ed * 1.6, ed * .55, ed * .12, ed * 0])
    return s, hot.astype(np.float32)


@memo
def pod_sprite():
    """Lifepod: ribbed silver capsule, one dark window, nose to the right."""
    n = 400; f = np.zeros((n, n, 4), np.float32); y, x = np.mgrid[:n, :n].astype(np.float32)
    u, v = (x - n / 2) / (n * .42), (y - n / 2) / (n * .19)
    half = np.where(u > .35, np.sqrt(np.clip(1 - ((u - .35) / .65) ** 2, 0, 1)), np.where(u > -.8, 1, .78))
    m = (np.abs(v) < half) & (np.abs(u) < 1); q = np.clip(v / np.maximum(half, .01), -1, 1)
    sh = np.clip(.18 + .95 * np.sqrt(np.clip(1 - (q + .35) ** 2 / 1.85, 0, 1)) ** 1.8, 0, 1.1) * (.92 + .16 * (fbm(n, 9, 8, 5) - .9))
    rib = 1 - .45 * (np.abs(((u + 1) * 7) % 1 - .5) < .09) * (u < .35) + .15 * (np.abs(((u + 1) * 7) % 1 - .66) < .05) * (u < .35)
    c = np.dstack([sh * rib * k for k in (.72, .75, .8)])
    c[(np.abs(u + .62) < .07) & m] *= rgb((1., .5, .15))
    c[(u < -.8) & m] *= .45
    d = np.hypot((x - n * .64) / (n * .075), (y - n * .47) / (n * .062))
    c[d < 1.25] = .32; c[d < 1] = rgb((.02, .03, .05)); c += (np.clip(1 - np.hypot((x - n * .62) / 12, (y - n * .445) / 6), 0, 1) * .5)[..., None]
    al = cv2.GaussianBlur(m.astype(np.float32), (0, 0), .9)
    f[..., :3] = np.clip(c, 0, 1) * al[..., None]; f[..., 3] = al; return f


def pod(f, x, y, w, rot, t, beat=None):
    put(f, pod_sprite(), x, y, w, rot)
    k = (max(0, math.sin(t * 7)) ** 6) if beat is None else beat; dx, dy = turn(-.08 * w, -.17 * w, rot)
    glow(f, x + dx, y + dy, w * (.16 + .5 * k), AMBER, .35 + k); glow(f, x + dx, y + dy, w * .07, (1, .95, .8), .5 + k)


def debris(f, x, y, t, n, seed, spread, a=1., size=26):
    r = np.random.default_rng(seed)
    for i in range(n):
        d, s = r.random() * 6.28, spread * (.25 + r.random()); k = 1 - math.exp(-t * .9)
        put(f, cell('debris_sheet', 4, int(r.integers(16))), x + math.cos(d) * s * k, y + math.sin(d) * s * k, size * (.4 + r.random()), r.random() * 360 + t * r.normal() * 90, a, (1.1,) * 3)


def loss_a(u):
    f = sky(u * 30, -u * 20); field(f, u * 60, -u * 40, 1, .4, 22, 31, 10, 44, u, .5)
    z = 1 + .05 * ease(u / 2.5); cx, cy = 290 + u * 6, 440 - u * 10; bx, by = 905 + u * 6, 292 - u * 10
    mz = bloodforge(f, bx, by, 440 * z, -108, (cx, cy + 40), u, 1, 1)
    corvette(f, cx, cy, 150 * z, 8 + 5 * ramp(u, 1.1, 2.4), (bx, by), .9 * (1 - ramp(u, 1.1, 1.5)) + .1 * (int(u * 24) % 3 == 0), 1, u)
    sx, sy = cx - 8, cy + 48
    for i, s in enumerate((.25, .5)):  # the shield is already gone: two shots land, then the lance
        q = (u - s) / .4; m = mz[i * 2]
        if 0 <= q < 1: streak(f, mix(m[0], cx + 20, max(0, q - .15)), mix(m[1], cy, max(0, q - .15)), mix(m[0], cx + 20, q), mix(m[1], cy, q), 15, RED, 1.4)
        boom(f, cx + 24 - i * 40, cy - 20 + i * 26, 90, u - s - .4, .6)
    if 1.0 < u < 1.75:
        k = min(1, (u - 1) / .06) * (1 - ramp(u, 1.5, 1.75)); m = mz[2]; dx, dy = sx - m[0], sy - m[1]
        beam(f, m[0], m[1], m[0] + dx, m[1] + dy, 11 * k + 1, RED, k); glow(f, *m, 150, FIRE, k)
        glow(f, sx, sy, 170, FIRE, k); put(f, cell('fx_sparks_sheet', 4, int(u * 24) % 9), sx, sy, 190, u * 400, k, (1, .7, .4), True)
    if u > 1.3:
        for i in range(5):
            q = (u * 1.7 + i / 5) % 1; put(f, cell('fx_fire_sheet', 4, int(q * 15.9)), sx + 18 * math.sin(i * 9), sy + 10 * math.cos(i * 5) + 26 * q, 54, i * 70, .9 * (1 - q), FIRE, True)
        k = ramp(u, 1.8, 2.5); glow(f, sx, sy, 60 + 420 * k * k, AMBER, .5 + k)
    f += rgb(AMBER) * clamp((u - 2.36) / .14) ** 2 * .9
    return f


def loss_b(u):
    z = mix(1.3, 1., ease(u / 3)); f = sky(40 + u * 10, -30, 1); X = lambda x: W / 2 + (x - W / 2) * z; Y = lambda y: 300 + (y - 300) * z
    field(f, 80 + u * 14, 0, 1, .4, 20, 31, 10, 44, u, .45)
    bloodforge(f, 1125, 330, 190, -108, (640, 330), u, 1, .5)
    k = u ** .85; w = 330 * z
    pos = [((640 + 26 * k, 296 - 40 * k), 9 + 5 * u), ((646 + 52 * k, 330 + 34 * k), 9 + 15 * u), ((628 - 82 * k, 338 + 34 * k), 9 - 24 * u)]  # bow, stern, port fin
    P = (X(640 + 26 + 118 * max(0, u - .5)), Y(292 - 30 * u))
    heat = clamp(1.25 - u * .42)
    for i in (0, 1, 2):
        if i == 1 and u > .5: pod(f, P[0], P[1], 46 * z * mix(.25, 1, ramp(u, .5, 1.)), -14, u + 5.5)
        (x, y), rot = pos[i]; s, hot = shard(i); put(f, s, X(x), Y(y), w, rot, 1, (1.1,) * 3); put(f, hot, X(x), Y(y), w, rot, heat, None, True)
    debris(f, X(640), Y(330), u, 34, 6, 420 * z)
    boom(f, X(640), Y(345), 640 * z, u, 1.5); boom(f, X(610), Y(370), 260 * z, u - .22, .9, rot=70); boom(f, X(675), Y(300), 200 * z, u - .45, .8, rot=140)
    put(f, img('fx_ring'), X(640), Y(340), 160 + 1000 * u, 0, max(0, .55 - u * .6), FIRE, True)
    f += rgb((1, .8, .5)) * max(0, 1 - u * 5)
    return f


def drift(u):
    f = sky(300 + u * 70, 0, 1.05, (.2, .07, .12), 3)
    for i, (x, y, s, r0) in enumerate(((190, 210, 250, 20), (90, 470, 210, 120), (330, 520, 190, 250))):
        put(f, shard(i)[0], x - u * 34, y + (i - 1) * u * 8, s, r0 + u * (6, -9, 13)[i], .75, (.8,) * 3, blur=7)
    debris(f, 260 - u * 30, 380, 2 + u, 16, 12, 330, .5, 22)
    beat = max(math.exp(-((u - .7) / .11) ** 2), math.exp(-((u - 1.7) / .11) ** 2))
    x, y = 560 + u * 62, 325 - u * 7; glow(f, x, y, 520, AMBER, .1 * beat); pod(f, x, y, 270, -7 + u * 3.2, u, beat); return f


@memo
def cone():
    y, x = np.mgrid[:256, :512].astype(np.float32); u = x / 512; v = (y - 128) / (14 + 110 * u)
    a = np.clip(1 - np.abs(v), 0, 1) ** 1.3 * (1 - u) ** .8 * np.clip(u * 30, 0, 1); return np.dstack([a] * 4)


def rescue(u):
    k = ease(u / 3.1); z = mix(.9, 1.22, k); f = sky(100 + u * 40, 0, 1, (.05, .16, .3), 5)
    put(f, img('s:planet_1'), 240 - u * 9, 150, 330, 0, .85, blur=1.2)
    X = lambda x: W * .5 + (x - 700) * z; Y = lambda y: 300 + (y - 300) * z
    ox, oy, w = X(900), Y(300), 640 * z  # west docking claw faces the pod
    put(f, img('poi_outpost_1'), ox, oy, w, 0, 1, (.85, 1.02, 1.2))
    for i in range(4):
        dx, dy = turn(0, -w * .3, i * 90 + 45); glow(f, ox + dx, oy + dy, 36, CYAN if i % 2 else AMBER, .35 + .5 * (math.sin(u * 6 + i) > .3))
    grab = ox - w * .355; px, py = mix(X(300) - 40, grab, ease(u / 2.65)), mix(Y(390), oy, ease(u / 2.3)); q = ramp(u, .15, .7)
    lx, ly = ox - w * .23, oy; b = math.degrees(math.atan2(py - ly, px - lx)); L = math.hypot(px - lx, py - ly) * 1.6 + 70; c, s = math.cos(math.radians(b)), math.sin(math.radians(b))
    put(f, cone(), lx + c * L / 2, ly + s * L / 2, L, b, .55 * q * (1 - .6 * ramp(u, 2.6, 3.1)), CYAN, True, h=L * .5); glow(f, lx, ly, 90, CYAN, q)
    pod(f, px, py, 74 * z, mix(-24, 0, ease(u / 2.2)), u, max(0, math.sin(u * 6.28)) ** 6)
    for i, sg in enumerate((-1, 1)):  # padded clamps, one latch each
        k = ramp(u, 2.55 + i * .3, 2.8 + i * .3); y = oy + sg * mix(47, 19, k) * z; q = oy + sg * 50 * z
        if k <= 0: continue
        solid(f, [(grab - 7 * z, q), (grab + 7 * z, q), (grab + 7 * z, y), (grab - 7 * z, y)], (.2, .24, .3))
        solid(f, [(grab - 24 * z, y), (grab + 24 * z, y), (grab + 19 * z, y + sg * 9 * z), (grab - 19 * z, y + sg * 9 * z)], (.4, .47, .56))
        glow(f, px, y, 90, CYAN, .9 * math.exp(-((u - 2.82 - i * .3) / .09) ** 2))
    return f


def seal(f, x, y, r, c, a, dead):
    for q, th in ((1, 4), (.88, 1), (.6, 2)): ring(f, x, y, r * q, c, a, th)
    for i in range(24):
        d = math.radians(i * 15); poly(f, [(x + math.cos(d) * r * .91, y + math.sin(d) * r * .91), (x + math.cos(d) * r * .98, y + math.sin(d) * r * .98)], c, a, 2, False)
    pts = []
    for i in range(10): d = math.radians(i * 36 - 90); q = r * (.46 if i % 2 == 0 else .2); pts.append((x + math.cos(d) * q, y + math.sin(d) * q))
    poly(f, pts, c, a * mix(.8, .25, dead), -1)


def term(f=None):
    f = panel().copy() if f is None else f; screen(f, 150, 60, 1130, 560, (.25, .75, 1)); rect(f, 190, 112, 1090, 114, (.25, .75, 1), .5)
    for i in range(3): rect(f, 190 + i * 26, 84, 206 + i * 26, 96, (.25, .75, 1), .5)
    return f


def licence(u):
    """The two-tone rejection falls with the stroke."""
    f = term(); k = ramp(u, .9, 1.15); g = ramp(u, .75, 1.3); C = tuple(mix(np.array((.35, .85, 1)), np.array((.35, .38, .42)), g))
    shk = 7 * math.exp(-max(0, u - 1.05) * 9) * math.sin(u * 90) if u > 1.05 else 0
    s = corvette_sprite(); grey = np.dstack([s[..., :3].mean(2)] * 3 + [s[..., 3]]); x, y = 850, 335
    put(f, s, x, y, 330, 0, 1 - g, (1.3,) * 3); put(f, grey, x, y, 330, 0, g, (.6,) * 3)
    if g < 1:
        for my in CORV: put(f, img('turret_autocannon_l'), x, y + my * 330, 48, 0, 1 - g)
    seal(f, 430 + shk, 330, 165, C, .95 - .3 * g, g)
    if k:
        a, b = np.array((300., 455.)), np.array((560., 205.)); e = a + (b - a) * k; beam(f, a[0] + shk, a[1], e[0] + shk, e[1], 13, RED, 1.)
        glow(f, 430, 330, 620, RED, .16 + .5 * math.exp(-max(0, u - 1.1) * 6))
    scan(f, u); return zoom(f, 1 + .035 * u / 3)


def savings(u):
    f = term(); k = ramp(u, .35, 1.5); x0, x1, y = 300, 1090, 300; g = ramp(u, 1.2, 1.7); GOLD = (1, .76, .28)
    ring(f, 240, y + 35, 30, GOLD, 1 - .75 * k, 3); poly(f, [(240, y + 18), (257, y + 35), (240, y + 52), (223, y + 35)], GOLD, 1 - .85 * k, -1)
    poly(f, clip_box(x0, y, x1, y + 70, 14), GOLD, mix(.9, .35, k), 2); e = mix(x1 - 8, x0 + 8, k)
    if e > x0 + 24:
        for i in range(int(x0 + 8), int(e), 26): rect(f, i, y + 9, min(i + 21, e), y + 61, GOLD, .75)
        glow(f, e, y + 35, 190, GOLD, .8)
        r = np.random.default_rng(int(u * 24) // 2)
        for _ in range(10): glow(f, e + r.random() * 90, y + 70 * r.random(), 14, GOLD, r.random())
    C = tuple(mix(np.array(GOLD), np.array((.25, .24, .24)), g)); seal(f, 640, 200, 52, C, 1 - .6 * g, g)
    for i in range(3):
        w = (700, 540, 620)[i]; rect(f, 300, 420 + i * 34, 300 + w * (1 - .0 * k), 428 + i * 34, (.25, .75, 1), .16 - .08 * g)
    scan(f, u); f *= 1 - .3 * ramp(u, 1.6, 2.6)
    return zoom(f, 1.035 + .03 * u / 3.5)


def zoom(f, z): return cv2.warpAffine(f, np.float32([[z, 0, W / 2 * (1 - z)], [0, z, 310 * (1 - z)]]), (W, H), flags=cv2.INTER_LINEAR, borderMode=cv2.BORDER_REPLICATE)


def loaner(u):
    """The terminal drops away: a small ship alone in a vast blue berth; then the true top-down view."""
    k = ramp(u, .9, 3.); z = mix(2.5, 1., k); go = max(0, u - 1.7); sy = 330 - 34 * go ** 2 * .8
    f = sky(0, -go * 60, 1, (.05, .16, .34), 5); X = lambda x: W / 2 + (x - W / 2) * z; Y = lambda y: 320 + (y - 320) * z
    fade = 1 - .55 * ramp(u, 2.7, 3.9)
    put(f, img('poi_outpost_2'), X(640), Y(600), 1050 * z, 0, fade, (.6, .85, 1.25))  # north claw = berth
    for i in range(6): glow(f, X(640 + (-1) ** i * 46), Y(470 - (i // 2) * 60), 34 * z, CYAN, (.3 + .7 * (int(u * 5) % 3 == i // 2)) * fade)
    s = 92 * z; fl = ramp(u, 1.7, 2.1)
    if fl:
        for dx in (-.13, .13): streak(f, X(640) + dx * s, Y(sy) + .28 * s, X(640) + dx * s, Y(sy) + (.4 + .55 * fl + .06 * math.sin(u * 60)) * s, s * .13, (.35, .75, 1), 1.2 * fl)
    put(f, img('orig_playership_3'), X(640), Y(sy), s, 0, 1, (1.05,) * 3)
    o = ramp(u, 1.35, 1.7)
    for sg in (-1, 1):
        x = X(640 + sg * mix(33, 62, o)); y = Y(330); poly(f, [(x, y - 13 * z), (x + sg * 9 * z, y - 17 * z), (x + sg * 9 * z, y + 17 * z), (x, y + 13 * z)], (.34, .4, .48), 1.1 * fade, -1)
        glow(f, x, y, 60 * z, AMBER if o < .5 else CYAN, .5 * fade)
    w = ramp(u, 2.7, 3.1); p = .5 + .5 * math.sin(u * 7); wx, wy = 640, 96
    if w:
        glow(f, wx, wy, 90 + 30 * p, AMBER, .6 * w); poly(f, [(wx, wy - 17), (wx + 17, wy), (wx, wy + 17), (wx - 17, wy)], AMBER, w, 3); ring(f, wx, wy, 26 + 12 * ((u * 1.2) % 1), AMBER, w * (1 - (u * 1.2) % 1), 2)
    d = ramp(u, 0, .9) * (H + 60)
    if d < H:
        t = savings(3.5); d = int(d); f[d:] = t[:H - d]
        if d: f[max(0, d - 3):d] = rgb((.2, .5, .7)); f[d:d + 40] *= .6
    return f


@memo
def vign():
    y, x = np.mgrid[:H, :W].astype(np.float32); return np.clip(1.12 - .62 * (((x - W / 2) / W * 1.25) ** 2 + ((y - H / 2) / H * 1.15) ** 2) * 1.6, 0, 1)[..., None]


def frame(kind, n):
    t = n / FPS
    if kind == 'prelude': f = console(t, 0) if t < 4.5 else console(t, 1) if t < 9 else ambush(t - 9)
    else:
        i = max(k for k in range(7) if t >= RECOVERY[k]); f = (loss_a, loss_b, drift, rescue, licence, savings, loaner)[i](t - RECOVERY[i])
    f = np.clip(f, 0, 6).astype(np.float32)
    b = cv2.GaussianBlur(cv2.resize(np.clip(f - .55, 0, 2), (W // 4, H // 4), interpolation=cv2.INTER_AREA), (0, 0), 7)
    f = f + .5 * cv2.resize(b, (W, H)); f = f * vign()
    f = np.where(f > .8, .8 + .2 * (1 - np.exp(-(f - .8) / .2)), f)
    if n < 6: f = f * ((n + 1) / 7)
    g = np.random.default_rng(n).normal(0, .006, (H, W, 1)).astype(np.float32)
    return (np.clip(f + g, 0, 1) * 255 + .5).astype(np.uint8)


# (seconds, modsfx name, gain, speed). hull_alarm at 4.5 s of the prelude is played by ModBriefing, so it is left out here.
SFX = {'prelude': [(.3, 'comms_click', .7, 1), (1.2, 'comms_click', .5, 1), (3., 'comms_click', .9, 1), (3.1, 'all_clear', .35, 1.5), (3.8, 'all_clear', .3, 1.5),
                   (5.3, 'elite_siren', .35, 1), (6.6, 'combat_start', .5, 1), (8.2, 'warp_in', .5, .8), (9.85, 'warp_in', 1, 1), (9.95, 'titan_dev', .5, .7), (10.6, 'flagship_horn', .7, .9),
                   *[(9 + 2 + k - .42, 'gun_heavy', .5, 1) for k in (.95, 1.5, 2.05)], *[(9 + 2 + k, 'wpn_blast', .5, 1) for k in (.95, 1.07, 1.5, 1.62, 2.05, 2.17)]]}


def sound(kind, dur, out):
    sr = 48000; mixd = np.zeros((int(dur * sr) + sr * 9, 2), np.float32)
    def load(n, sp=1.): return np.frombuffer(subprocess.run(['ffmpeg', '-v', 'error', '-i', f'{ART}/../modsfx/{n}.ogg', '-af', f'aresample={sr},asetrate={int(sr * sp)},aresample={sr}', '-ac', '2', '-f', 'f32le', '-'], check=True, capture_output=True).stdout, np.float32).reshape(-1, 2)
    e = load('engine_rumble', .5); k = 4000; w = np.linspace(0, 1, k)[:, None]; e = np.concatenate([e[k:-k], e[-k:] * (1 - w) + e[:k] * w])
    bed = np.tile(e, (int(dur * sr) // len(e) + 1, 1))[:int(dur * sr)]; tt = np.arange(len(bed)) / sr
    lvl = np.interp(tt, *(((0, 8.8, 9, 10, 10.3, 13.5), (.1, .12, .5, .5, .22, .22)) if kind == 'prelude' else ((0, 2.5, 3.5, 5.5, 22), (.25, .25, .08, .06, .08))))
    mixd[:len(bed)] += bed * lvl[:, None]
    for at, n, g, sp in SFX[kind]: s = load(n, sp); i = int(at * sr); s = s[:len(mixd) - i]; mixd[i:i + len(s)] += s * g
    m = mixd[:int(dur * sr)]; m[-sr // 2:] *= np.linspace(1, 0, sr // 2)[:, None]; m = np.tanh(m * .9 / max(.6, np.abs(m).max()) * 1.2)
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-f', 'f32le', '-ar', str(sr), '-ac', '2', '-i', '-', out], input=m.astype(np.float32).tobytes(), check=True)


def recovery_sound(dur, out):
    """Layered mix for the loss and rescue: game sounds, pitched, muffled and placed, plus a few synthesised parts."""
    from scipy.signal import butter, fftconvolve, sosfilt
    sr = 48000; N = int(dur * sr); dry = np.zeros((N + sr * 10, 2), np.float32); wet = np.zeros_like(dry); rng = np.random.default_rng(8)
    raw, mod = f'{STOCK}/../raw', f'{ART}/../modsfx'

    def filt(x, f, kind='low'): return sosfilt(butter(2, f, kind, fs=sr, output='sos'), x, axis=0).astype(np.float32)

    def load(n, sp=1., lp=0, rev=False):
        d = mod if n.startswith('m:') else raw
        x = np.frombuffer(subprocess.run(['ffmpeg', '-v', 'error', '-i', f'{d}/{n[2:] if n.startswith("m:") else n}.ogg', '-af', f'aresample={sr},asetrate={int(sr * sp)},aresample={sr}', '-ac', '2', '-f', 'f32le', '-'], check=True, capture_output=True).stdout, np.float32).reshape(-1, 2)
        x = x / max(.05, np.abs(x).max()); x = filt(x, lp) if lp else x; return x[::-1] if rev else x

    def put_(at, x, g=1., pan=0., send=.15):
        x = np.asarray(x, np.float32); x = np.repeat(x[:, None], 2, 1) if x.ndim == 1 else x
        i = int(at * sr); x = x[:len(dry) - i] * g * np.float32([min(1, 1 - pan), min(1, 1 + pan)]); dry[i:i + len(x)] += x; wet[i:i + len(x)] += x * send

    def T(d): return np.arange(int(d * sr)) / sr
    def cut(x, d, fo=.08): x = x[:int(d * sr)].copy(); k = min(len(x), int(fo * sr)); x[-k:] *= np.linspace(1, 0, k)[:, None]; return x
    def boomlow(d, f0, f1): t = T(d); f = f1 + (f0 - f1) * np.exp(-t * 5); return np.sin(2 * np.pi * np.cumsum(f) / sr) * np.exp(-t * 2.2 / d * 1.6) * np.minimum(1, t / .004)
    def clunk(f): t = T(.7); return (sum(np.sin(2 * np.pi * f * k * t + k) * np.exp(-t * (9 + 5 * k)) / k ** .7 for k in (1, 2.31, 3.86, 5.47)) * .4 + np.sin(2 * np.pi * 62 * t) * np.exp(-t * 16) * .9 + filt(rng.normal(0, 1, len(t)), 2500) * np.exp(-t * 90) * .5) * np.minimum(1, t / .001)
    def servo(d, f0, f1): t = T(d); f = np.linspace(f0, f1, len(t)); ph = 2 * np.pi * np.cumsum(f) / sr; return filt(np.sin(ph) * .5 + np.sin(ph * 2.02) * .3 + rng.normal(0, .12, len(t)), 2200) * np.sin(np.pi * np.clip(t / d, 0, 1)) ** .4
    def whoosh(d, lo, hi, peak=.5): t = T(d); x = rng.normal(0, 1, len(t)); e = np.where(t / d < peak, t / d / peak, (1 - t / d) / (1 - peak)) ** 2; return filt(filt(x, hi), lo, 'high') * e
    # beds: hull rumble until the blast, then an eerie drift, then the calm of Genesis
    tt = np.arange(N) / sr; loop = lambda x: np.tile(x, (N // len(x) + 1, 1))[:N]
    put_(0, loop(load('m:engine_rumble', .5, 300)) * np.interp(tt, (0, 2.45, 2.7, 3.2), (.5, .6, .1, 0))[:, None], .7, 0, 0)
    put_(0, loop(load('loop_etrange', .75, 1800)) * np.interp(tt, (0, 3.2, 5.5, 11.3, 11.8, 17, 18.2), (0, 0, .34, .34, .2, .2, 0))[:, None], 1, 0, .2)
    put_(17.2, loop(load('loop_serenity', 1, 3500))[:int(4.8 * sr)] * np.interp(np.arange(int(4.8 * sr)) / sr, (0, 1.4, 4.8), (0, .4, .45))[:, None], 1, 0, .1)
    # the last hits
    for t in (.05, .85, 1.65): put_(t, load('m:hull_alarm'), .3, 0, .1)
    for t, p in ((.25, .6), (.5, .6)): put_(t, load('m:gun_heavy', .9, 2500), .35, p, .3)
    for t, p in ((.65, -.4), (.9, -.45)): put_(t, load('explosion2', .85), .5, p, .25); put_(t, boomlow(.6, 110, 42), .6, 0, 0)
    put_(1., cut(load('m:lev_doom_fire', 1.1), .8, .2), .6, 0, .3); put_(1., cut(load('m:wpn_disint', .6), .8, .2), .5, -.2, .2); put_(1.02, boomlow(1.2, 80, 38), .7, 0, 0)
    for t in (1.25, 1.6, 1.95, 2.2): put_(t, load('electric_spark', .9 + .1 * t), .22, -.45, .3)
    x = load('explosion3', .7, 3000, True); x = x[-int(1.1 * sr):]; put_(2.5 - len(x) / sr, x * np.linspace(0, 1, len(x))[:, None] ** 2, .45, -.2, .1)
    # the hull goes, then vacuum: everything after it is muffled
    put_(2.5, load('explosion3', .62), .95, 0, .35); put_(2.5, load('m:titan_blast', .75), .6, 0, .3); put_(2.5, boomlow(2.6, 95, 26), 1.1, 0, 0); put_(2.72, load('explosion', .7, 900), .5, -.4, .4); put_(2.95, load('explosion2', .7, 700), .45, .4, .4)
    for t, p in ((3.5, .3), (4.1, -.5), (4.75, .1)): put_(t, load('impact_astero', .6, 420), .4, p, .5)
    # beacon pulses land on the amber light
    for t, g in ((4.4, .1), (6.2, .4), (7.2, .4), (9.25, .16), (10.25, .16)): put_(t - .04, load('sonar_beep', .9), g, .1, .8)
    # searchlight, docking arms, two latches
    put_(8.15, load('electric_spark', .55), .3, .3, .3); put_(8.2, cut(load('gate_loading', .6, 500), 3.1, .5), .22, .3, .1)
    for i, t in enumerate((10.55, 10.85)): put_(t, servo(.26, 210 + 30 * i, 330 + 40 * i), .16, .15, .25); put_(t + .27, clunk(172 - 24 * i), .75, .15, .5)
    # licence: stroke, then the two-tone rejection
    put_(12.38, whoosh(.3, 500, 6000, .85), .55, -.2, .15); put_(12.64, clunk(98), .6, -.2, .3); put_(12.66, load('mission_failure', .95), .5, 0, .25)
    # savings: ticks fall in pitch with the bar, then an empty thud
    for i in range(30):
        k = i / 29; t = T(.05); f = 1900 - 1300 * k; put_(14.88 + 1.1 * (1 - math.sqrt(1 - k)) * .5 + .55 * k, np.sin(2 * np.pi * f * t) * np.exp(-t * 90) + .4 * np.sin(4.2 * np.pi * f * t) * np.exp(-t * 140), .2 * (1 - .4 * k), .5 - k, .2)
    put_(16.02, boomlow(1., 90, 36), .8, 0, .2); put_(16.02, load('m:shield_down', .7, 1200), .35, 0, .3)
    # terminal drops, clamps let go, the loaner leaves
    put_(18., whoosh(1., 80, 900, .45), .7, 0, .2); put_(18.92, clunk(74), .4, 0, .4)
    put_(19.38, clunk(150), .6, 0, .4); put_(19.42, whoosh(.7, 1800, 9000, .06), .3, 0, .3)
    x = loop(load('m:engine_rumble', .8, 900))[:int(2.4 * sr)]; put_(19.6, x * np.interp(np.arange(len(x)) / sr, (0, .5, 1.4, 2.4), (0, .7, .4, .15))[:, None], .5, 0, .1); put_(19.7, load('m:bay_launch', .8), .5, 0, .3); put_(20.72, load('sonar_beep', 1.25), .3, 0, .6)
    ir = rng.normal(0, 1, (int(2.4 * sr), 2)).astype(np.float32) * np.exp(-np.arange(int(2.4 * sr)) / sr * 2.6)[:, None]; ir = filt(ir, 2600); ir /= np.sqrt((ir ** 2).sum(0))
    m = (dry + np.stack([fftconvolve(wet[:, c], ir[:, c])[:len(dry)] for c in (0, 1)], 1) * .8)[:N]; m = filt(m, 24, 'high')
    e = np.sqrt(filt((m ** 2).max(1), 6)).clip(1e-4); m *= np.minimum(1, (.3 / e) ** .55)[:, None]  # glue: tame the blast, keep the quiet parts
    m = np.tanh(m * 1.15) * .86; m[:480] *= np.linspace(0, 1, 480)[:, None]; k = int(.7 * sr); m[-k:] *= np.linspace(1, 0, k)[:, None]
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-f', 'f32le', '-ar', str(sr), '-ac', '2', '-i', '-', out], input=m.astype(np.float32).tobytes(), check=True)


def job(a):
    global ART, STOCK
    kind, n, ART, STOCK = a
    return frame(kind, n).tobytes()


def main():
    repo, stock, out = map(os.path.abspath, sys.argv[1:4]); art = repo + '/work/modart'; global ART, STOCK; ART, STOCK = art, stock
    names = {'prelude': ('prologue_prelude', PRELUDE), 'recovery': ('genesis_recovery', RECOVERY)}
    for kind in ([sys.argv[4]] if len(sys.argv) > 4 and sys.argv[4] in names else names):
        name, T = names[kind]; N = int(T[-1] * FPS); os.makedirs(out, exist_ok=True)
        with ProcessPoolExecutor(4) as ex:
            if '--stills' in sys.argv:
                pick = [int((T[i] + (T[i + 1] - T[i]) * k) * FPS) for i in range(len(T) - 1) for k in ((.12, .3, .45, .6, .75, .95) if kind == 'prelude' else (.15, .5, .9))]
                fr = [cv2.resize(np.frombuffer(b, np.uint8).reshape(H, W, 3), (640, 360), interpolation=cv2.INTER_AREA) for b in ex.map(job, [(kind, n, art, stock) for n in pick])]
                rows = [np.hstack(fr[i:i + 3]) for i in range(0, len(fr), 3)]; cv2.imwrite(f'{out}/{name}_stills.jpg', np.vstack(rows)[..., ::-1]); continue
            ex.submit(int).result()  # fork the workers before ffmpeg, or they hold its stdin open
            if kind == 'recovery': recovery_sound(T[-1], f'{out}/{name}.wav')
            else: sound(kind, T[-1], f'{out}/{name}.wav')
            if '--sound' in sys.argv:  # new sound on the existing picture
                subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', f'{out}/{name}.mp4', '-i', f'{out}/{name}.wav', '-map', '0:v', '-map', '1:a', '-c:v', 'copy', '-c:a', 'aac', '-b:a', '96k', '-ar', '48000', '-movflags', '+faststart', f'{out}/{name}_new.mp4'], check=True)
                os.replace(f'{out}/{name}_new.mp4', f'{out}/{name}.mp4'); os.remove(f'{out}/{name}.wav'); continue
            p = subprocess.Popen(['ffmpeg', '-v', 'error', '-y', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-s', f'{W}x{H}', '-r', str(FPS), '-i', '-', '-i', f'{out}/{name}.wav',
                                  '-c:v', 'libx264', '-profile:v', 'baseline', '-level', '3.1', '-pix_fmt', 'yuv420p', '-g', str(FPS), '-preset', 'slow', '-b:v', '2500k', '-maxrate', '4500k', '-bufsize', '5000k',
                                  '-c:a', 'aac', '-b:a', '96k', '-ar', '48000', '-movflags', '+faststart', f'{out}/{name}.mp4'], stdin=subprocess.PIPE)
            for b in ex.map(job, [(kind, n, art, stock) for n in range(N)], chunksize=6): p.stdin.write(b)
            p.stdin.close()
            if p.wait(): sys.exit('ffmpeg failed')
            os.remove(f'{out}/{name}.wav'); print(name, N, 'frames', os.path.getsize(f'{out}/{name}.mp4'), 'bytes')


if __name__ == '__main__': main()
