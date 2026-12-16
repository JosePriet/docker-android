# Review p2-assets (Astra game review 2026-12-15): one record per hull tying all of its generated layers together.
#   python3 -I scripts/hull_assets.py            check (exit 1 on any problem; prints HULL-ASSETS OK)
#   python3 -I scripts/hull_assets.py --write    rewrite the lock after a deliberate art change (review the diff)
#   [--root DIR] checks another checkout (scripts/test-hull-assets.sh)
#
# Layers come from separate scripts (glow masks, stage forms, ModFxData hotspots, ModParts moving parts, wreck atlases
# from scripts/wreck_pack.py). Nothing tied them together, so a hull redrawn without re-running every generator kept
# stale masks, hotspots or wrecks. This script:
#   1. checks structure: every glow mask matches its image's size; every wreck record has exactly its variant files and
#      debris sheet; every ModFxData / ModParts key names an image that exists; every stage form has its base hull;
#   2. keeps records/hull-assets.lock.json: per image, the sha of the image and of each layer made from it. When an
#      image changes but a layer made from it did not, the layer is stale and the check fails until the layer is
#      regenerated (or the change is accepted with --write after a look).
# Images: work/modart (APK), work/packart/modart (pack), work/packart_stages/modart (stages pack). Stock sprites (glow
# masks over the base APK's own drawables) are size-checked against the base APK.
import hashlib, io, json, os, re, sys, zipfile
from PIL import Image

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
DIRS = ['work/modart', 'work/packart/modart', 'work/packart_stages/modart']
LOCK = 'records/hull-assets.lock.json'
BASE_APK = 'base/space-corsair-mod-signed-v12.apk'
MOD = 'src/java/fr/testudo/spacecorsair/mod'
MASKS = ('_glow_e', '_glow_l')


def sha(b):
    return hashlib.sha256(b).hexdigest()[:16]


def images(root):
    out = {}
    for d in DIRS:
        p = os.path.join(root, d)
        if not os.path.isdir(p): continue
        for f in sorted(os.listdir(p)):
            n, e = os.path.splitext(f)
            if e not in ('.webp', '.png'): continue
            if n in out: raise SystemExit('duplicate image name %s (%s and %s)' % (n, out[n], os.path.join(d, f)))
            out[n] = os.path.join(p, f)
    return out


def stock_sizes(apk):
    out = {}
    if not os.path.exists(apk): return out
    with zipfile.ZipFile(apk) as z:
        for i in z.namelist():
            m = re.match(r'res/drawable[^/]*/([a-z0-9_]+)\.(png|webp)$', i)
            if m and m.group(1) not in out:
                try: out[m.group(1)] = Image.open(io.BytesIO(z.read(i))).size
                except Exception: pass
    return out


def fxdata_rows(src):
    keys = json.loads('[' + re.search(r'KEYS = \{([^}]*)\}', src).group(1) + ']')
    tables = {}
    for name in ('ENGINES', 'LIGHTS', 'NAV', 'DMG'):
        m = re.search(name + r' = \{\n(.*?)\n    \};', src, re.S)
        tables[name] = [l.strip() for l in m.group(1).split('\n')] if m else []
    rad = re.search(r'RADIUS = new float\[\]\{([^}]*)\}', src)
    rad = [x.strip() for x in rad.group(1).split(',')] if rad else []
    rows = {}
    for i, k in enumerate(keys):
        parts = [tables[t][i] if i < len(tables[t]) else '?' for t in tables] + [rad[i] if i < len(rad) else '?']
        rows[k] = '|'.join(parts)
    return keys, rows


def parts_rows(src):
    rows = {}
    for m in re.finditer(r'\b(T|GLOW|CUT)\.put\("([^"]+)",(.*?)\);', src, re.S):
        rows.setdefault(m.group(2), []).append(m.group(1) + ':' + re.sub(r'\s+', ' ', m.group(3)))
    return {k: '\n'.join(v) for k, v in rows.items()}


