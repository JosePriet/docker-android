# v45 in-game updates: builds a content pack zip from a folder holding modart/ modsfx/ lang/ music/ data/ (only those).
#   python3 -I tools/updates/pack_build.py SRC_DIR OUT.zip --id content-53-1 --build 53 [--api 1] [--remove modart/name ...]
# WebP/PNG/OGG are stored (already compressed), JSON/TXT deflated. Paths outside the allowed folders are refused.
# music/ and data/ (tune.txt, text.json) need build 53 or later (phase 2); data files are checked here.
import argparse, json, os, re, sys, zipfile
ALLOWED = ('modart/', 'modsfx/', 'lang/', 'music/', 'data/', 'covers/', 'loading/'); EXTS = ('.webp', '.png', '.ogg', '.json', '.txt')
# v50 launch art (ModContent.safeName): covers/index.json + covers/<name>.webp, loading/sequence.json + loading/<name>.webp
LAUNCH = {'covers/': ('covers/index.json', r'covers/[a-z0-9_]{1,64}\.webp'), 'loading/': ('loading/sequence.json', r'loading/[a-z0-9_]{1,64}\.webp')}
VIDEO = {'video/prologue_prelude.mp4', 'video/genesis_recovery.mp4'}; VIDEO_MAX = 9000000   # ModBriefing.PRE / LOSS
SINGLE = VIDEO | {'ui/splash_emblem.webp'}   # exact names ModContent.safeName accepts outside the folders above
DATA = {'data/tune.txt', 'data/text.json'}
TABLES = ('ModFactionData.', 'ModV30Data.', 'ModRepData.')
LOCKED = {'KEYS', 'SITE_SECTOR', 'SITE_HULLS', 'SECRET_SHIP', 'SECRET_WEAPON'}

def check_data(rel, p):
    if rel not in DATA: sys.exit('unknown data file (only %s): %s' % (', '.join(sorted(DATA)), rel))
    if rel == 'data/tune.txt':
        here = os.path.dirname(os.path.abspath(__file__))
        src = open(os.path.join(here, '..', '..', 'src/java/fr/testudo/spacecorsair/mod/ModTune.java'), encoding='utf-8').read()
        for n, l in enumerate(open(p, encoding='utf-8'), 1):
            l = l.strip()
            if not l or l.startswith('#'): continue
            k, _, v = l.partition('=')
            if not _: sys.exit('tune.txt:%d: not key=value' % n)
            float(v)
            if '"%s"' % k.strip() not in src: sys.exit('tune.txt:%d: unknown key %s (see ModTune.KEYS)' % (n, k.strip()))
    else:
        d = json.load(open(p, encoding='utf-8'))
        for k, v in d.items():
            parts = k.split('.')
            if not k.startswith(TABLES) or len(parts) not in (3, 4) or parts[1] in LOCKED or not all(x.isdigit() for x in parts[2:]):
                sys.exit('text.json: bad key %s (Class.FIELD.i[.j], classes %s)' % (k, TABLES))
            if not isinstance(v, str): sys.exit('text.json: %s must be a string (numbers as "12")' % k)
ap = argparse.ArgumentParser()
ap.add_argument('src'); ap.add_argument('out'); ap.add_argument('--id', required=True); ap.add_argument('--build', type=int, required=True)
ap.add_argument('--api', type=int, default=1); ap.add_argument('--remove', nargs='*', default=[])
ap.add_argument('--wreck-overlay', action='store_true', help='only the Crimson Throne atlases for this APK build')
a = ap.parse_args()
import re
assert re.fullmatch(r'[A-Za-z0-9._-]{1,64}', a.id), 'bad id'
files = []
for root, _, fs in os.walk(a.src):
    for f in fs:
        p = os.path.join(root, f); rel = os.path.relpath(p, a.src).replace(os.sep, '/')
        if rel in SINGLE:
            if rel in VIDEO and os.path.getsize(p) > VIDEO_MAX: sys.exit('video over %d bytes: %s' % (VIDEO_MAX, rel))
            files.append((rel, p)); continue
        if not rel.startswith(ALLOWED) or not rel.lower().endswith(EXTS) or '..' in rel: sys.exit('not allowed in a pack: ' + rel)
        if rel.startswith('data/'): check_data(rel, p)
        for folder, (index, art) in LAUNCH.items():
            if rel.startswith(folder):
                if rel != index and not re.fullmatch(art, rel): sys.exit('bad launch-art name (%s or %s): %s' % (index, art, rel))
                if rel == index: json.load(open(p, encoding='utf-8'))
        if rel.startswith('music/') and not rel.endswith('.ogg'): sys.exit('music must be .ogg named like res/raw: ' + rel)
        files.append((rel, p))
if any(rel.startswith('modart/') for rel, _ in files):   # review p2-assets: no art pack while a hull's layers disagree
    here = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, os.path.join(here, '..', '..', 'scripts'))
    import hull_assets
    hull_assets.check_staged(files, a.build)
    if hull_assets.main([]) != 0: sys.exit('hull layers disagree (scripts/hull_assets.py): pack not built')
if a.wreck_overlay or any(rel.startswith('modart/wreck_') for rel, _ in files):
    if not files or not any(rel.startswith('modart/') for rel, _ in files):
        sys.exit('missing wreck art')
    import wreck_revisions as wr
    tags = wr.generate()
    throne = {name for name in tags if name.startswith('wreck_crimson_throne_')}
    if a.wreck_overlay and a.build <= 54:
        sys.exit('the Throne overlay needs a new, specific APK build')
    packed, seen = [], set()
    for rel, p in files:
        if not rel.startswith('modart/wreck_'):
            if not a.wreck_overlay: packed.append((rel, p))
            continue
        name = wr.Path(rel).stem
        if name not in tags or rel != 'modart/' + name + '.webp':
            sys.exit('unknown or pre-tagged wreck atlas: ' + rel)
        if (name in throne) != a.wreck_overlay: continue
        if wr.Path(p).read_bytes() != (wr.ART / (name + '.webp')).read_bytes():
            sys.exit('staged atlas differs from APK revision: ' + rel)
        packed.append(('modart/' + tags[name] + '.webp', p))
        seen.add(name)
    if a.wreck_overlay and (seen != throne or len(seen) != 4 or a.remove):
        sys.exit('expected just the four Throne atlases and no removals')
    if not packed: sys.exit('no shared assets (use --wreck-overlay for the Throne)')
    files = packed
if a.build == 0:   # asset pack for every build (ModContent.ANY_BUILD): new art only, nothing removed
    if a.remove: sys.exit('an asset pack (--build 0) cannot remove anything')
    for rel, _ in files:
        if not rel.startswith('modart/'): sys.exit('an asset pack (--build 0) holds modart/ only: ' + rel)
for r in a.remove:
    if not r.startswith(ALLOWED) or '..' in r: sys.exit('bad remove: ' + r)
info = 'id=%s\nbuild=%d\napi=%d\n' % (a.id, a.build, a.api) + ''.join('remove=%s\n' % r for r in a.remove)
with zipfile.ZipFile(a.out, 'w') as z:
    z.writestr(zipfile.ZipInfo('pack.txt'), info, zipfile.ZIP_DEFLATED)
    for rel, p in sorted(files):
        z.write(p, rel, zipfile.ZIP_STORED if rel.lower().endswith(('.webp', '.png', '.ogg', '.mp4')) else zipfile.ZIP_DEFLATED)
print('%s: %d files, %d bytes' % (a.out, len(files), os.path.getsize(a.out)))
