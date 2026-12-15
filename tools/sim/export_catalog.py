"""Run real Java pricing in a disposable JVM. Also accepts an assembled DEX jar for parity tests."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
MOD = 'fr/testudo/spacecorsair/mod'
CATALOG = HERE / 'catalog.json'


def decode(text):
    data = {'ships': {}}
    for line in text.splitlines():
        field, rest = line.split('\t', 1)
        if field != 'ship':
            data[field] = json.loads(rest)
            continue
        name, cls, tech, level, price, gate, core, refit = rest.split('\t')
        if name in data['ships']:
            raise ValueError('duplicate ' + name)
        data['ships'][name] = dict(cls=cls, tech=int(tech), level=int(level), price=int(price),
                                   gate=gate, core=core, refit=int(refit))
    return data


def export(game=None, classes=None):
    with tempfile.TemporaryDirectory() as tmp:
        cp = [str(game or ROOT / 'work/game_v168.jar'), str(ROOT / 'tools/android-4.1.1.4.jar'),
              str(ROOT / 'work/stubcls')]
        sources = [HERE / 'ExportCatalog.java']
        if classes:
            cp.insert(0, str(classes))
        elif not game:
            sources.extend(sorted((ROOT / 'src/java' / MOD).glob('*.java')))
        subprocess.run(['javac', '--release', '8', '-nowarn', '-cp', os.pathsep.join(cp),
                        '-d', tmp, *sources], check=True)
        return decode(subprocess.check_output(['java', '-Xverify:all', '-cp', os.pathsep.join([tmp] + cp),
                                               MOD.replace('/', '.') + '.ExportCatalog'], text=True))


def check(data, path=CATALOG):
    saved = json.loads(path.read_text())
    if data != saved:
        changed = [k for k in data.keys() | saved.keys() if k != 'ships' and data.get(k) != saved.get(k)]
        a, b = data['ships'], saved['ships']
        changed += [k for k in a.keys() | b.keys() if a.get(k) != b.get(k)]
        raise SystemExit('PACE-FAIL catalog drift: ' + ', '.join(sorted(changed)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--game-jar', type=Path)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    catalog = export(args.game_jar)
    if args.write:
        CATALOG.write_text(json.dumps(catalog, sort_keys=True, indent=2) + '\n')
    else:
        check(catalog)
    print('Catalog OK', len(catalog['ships']))
