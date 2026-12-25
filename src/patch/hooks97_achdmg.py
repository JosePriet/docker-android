# v50 (Astra v49 directive audit #4): doomsday overkill no longer inflates the damage-dealt achievements. Run ONCE.
# Element.applyProjectileHit: the stock `float-to-int v3, v0` before addDamageMadeByPlayer becomes
# v3 = ModTitan.achDamage(this, v0, projectile), which caps a doomsday shot's credit at the target's remaining hull.
P = 'work/smali/fr/testudo/spacecorsair/business/Element.smali'
s = open(P).read()
old = '''    float-to-int v3, v0

    invoke-static {v3}, Lfr/testudo/spacecorsair/game/achievements/AchievementEventListener;->addDamageMadeByPlayer(I)V
'''
assert s.count(old) == 1
s = s.replace(old, '''    invoke-static {p0, v0, p1}, Lfr/testudo/spacecorsair/mod/ModTitan;->achDamage(Lfr/testudo/spacecorsair/business/Element;FLfr/testudo/spacecorsair/business/projectiles/Projectile;)I

    move-result v3

    invoke-static {v3}, Lfr/testudo/spacecorsair/game/achievements/AchievementEventListener;->addDamageMadeByPlayer(I)V
''')
open(P, 'w').write(s)
print('hooks97_achdmg ok')
