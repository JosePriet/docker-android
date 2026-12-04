# v64 Resolute shield emitters (owner picks 2026-12-02). Run ONCE.
# 1) PlayerShip.applyDamage(f, sender, projectile): f = ModResolute.playerDamage(this, f, sender, projectile) first,
#    before ModPrologue.damage and the shield (15% reduction, 13 s window, trigger window; every damage path).
# 2) Element.applyDamage(f, sender, projectile): f = ModResolute.enemyDamage(this, f, sender, projectile) right after
#    Mod.creditKiller, before ModScars.damage (police Resolute: 70% less in its window, hull trigger window).
P1 = 'work/smali/fr/testudo/spacecorsair/business/player/PlayerShip.smali'
s = open(P1).read()
old = '''    .prologue
    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModPrologue;->damage(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F
'''
assert s.count(old) == 1
s = s.replace(old, '''    .prologue
    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result p1

    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModPrologue;->damage(Lfr/testudo/spacecorsair/business/player/PlayerShip;F)F
''')
open(P1, 'w').write(s)
P2 = 'work/smali/fr/testudo/spacecorsair/business/Element.smali'
s = open(P2).read()
old = '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModScars;->damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)V
'''
assert s.count(old) == 1
s = s.replace(old, '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->enemyDamage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result p1

''' + old)
open(P2, 'w').write(s)
print('hooks64_resolute ok')
