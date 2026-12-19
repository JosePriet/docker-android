"""Fail on catalog or model drift. Show the owner's target misses without tuning away the evidence."""
from pathlib import Path
import argparse
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import econ_sim as sim
import export_catalog as catalog


def require(ok, name):
    if not ok:
        raise SystemExit('PACE-FAIL ' + name)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('out', type=Path)
    ap.add_argument('v34', nargs='?', type=Path, help='legacy additional rare-salvage source check')
    ap.add_argument('--strict-targets', action='store_true', help='require the original 2/8/20 h goals within 25%')
    args = ap.parse_args()
    # During build.sh consume its just-assembled DEX jar. Standalone checks compile current Java.
    candidate = args.out.parent / 'work/game.jar'
    in_build = args.out.parent.name.startswith('.candidate.') and candidate.is_file()
    data = catalog.export(candidate if in_build else None)
    catalog.check(data)
    print('Catalog matches', len(data['ships']), 'hulls')
    if args.v34:
        import re
        for field, key in [('RARE_P', 'rareP'), ('RARE_K', 'rareK')]:
            match = re.search(field + r' = \{([^}]*)\}', args.v34.read_text())
            require(match and [float(v.strip().rstrip('f')) for v in match[1].split(',')] == data[key], field)
    scenarios = sim.report(data, args.out)
    for coop in (False, True):
        r = sim.rates(data, coop)
        p = data['rareP']
        require(r['drops'] >= 1 and p[0] < p[1] <= p[2] and
                abs(r['salvage']/r['kills'] - .5) < 1e-6 and r['kills'] > r['salvage'] > 4.5, 'rare salvage G3')
        require(r['net'] >= .85*r['gross'], 'death penalty')
    for name, rows in scenarios.items():
        require(len(rows) == len(sim.TARGETS), name)
        for h in rows:
            require(0 < h['cash'] <= h['fitted'] and h['buy'] == max(h['unlock'], h['fitted'])
                    and h['full'] >= h['buy'], name + ' milestone order')
    missed = []
    for h in scenarios['Solo']:
        target = sim.TARGETS[h['cls']]
        ok = abs(h['buy'] - target) <= target * .25
        print('on target' if ok else 'outside target', h['cls'], format(h['buy'], '.2f'), 'h vs', target)
        if not ok:
            missed.append(h['cls'])
    # Original proxy remains a reproducible control. Guard the matched route independently.
    for h, baseline in zip(sim.simulate(data, awards='legacy'), (10.20, 13.08, 18.76)):
        require(abs(h['buy'] - baseline) <= sim.STEP, 'legacy control changed for ' + h['cls'])
    for h, baseline in zip(scenarios['Solo'], (2.16, 7.44, 19.78)):
        require(abs(h['buy'] - baseline) <= sim.STEP, 'purchase time changed for ' + h['cls'])
    require(not args.strict_targets or not missed, 'outside original targets ' + ', '.join(missed))
    print('PACE-OK')


if __name__ == '__main__':
    main()
