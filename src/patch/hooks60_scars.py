# Damage states (owner 2026-11-28/30): hit marks by weapon family and the killing family for wrecks. Run ONCE.
# Element.applyDamage(f, sender, projectile): ModScars.damage(this, f, sender, projectile) right after the killer is
# credited (Mod.creditKiller) and before the hull drops, so a killing blow is known when Element.onDestroyed runs.
# Every subclass override (Ennemis, CivilShip, PoliceShip, PlayerShip after its shield...) ends in this method.
P = 'work/smali/fr/testudo/spacecorsair/business/Element.smali'
s = open(P).read()
old = '''.method public applyDamage(FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
    .registers 11

    .prologue
    invoke-static {p2}, Lfr/testudo/spacecorsair/mod/Mod;->creditKiller(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/Element;
    move-result-object p2
'''
assert s.count(old) == 1
s = s.replace(old, old + '''
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModScars;->damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
''')
open(P, 'w').write(s)
print('hooks60_scars ok')