def analyse(root, staged=None):
    """-> (problems, record). record[image] = {"sha": ..., "layers": {name: sha}}."""
    img = images(root)
    # A pack may be assembled from a temporary partial tree. Validate those bytes
    # over the canonical set too, without requiring a complete pack for a delta.
    if staged:
        for rel, path in staged:
            stem, ext = os.path.splitext(rel)
            if os.path.dirname(stem) == 'modart' and ext in ('.webp', '.png'):
                img[os.path.basename(stem)] = path
    probs = []
    stock = None
    size = {}

    def sz(n):
        if n not in size: size[n] = Image.open(img[n]).size
        return size[n]

    raw = {n: sha(open(p, 'rb').read()) for n, p in img.items()}
    record = {}

    def layer(owner, name, h):
        record.setdefault(owner, {'sha': raw.get(owner, 'stock'), 'layers': {}})['layers'][name] = h

    # 1. glow masks: same size as their image, owned by it
    for n in sorted(img):
        for m in MASKS:
            if not n.endswith(m): continue
            b = n[:-len(m)]
            if b in img:
                if sz(b) != sz(n): probs.append('%s is %dx%d but %s is %dx%d' % (n, *sz(n), b, *sz(b)))
                layer(b, m[1:], raw[n])
            else:
                if stock is None: stock = stock_sizes(os.path.join(root, BASE_APK))
                if b not in stock: probs.append('%s has no image %s (mod or stock)' % (n, b))
                elif stock[b] != sz(n): probs.append('%s is %dx%d but stock %s is %dx%d' % (n, *sz(n), b, *stock[b]))

    # 2. stage forms belong to a base hull; each form is a layer of the base (a redrawn base flags its forms for a look)
    for n in sorted(img):
        m = re.match(r'(.+?)_stage([1-5])(_.*)?$', n)
        if not m or n.endswith(MASKS): continue
        b = m.group(1)
        if b not in img and not b.startswith(('pol_', 'ccef_')): probs.append('%s has no base hull %s' % (n, b))
        if m.group(3) is None and b in img: layer(b, 'stage' + m.group(2), raw[n])

    # 3. wrecks: exactly the variant files the record lists, the debris sheet only when flagged
    wd_path = os.path.join(root, 'work', 'wreckdata.json')
    wd = json.load(open(wd_path)) if os.path.exists(wd_path) else {}
    for a, rec in sorted(wd.items()):
        if a not in img: probs.append('wreckdata.json: %s has no hull image' % a)
        nv = len(rec.get('variants', []))
        if not nv or not all(rec['variants']): probs.append('wreckdata.json: %s has an empty variant list or variant' % a)
        hs = [json.dumps(rec, sort_keys=True)]
        for i in range(1, nv + 1):
            w = 'wreck_%s_v%d' % (a, i)
            if w not in img: probs.append('wreckdata.json: %s lists %d variants but %s is missing' % (a, nv, w))
            else: hs.append(raw[w])
        d = 'wreck_%s_debris' % a
        if bool(rec.get('debris')) != (d in img): probs.append('wreckdata.json: %s debris=%s but %s %s' % (a, rec.get('debris'), d, 'exists' if d in img else 'is missing'))
        if d in img: hs.append(raw[d])
        for v in rec.get('variants', []):
            for piece in v:
                for k in ('atlas', 'canvas'):
                    r = piece.get(k)
                    if (not isinstance(r, list) or len(r) != 4 or
                            not all(type(x) in (float, int) and 0 <= x <= 1 for x in r) or
                            r[0] >= r[2] or r[1] >= r[3]):
                        probs.append('wreckdata.json: %s %s rect out of range %s' % (a, k, r))
        if a in img: layer(a, 'wreck', sha('\n'.join(hs).encode()))
    for n in img:
        m = re.match(r'wreck_(.+)_(v\d+|debris)$', n)
        if not m: continue
        a, suffix = m.groups()
        if a not in wd: probs.append('%s has no wreckdata.json record' % n)
        elif suffix != 'debris' and suffix not in {'v%d' % i for i in range(1, len(wd[a]['variants']) + 1)}:
            probs.append('%s is not listed in wreckdata.json' % n)

    # 4. hotspots (ModFxData, from src/genfxdata.py) and moving parts (ModParts): keys must name an image
    keys, fx = fxdata_rows(open(os.path.join(root, MOD, 'ModFxData.java'), encoding='utf-8').read())
    for k in keys:
        if k.upper() == k: continue   # stock ship enums (POLICE, DEFAULT, ...)
        if k not in img: probs.append('ModFxData key %s has no image' % k)
        else: layer(k, 'fxdata', sha(fx[k].encode()))
    pr = parts_rows(open(os.path.join(root, MOD, 'ModParts.java'), encoding='utf-8').read())
    for k, v in sorted(pr.items()):
        if k not in img: probs.append('ModParts key %s has no image' % k)
        else: layer(k, 'parts', sha(v.encode()))
    gaps = {}
    for n in img:
        m = re.match(r'(.+?)_stage([1-5])$', n)
        if m: gaps.setdefault(m.group(1), set()).add(int(m.group(2)))
    info = ['stage forms %s: %s (missing ones fall back to the nearest approved form)' % (b, ','.join(map(str, sorted(v))))
            for b, v in sorted(gaps.items()) if v != {1, 2, 3, 4, 5}]
    return probs, record, info


