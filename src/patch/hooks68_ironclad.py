# v68 Ironclad armour (owner picks 2026-12-02). Run ONCE.
# Element.applyDamage(f, sender, projectile): f = ModIronclad.damage(this, f, sender, projectile) right after
# ModResolute.enemyDamage, before ModScars.damage. The player's own applyDamage ends here after its shield, so this sees
# the hull part of every hit (player and NPC): armour takes 75% while it lasts, the base hull the rest.
P = 'work/smali/fr/testudo/spacecorsair/business/Element.smali'
s = open(P).read()
old = '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModResolute;->enemyDamage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result p1

'''
assert s.count(old) == 1
s = s.replace(old, old + '''    invoke-static {p0, p1, p2, p3}, Lfr/testudo/spacecorsair/mod/ModIronclad;->damage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/Element;Lfr/testudo/spacecorsair/business/projectiles/Projectile;)F

    move-result p1

''')
open(P, 'w').write(s)
print('hooks68_ironclad ok')
