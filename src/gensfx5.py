# v62 elite police: ELITE PURSUIT siren sting (owner 2026-12-02: "a short two-tone siren sting, made the same way as the
# game's other new sounds"). Pure synthesis with the gensfx2 toolkit (no Kenney sample used; any dir works as argv[1]).
#   python3 -I src/gensfx5.py <kenney sounds dir> work/modsfx src/gensfx2.py
import sys
src = open(sys.argv[3]).read().split('las1, las2, las3 = load')[0]
g = {}
exec(compile(src.replace("SRC, OUT = sys.argv[1], sys.argv[2]", "SRC, OUT = %r, %r" % (sys.argv[1], sys.argv[2])), 'gensfx2-helpers', 'exec'), g)
lp, hp, t, noise, env, mix, sub, saturate, reverb, write, R, np = (g[k] for k in
    ('lp', 'hp', 't', 'noise', 'env', 'mix', 'sub', 'saturate', 'reverb', 'write', 'R', 'np'))


def glide(f0, f1, d, a=0.01, k=0.6):
    """Siren voice: a square-ish tone sliding f0 -> f1 (police yelp), slight vibrato."""
    n = int(d * R)
    tt = t(d)
    f = np.linspace(f0, f1, n) * (1 + 0.012 * np.sin(2 * np.pi * 7 * tt))
    ph = 2 * np.pi * np.cumsum(f) / R
    w = np.tanh(2.2 * np.sin(ph)) * 0.6 + 0.25 * np.sin(2 * ph)
    return w * env(n, a, k)


# two-tone wail: high, low, high, low (each slightly gliding), over a low pulse; about 1.5 s
hi, lo = 960, 720
wail = np.concatenate([glide(lo, hi, 0.34), glide(hi, lo * 1.02, 0.34), glide(lo, hi, 0.34), glide(hi, lo, 0.46, 0.01, 1.6)])
pulse = sub(len(wail) / R, 70, 55, 1.4) * 0.5
air = hp(noise(len(wail) / R), 4000) * env(len(wail), 0.02, 2.0) * 0.04
write('elite_siren', reverb(saturate(lp(mix(wail * 0.55, pulse, air), 3800), 1.4), 0.9, 0.35))
print('gensfx5 done')
