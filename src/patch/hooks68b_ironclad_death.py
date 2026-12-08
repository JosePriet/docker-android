# v68 Ironclad armour comes back on death. Run ONCE.
# PlayerShip.onDestroyed(Z): ModIronclad.playerDestroyed(this) right after the "already removed" check, where the
# explosion starts. ModCaps.tick never sees the dead frame (doPhysic stops), so the restore needs the game's own death call.
P = 'work/smali/fr/testudo/spacecorsair/business/player/PlayerShip.smali'
s = open(P).read()
old = '''.method public onDestroyed(Z)V
    .registers 9

    .prologue
    const v6, 0x3e99999a    # 0.3f

    const/4 v2, 0x0

    .line 800
    iget-boolean v0, p0, Lfr/testudo/spacecorsair/business/player/PlayerShip;->removed:Z

    if-nez v0, :cond_71

'''
assert s.count(old) == 1
s = s.replace(old, old + '''    invoke-static {p0}, Lfr/testudo/spacecorsair/mod/ModIronclad;->playerDestroyed(Lfr/testudo/spacecorsair/business/player/PlayerShip;)V

''')
open(P, 'w').write(s)
print('hooks68b_ironclad_death ok')
