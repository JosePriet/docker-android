package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.ennemis.EnnemisFactory;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.HashMap;
import java.util.WeakHashMap;

/** Game-thread drop rules. ModLan owns the session, wire queue and counters. */
final class ModLanLoot {
    private ModLanLoot() {}

    private static final java.util.Map<Element, Boolean> myLoot = new WeakHashMap<Element, Boolean>();
    private static final HashMap<String, Method> enemyMakers = new HashMap<String, Method>();

    static boolean owns(Element e) { return myLoot.containsKey(e); }

    static void remember(Element e) { myLoot.put(e, Boolean.TRUE); }

    static ByteArrayOutputStream encode(Ennemis e) throws IOException {
        if (ModBoss.isBoss(e) || ModPolice.isPolice(e)) return null;   // same exclusions as the host's own mod roll
        ByteArrayOutputStream bo = new ByteArrayOutputStream();
        DataOutputStream o = new DataOutputStream(bo);
        o.writeUTF(e.getClass().getName()); o.writeInt(e.getLevel()); o.writeBoolean(e.elite);
        o.writeFloat(e.position.x); o.writeFloat(e.position.y);
        return bo;
    }

    /** The EnnemisFactory method that builds the named stock enemy class; null = not one (no roll). Loaded without running it. */
    private static Method enemyMaker(String cn) {
        if (cn == null || cn.length() > 120 || !cn.startsWith("fr.testudo.spacecorsair.business.ennemis.")) return null;
        if (enemyMakers.containsKey(cn)) return enemyMakers.get(cn);
        Method found = null;
        try {
            Class<?> c = Class.forName(cn, false, ModLan.class.getClassLoader());
            if (Ennemis.class.isAssignableFrom(c)) {
                for (Method m : EnnemisFactory.class.getMethods()) {
                    Class<?>[] ps = m.getParameterTypes();
                    if (Modifier.isStatic(m.getModifiers()) && m.getReturnType() == c && ps.length == 2 && ps[0] == int.class && ps[1] == int.class) { found = m; break; }
                }
            }
        } catch (Throwable t) {
            ModFault.log("ModLan.enemyMaker", t);
            found = null;
        }
        if (enemyMakers.size() < 256) enemyMakers.put(cn, found);
        return found;
    }

    /** Guest, game thread: the stock loot roll and the mod's roll for one of the pair's kills, at the kill's position. */
    static boolean rollLoot(ModLan.Kill k) {
        try {
            Method m = enemyMaker(k.cls);
            if (m == null) return false;
            int lvl = Math.max(1, Math.min(fr.testudo.spacecorsair.business.player.XpBuilder.LEVEL_MAX, k.level));
            Ennemis ph = (Ennemis) m.invoke(null, lvl, lvl);
            if (ph == null) return false;
            if (k.elite) ph.setElite(true);
            ph.position.set(k.x, k.y);
            if (fr.testudo.spacecorsair.business.player.XpBuilder.canLootFromEnnemisWithLevel(ph.getLevel()))
                fr.testudo.spacecorsair.business.loot.LootFactory.GenerateLoots(ph.getLootConfig(), ph);
            ModLoot.drops(ph);
            return true;
        } catch (Throwable t) {
            ModFault.log("ModLanLoot.rollLoot", t);
            return false;
        }
    }
}
