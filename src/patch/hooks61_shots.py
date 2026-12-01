# v60 weapon shots (owner picks 2026-11-30): stock EnergyLaser (pirates, unaffiliated ships, turrets) drawn by ModShots.
#   EnergyLaser.getDrawableObject -> ModShots.laser(this) first (null = stock sprite)
#   EnergyLaser.onImpactWithElement -> ModShots.laserHit(this, target) before the stock red particles
# Run ONCE (logged in work/HOOKS_APPLIED.txt).
B = 'work/smali/fr/testudo/spacecorsair/'
p = B + 'business/projectiles/EnergyLaser.smali'
s = open(p).read()
assert 'ModShots' not in s, 'hooks61_shots already applied'
PJ = 'Lfr/testudo/spacecorsair/business/projectiles/Projectile;'
EL = 'Lfr/testudo/spacecorsair/business/Element;'
DR = 'Lfr/testudo/spacecorsair/display/Drawable;'

old = '''.method public getDrawableObject()Lfr/testudo/spacecorsair/display/Drawable;
    .registers 2

    .prologue
'''
assert s.count(old) == 1
s = s.replace(old, old + f'''    invoke-static {{p0}}, Lfr/testudo/spacecorsair/mod/ModShots;->laser({PJ}){DR}
    move-result-object v0
    if-eqz v0, :mod_shots_stock
    return-object v0
    :mod_shots_stock
''')

old = '''.method public onImpactWithElement(Lfr/testudo/spacecorsair/business/Element;)V
    .registers 3

    .prologue
'''
assert s.count(old) == 1
s = s.replace(old, old + f'''    invoke-static {{p0, p1}}, Lfr/testudo/spacecorsair/mod/ModShots;->laserHit({PJ}{EL})V
''')
open(p, 'w').write(s)
print('hooks61_shots ok')
