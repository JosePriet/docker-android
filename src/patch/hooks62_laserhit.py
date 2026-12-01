# v60 two-agent check (2026-12-01): a stock EnergyLaser hit drew ModShots' impact AND the stock red particles.
#   EnergyLaser.onImpactWithElement: ModShots.laserHit now returns boolean; true skips ParticuleFactory.addRed.
# Run ONCE after hooks61_shots (logged in work/HOOKS_APPLIED.txt).
p = 'work/smali/fr/testudo/spacecorsair/business/projectiles/EnergyLaser.smali'
s = open(p).read()
assert 'mod_laserhit_stock' not in s, 'hooks62_laserhit already applied'
PJ = 'Lfr/testudo/spacecorsair/business/projectiles/Projectile;'
EL = 'Lfr/testudo/spacecorsair/business/Element;'
old = f'''    invoke-static {{p0, p1}}, Lfr/testudo/spacecorsair/mod/ModShots;->laserHit({PJ}{EL})V
'''
assert s.count(old) == 1
s = s.replace(old, f'''    invoke-static {{p0, p1}}, Lfr/testudo/spacecorsair/mod/ModShots;->laserHit({PJ}{EL})Z
    move-result v0
    if-eqz v0, :mod_laserhit_stock
    return-void
    :mod_laserhit_stock
''')
open(p, 'w').write(s)
print('hooks62_laserhit ok')
