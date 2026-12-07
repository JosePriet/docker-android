# v66 Helion cloak (owner picks 2026-12-02). Run ONCE.
# 1) PlayerShip.applyDamage: f = ModHelion.playerDamage(this, f, sender, projectile) first, before ModResolute.playerDamage
#    (a mine breaks the small veil, the flight shield takes its share, a cloaked Far Meridian takes 10% less).
# 2) Element.applyColide and PlayerShip.applyColide, first: return when ModHelion.passes(this, other) (asteroids pass
#    through a veiled ship).
# 3) Ennemis.initAttackTarget / initChase, first: return when ModHelion.blocks(this, target) (a veiled target cannot be
#    acquired; the NPC searches instead).
# 4) CivilShip.setAtackPlayerMode / attackPlayerIfItNotTheCaseAlready, first: return when ModHelion.blocksCivil(this).
import re

S = 'work/smali/fr/testudo/spacecorsair/'


def first(path, header, code):
    s = open(S + path).read()
    i = s.index(header)
    assert s.count(header) == 1, header
    j = s.index('    .prologue\n', i)
    assert j < s.index('.end method', i), header
    j += len('    .prologue\n')
    s = s[:j] + code + s[j:]
    open(S + path, 'w').write(s)


# 1
P1 = S + 'business/player/PlayerShip.smali'
s = open(P1).read()
old = '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->playerDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F
'''
assert s.count(old) == 1
s = s.replace(old, '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModHelion;->playerDamage(Lfr/testudo/spacecorsair/business/player/PlayerShip;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result p1

''' + old)
open(P1, 'w').write(s)

# 2
PASS = '''    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->passes(Lfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :helion_collide

    return-void

    :helion_collide
'''
first('business/Element.smali', '.method public applyColide(Lfr/testudo/spacecorsair/business/Element;I)V', PASS)
first('business/player/PlayerShip.smali', '.method public applyColide(Lfr/testudo/spacecorsair/business/Element;I)V', PASS)

# 3
first('business/ennemis/Ennemis.smali', '.method public final initAttackTarget(Lfr/testudo/spacecorsair/business/Element;)V', '''    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->blocks(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :helion_seen

    return-void

    :helion_seen
''')
first('business/ennemis/Ennemis.smali', '.method public initChase(Lfr/testudo/spacecorsair/business/Element;)Lfr/testudo/spacecorsair/business/ennemis/Ennemis;', '''    invoke-static {p0, p1}, Lfr/testudo/spacecorsair/mod/ModHelion;->blocks(Lfr/testudo/spacecorsair/business/ennemis/Ennemis;Lfr/testudo/spacecorsair/business/Element;)Z

    move-result v0

    if-eqz v0, :helion_seen

    return-object p0

    :helion_seen
''')

# 4
CIV = '''    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModHelion;->blocksCivil(Lfr/testudo/spacecorsair/business/world/civil/CivilShip;)Z

    move-result v0

    if-eqz v0, :helion_seen

    return-void

    :helion_seen
'''
first('business/world/civil/CivilShip.smali', '.method public setAtackPlayerMode()V', CIV)
first('business/world/civil/CivilShip.smali', '.method public attackPlayerIfItNotTheCaseAlready()V', CIV)
print('hooks66_helion ok')
