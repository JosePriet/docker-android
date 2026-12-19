"""Expected per-pilot outcomes. No fitting of income parameters to target times."""
import json
from pathlib import Path
import sys

CATALOG = Path(__file__).with_name('catalog.json')
TARGETS = {'Cruiser': 2, 'Battleship': 8, 'Titan': 20}
# Scenario assumptions. A co-op host sees more kills, not the guest's wallet.
KILLS = (40, 4, 0.3)
WEIGHTS = (1, 2, 8)
COOP_RATE = 1.5
CLEAR_LEVEL = 20
STEP = .02
GEAR = .50
MISSION_MULT = 3


def route(data):
    """Cheapest standard line. Stock ships have no class licence. Keep owned hulls."""
    owned = {'Frigate'}
    result = []
    ships = data['ships']
    for cls in TARGETS:
        candidates = []
        for name, h in ships.items():
            if h['cls'] != cls or h['gate'] not in ('stock', 'license'):
                continue
            if h['gate'] == 'license':
                prerequisite = {'Cruiser': 'Destroyer', 'Battleship': 'Battlecruiser', 'Titan': 'Battleship'}[cls]
                if prerequisite not in owned or (cls != 'Titan' and h['tech'] == 2):
                    continue
            candidates.append((h['price'], h['level'], name))
        _, _, name = min(candidates)
        result.append(dict(ships[name], name=name))
        owned.add(cls)
    return result


def rates(data, coop):
    kills = [n * (COOP_RATE if coop else 1) for n in KILLS]
    units = sum(n * w for n, w in zip(kills, WEIGHTS))
    drops = sum(n * p for n, p in zip(kills, data['rareP']))
    salvage = sum(n*w*p*k for n, w, p, k in zip(kills, WEIGHTS, data['rareP'], data['rareK']))
    gross = units + salvage + 1.5 * MISSION_MULT
    return dict(kills=units, salvage=salvage, drops=drops, bosses=kills[2],
                parts=drops + .15*kills[1] + 2*kills[2], gross=gross,
                net=gross - 3 * min(2, .05*gross))


def simulate(data, coop=False, clear=False, awards='matchedXp'):
    """A separate save fork for each first full refit. No later purchases on that fork."""
    r = rates(data, coop)
    rows = route(data)
    lv = index = 0
    xp = earned = spent = 0.
    paid = False
    for step in range(int(600 / STEP)):
        t = step * STEP
        if clear and not paid and lv >= CLEAR_LEVEL:
            earned += data['ccef']
            paid = True
        for i, h in enumerate(rows):
            if lv >= h['level']:
                h.setdefault('unlock', t)
            if index == i:
                if earned - spent >= h['price']:
                    h.setdefault('cash', t)
                cost = h['price'] * (1 + GEAR)
                if earned - spent >= cost:
                    h.setdefault('fitted', t)
                    if 'unlock' in h:
                        spent += cost
                        index += 1
                        h.update(buy=t, refit_goal=spent+h['refit'])
            if 'buy' in h and 'full' not in h:
                pool = data.get('pool_' + h['core'], 1)
                cores = t * r['bosses'] * data['coreChance'] / pool
                if earned >= h['refit_goal'] and t * r['parts'] >= data['parts'] and (paid or cores >= 1):
                    h['full'] = t
        if all('full' in h for h in rows):
            return rows
        earned += STEP * data['bounty'][lv] * r['net']
        if awards == 'legacy':
            xp += STEP * 7 * (lv+1)**1.5 * r['kills']
        else:
            xp += STEP * (COOP_RATE if coop else 1) * sum(
                count * paid for count, paid in zip(KILLS, data[awards][lv]))
        while lv < len(data['xp'])-1 and xp >= data['xp'][lv]:
            xp -= data['xp'][lv]
            lv += 1
    raise ValueError('unreachable milestone')


