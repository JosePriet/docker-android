# After a game update (in-game updater or a new APK) the stock 1.5.1 "what's new" box (astrodroid changelog:
# "Removing multi mode", "Removing ads") opened on the first start: stale notes for the mod (owner 2026-12-01).
# UserEngagement.proposeVersionUpdate: drop only the InGameDialog.show call; the version prefs it writes after it
# (show_version_update_<v>, previous_version, current_version) stay, so UpgradeManager keeps working.
# Run ONCE on work/smali: python3 src/patch/hooks61_noverbox.py work/smali
import sys
p = sys.argv[1] + '/fr/testudo/spacecorsair/utils/UserEngagement.smali'
s = open(p).read()
a = s.index('.method public static proposeVersionUpdate(Landroid/content/Context;)V')
b = s.index('.end method', a)
body = s[a:b]
call = '    invoke-static {p0, v1, v2, v3, v4}, Lfr/testudo/spacecorsair/utils/InGameDialog;->show(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Runnable;)Landroid/app/Dialog;\n'
assert body.count(call) == 1, 'hooks61_noverbox: already applied or changed'
nxt = body[body.index(call) + len(call):].lstrip()
assert not nxt.startswith('move-result'), 'result is used'
s = s[:a] + body.replace(call, '    # hooks61_noverbox: stock changelog box removed\n') + s[b:]
open(p, 'w').write(s)
print('hooks61_noverbox ok')