def stale(record, lock):
    out = []
    for n, old in sorted(lock.items()):
        cur = record.get(n)
        if cur is None:
            out.append('%s: in the lock but its image or every layer is gone (run --write if intended)' % n)
            continue
        missing = sorted(set(old['layers']) - set(cur['layers']))
        if missing: out.append('%s lost layers: %s (run --write if intended)' % (n, ', '.join(missing)))
        if cur['sha'] == old['sha']: continue
        same = [l for l, h in sorted(old['layers'].items()) if cur['layers'].get(l) == h and not l.startswith('stage')]
        if same: out.append('%s changed but these layers did not: %s (regenerate them, or --write after a look)' % (n, ', '.join(same)))
    return out


def check_staged(files, build):
    # An all-build delta survives upgrades. Only an explicit per-build
    # replacement can shadow an APK name. Match the runtime's logical stem.
    seen = set()
    apk = {os.path.splitext(n)[0] for n in os.listdir(os.path.join(ROOT, DIRS[0]))
           if n.endswith(('.webp', '.png'))}
    for rel, _ in files:
        if not rel.startswith('modart/'): continue
        name, ext = os.path.splitext(rel[len('modart/'):])
        if ext not in ('.webp', '.png'): continue
        if name in seen: sys.exit('duplicate staged art name: ' + name)
        seen.add(name)
        if build == 0 and name in apk:
            sys.exit('build-0 art shadows APK: ' + name)
    probs, record, _ = analyse(ROOT, files)
    lock = os.path.join(ROOT, LOCK)
    if os.path.isfile(lock):
        probs += stale(record, json.load(open(lock)))
    if probs:
        sys.exit('staged hull layers disagree: ' + '\n'.join(probs))


def main(argv):
    root = ROOT
    if '--root' in argv: root = argv[argv.index('--root') + 1]
    lock_path = os.path.join(root, LOCK)
    probs, record, info = analyse(root)
    # Record the actual source pack as well as the existing form, mask,
    # hotspot, parts and wreck fingerprints. Staging paths never replace it.
    catalog = images(root)
    for name, entry in record.items():
        entry['source'] = os.path.relpath(catalog[name], root) if name in catalog else 'stock'
    for i in info: print('info ' + i)
    if '--write' in argv:
        if probs:
            print('\n'.join('PROBLEM ' + p for p in probs)); print('HULL-ASSETS FAIL (%d); lock not written' % len(probs)); return 1
        os.makedirs(os.path.dirname(lock_path), exist_ok=True)
        with open(lock_path, 'w') as f: json.dump(record, f, indent=0, sort_keys=True); f.write('\n')
        print('wrote %s: %d images' % (LOCK, len(record))); return 0
    lock = json.load(open(lock_path)) if os.path.exists(lock_path) else None
    if lock is None: probs.append('no lock file %s (run --write once)' % LOCK)
    else:
        probs += stale(record, lock)
        for name in sorted(record.keys() & lock.keys()):
            if record[name] != lock[name]:
                probs.append(name + ': source or layers differ from approved lock (review before --write)')
        new = sorted(set(record) - set(lock))
        if new: probs.append('not in the lock yet: %s (run --write after a look)' % ', '.join(new[:12]) + (' ...' if len(new) > 12 else ''))
    for p in probs: print('PROBLEM ' + p)
    print('HULL-ASSETS OK: %d images with layers' % len(record) if not probs else 'HULL-ASSETS FAIL (%d)' % len(probs))
    return 1 if probs else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