def report(data, path):
    lines = ['# Space Corsair catalog pace', '',
             'Hours from L0, zero cash and the starter frigate. The cheapest eligible route retains its ships.',
             'Cash covers the bare hull. Fitted includes 50% for gear. Buy requires fitting, level and licence.',
             'Full is a separate save fork at each purchase, diverting subsequent income to that ship alone.',
             'It requires all ten refits, %d parts and one matching core. Materials accrue from the start.' % data['parts'],
             '', '| Run | Hull | Price | Level | Cash h | Fitted h | Unlock h | Buy h | Full h | Target h |',
             '|---|---|---:|---:|---:|---:|---:|---:|---:|---:|']
    scenarios = {}
    for coop in (False, True):
        for clear in (False, True):
            label = ('Co-op host' if coop else 'Solo') + (' + CCEF' if clear else '')
            scenarios[label] = rows = simulate(data, coop, clear)
            for h in rows:
                times = ' | '.join('%.2f' % h[k] for k in ('cash', 'fitted', 'unlock', 'buy', 'full'))
                lines.append(f"| {label} | {h['cls']} ({h['name']}) | {h['price']:,} | {h['level']} | {times} | {TARGETS[h['cls']]} |")
    lines += ['', '## Solo purchase sensitivity (hours)', '',
              '| Kill XP | Cruiser | Battleship | Titan |', '|---|---:|---:|---:|']
    for key, label in [('legacy', 'Original power law'), ('proxyXp', 'Power law rounded per kill + floor'),
                       ('stockXp', 'Spec rows before'), ('matchedXp', 'Spec rows + floor')]:
        times = ' | '.join('%.2f' % h['buy'] for h in simulate(data, awards=key))
        lines.append(f'| {label} | {times} |')
    # B2-04 validates event rewards against these machine-readable report lines.
    coef = data['bounty'][0]
    if any(abs(value / (coef * (lv + 1)**1.2) - 1) > 1e-5 for lv, value in enumerate(data['bounty'])):
        raise ValueError('bounty curve changed, review event budgets')
    lines += ['', '## Event reward inputs', '', '```', f'BOUNTY_COEF = {coef}', 'BOUNTY_EXP = 1.2',
              f'MISSION_MULT = {MISSION_MULT}', '```']
    lines += ['', '## Assumptions and limits', '',
              '- Each 0.02 h step models 40 normal, 4 elite and 0.3 heavy kills/h. Matched XP uses Basic, elite Basic and an Albatros as the high-XP proxy. Credits still use 1/2/8. No mission XP on this farming route.',
              '- Assume 1.5 average missions/h worth three bounties each, three deaths/h costing two bounties each capped at 15% combined, no resale or other spending.',
              '- Co-op models a host at 1.5× kill throughput, shared XP and personal loot. No wallet pooling. This is a sensitivity estimate.',
              f"- CCEF means one successful clear at L{CLEAR_LEVEL} for {data['ccef']:,} credits and cores. Its timing is assumed. No repeat, hunt time or alien-credit conversion.",
              '- Expected materials include rare salvage, 15% elite parts, two parts per boss and targeted stock boss pools. One expected core is a planning threshold, not a guaranteed drop. No renegade hunts.',
              '- No reputation, premium, retired or dev hulls. Stock purchases bypass mod licences. Both standard titans tie on price and level. The ID breaks ties.',
              '', '## Standard ship catalog', '',
              '| ID | Class | Gate | Level | Price | Refit credits | Core |', '|---|---|---|---:|---:|---:|---|']
    for name, h in sorted(data['ships'].items()):
        if h['gate'] in ('stock', 'license'):
            lines.append(f"| {name} | {h['cls']} | {h['gate']} | {h['level']} | {h['price']:,} | {h['refit']:,} | {h['core']} |")
    Path(path).write_text('\n'.join(lines) + '\n')
    return scenarios


if __name__ == '__main__':
    report(json.loads(CATALOG.read_text()), sys.argv[1] if len(sys.argv) > 1 else CATALOG.with_name('econ_report.md'))
