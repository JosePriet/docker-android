# Gear batch 1 (owner 2026-12-31): 67 SpaceObjectType constants 0x15a..0x19c (values 0x19d): 45 guns from ModWeapons.extraSpec,
# 22 shields / boosters / drives / missiles from ModGear.spec. PlayerShip.applyDamage -> ModGear.shieldHit (late shields),
# PlayerShip thrust -> ModGear.boostUse (Afterglow). Same constructor as hooks48_lance. Run ONCE (after hooks97_achdmg).
B = 'work/smali/fr/testudo/spacecorsair/'
def rd(p): return open(B + p).read()
def wr(p, s): open(B + p, 'w').write(s)

GUNS = ["modRailgun", "modAutocannon", "modArtillery", "modBlaster", "modDisintegrator", "modArcProjector", "modFlak", "modLance", "modBioSpine"]
# suffix, rarity, price (sell value = 25%); order = ModWeapons.EXTRA
TIERS = [("Van", "LEGENDARY", 150000), ("Par", "LEGENDARY", 400000), ("Fld", "RARE", 60000), ("Vet", "RARE", 200000), ("Ast", "EXCEPTIONAL", 420000)]
# name, rarity, label id, weight, drawable id, desc id (stock ids of the same kind; ModGear supplies the texts).
SH = (0x7f07033a, 0x82, 0x7f0200d0, 0x7f0700ed)
BO = (0x7f0702ad, 0x32, 0x7f0200c5, 0x7f0700ff)
HY = (0x7f0702d4, 0x32, 0x7f0200b9, 0x7f070109)
TO = (0x7f070273, 0x5f, 0x7f0200e6, 0x7f0700f2)
MI = (0x7f07033f, 0x50, 0x7f0200e6, 0x7f070110)
GEAR = [(f'modBulkhead{i}', 'LEGENDARY', SH) for i in (1, 2, 3)] + [(f'modFlicker{i}', 'LEGENDARY', SH) for i in (1, 2, 3)] \
    + [(f'modRampart{i}', 'EXCEPTIONAL', SH) for i in (1, 2, 3)] + [(f'modPatrolShield{i}', 'RARE', SH) for i in (1, 2, 3)] \
    + [('modSlipstream', 'EXCEPTIONAL', BO), ('modAfterglow', 'LEGENDARY', BO), ('modLongstride', 'EXCEPTIONAL', HY), ('modFarwake', 'LEGENDARY', HY)] \
    + [(f'modHullcracker{i}', 'EXCEPTIONAL', TO) for i in (1, 2, 3)] + [(f'modOsmium{i}', 'RARE', MI) for i in (1, 2, 3)]
FIRST = 0x15a

p = 'business/loot/SpaceObjectType.smali'; s = rd(p)
G = 'Lfr/testudo/spacecorsair/'
T = G + 'business/loot/SpaceObjectType;'
CTOR = f'{T}-><init>(Ljava/lang/String;I{G}business/loot/LootRarety;IIIZZ{G}business/economy/Price;{G}business/loot/stuff/GearSpec;I)V'
assert 'modBulkhead1' not in s
entries = []   # name, rarity, label, weight, drawable, price, spec call, spec index, desc
for f, b in enumerate(GUNS):
    for t, (suf, rar, price) in enumerate(TIERS):
        entries.append((b + suf, rar, 0x7f070265, 0xa, 0x7f0200ca, price, 'ModWeapons;->extraSpec', f * len(TIERS) + t, 0x7f0700ee))
for i, (n, rar, (lab, w, dr, desc)) in enumerate(GEAR):
    entries.append((n, rar, lab, w, dr, 100000, 'ModGear;->spec', i, desc))   # price: ModV35.prices sets it by rarity and level
assert len(entries) == 67 and len({e[0] for e in entries}) == 67

fields = ''.join(f'\n.field public static final enum {e[0]}:{T}\n' for e in entries)
f0 = f'.field public static final enum modPhoenixLanceMk3:{T}\n'; assert s.count(f0) == 1
s = s.replace(f0, f0 + fields, 1)
a = f'    sput-object v0, {T}->modPhoenixLanceMk3:{T}\n'; assert s.count(a) == 1
code = put = ''
for k, (n, rar, lab, w, dr, price, call, idx, desc) in enumerate(entries):
    o = FIRST + k
    code += f'''
    new-instance v0, {T}
    const-string v1, "{n}"
    const/16 v2, {hex(o)}
    sget-object v3, {G}business/loot/LootRarety;->{rar}:{G}business/loot/LootRarety;
    const v4, {hex(lab)}
    const/16 v5, {hex(w)}
    const v6, {hex(dr)}
    const/4 v7, 0x0
    const/4 v8, 0x1
    const v9, {hex(price)}
    invoke-static {{v9}}, {G}business/economy/Price;->newStatic(I){G}business/economy/Price;
    move-result-object v9
    const/16 v10, {hex(idx)}
    invoke-static {{v10}}, {G}mod/{call}(I){G}business/loot/stuff/GearSpec;
    move-result-object v10
    const v11, {hex(desc)}
    invoke-direct/range {{v0 .. v11}}, {CTOR}
    sput-object v0, {T}->{n}:{T}
'''
    put += f'''
    const/16 v1, {hex(o)}
    sget-object v2, {T}->{n}:{T}
    aput-object v2, v0, v1
'''
s = s.replace(a, a + code)
old = f'    const/16 v0, 0x15a\n\n    new-array v0, v0, [{T}'; assert s.count(old) == 1
s = s.replace(old, old.replace('0x15a', hex(FIRST + len(entries))))
a2 = f'    sget-object v2, {T}->modPhoenixLanceMk3:{T}\n    aput-object v2, v0, v1\n'; assert s.count(a2) == 1
s = s.replace(a2, a2 + put)

q = 'business/player/PlayerShip.smali'; ps = rd(q)
old = f'    invoke-virtual {{v1, p1, p3}}, {G}business/player/Shield;->applyDamage(F{G}business/projectiles/Projectile;)F\n'
assert ps.count(old) == 1
ps = ps.replace(old, f'    invoke-static {{v1, p1, p3}}, {G}mod/ModGear;->shieldHit({G}business/player/Shield;F{G}business/projectiles/Projectile;)F\n')
old = f'''    iget-object v1, p0, {G}business/player/PlayerShip;->boosterSpec:{G}business/loot/stuff/booster/BoosterSpec;

    iget v1, v1, {G}business/loot/stuff/booster/BoosterSpec;->shieldConsumeBySecInPourc:F
'''
assert ps.count(old) == 1
ps = ps.replace(old, f'''    invoke-static {{p0, p1, p2}}, {G}mod/ModGear;->boostUse({G}business/player/PlayerShip;J)F

    move-result v1
''')
wr(p, s)
wr(q, ps)
print('hooks101_gear ok')
