package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.game.levels.Level;
import fr.testudo.spacecorsair.game.levels.LevelId;
import java.util.List;

/**
 * Dev test kit: battle-test and range targets by hull class. Test profile only ({@link ModTestMode#on}), never in co-op.
 *
 * Every target comes from a builder the game itself uses, so level curve, class hull, shield, guns and art are the real ones:
 * <ul>
 * <li>Reaver / Kre'tari: the sector traffic ({@link ModFleet#build}), for the classes that traffic has.</li>
 * <li>Everyone else, and the classes missing from Reaver traffic: {@link ModPolice#build}. No other faction warships of a
 *     given class exist as NPCs. These ARE police: always elite, 25% armour, no faction counters, random hull of the class.
 *     Their shown name says so.</li>
 * <li>Titan: the faction flagship ({@link ModCapitals#spawnBoss}).</li>
 * </ul>
 * While a police target is up, the sector's police response is held off (hits and the kill raise no heat, no waves arrive).
 */
final class ModTestRange {
    private ModTestRange() {}

    static final String[] CLASSES = {"frigate", "destroyer", "cruiser", "battlecruiser", "battleship", "capital", "titan"};   // ModShips order

    private static Element current;
    private static boolean passiveOn, policeOn;
    private static final Vector2 anchor = new Vector2();
    private static float spin;

    /** ModShips class of a class name, -1 if it is not one. */
    static int cls(String s) {
        for (int i = 0; i < CLASSES.length; i++) if (CLASSES[i].equalsIgnoreCase(s)) return i;
        return -1;
    }

    /**
     * One hostile hull of class cls for ModCapitals.FACTIONS[fi]. passive: no AI, no damage dealt, held at {@code at}
     * ({@link #tick} enforces it every frame). Throws with the reason when the target cannot be the one asked for.
     */
    static Element spawn(int cls, int fi, int lvl, Vector2 at, boolean passive) {
        if (!ModTestMode.on) throw new IllegalStateException("test profile only");
        if (ModLan.role != ModLan.NONE || ModLan.connected) throw new IllegalStateException("not in co-op");
        if (cls < 0 || cls >= CLASSES.length) throw new IllegalArgumentException("class " + cls);
        if (fi < 0 || fi >= ModCapitals.FACTIONS.length) throw new IllegalArgumentException("faction " + fi);
        if (at == null) throw new IllegalArgumentException("no position");
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (ps == null || ps.removed || ps.isDocked || ObjectRegistry.INSTANCE.game.mapMode) throw new IllegalStateException("not in space");
        int lv = Math.max(1, Math.min(ModV34.CAP, lvl));
        release();
        Element e = cls == ModShips.TITAN ? titan(fi, lv, at, passive) : ship(cls, fi, lv, at, passive, ps);
        current = e;
        passiveOn = passive;
        anchor.setSameAs(at);
        spin = e.spin;
        policeOn = ModPolice.isPolice(e);
        if (policeOn) holdPolice();
        float[] sh = shield(e);
        android.util.Log.i(ModTestKit.TAG, "target " + ModCapitals.FACTIONS[fi].key + " " + CLASSES[cls] + " \"" + e.specificName + "\" L" + lv
            + " hull=" + Math.round(e.maxLife) + " shield=" + Math.round(sh[0]) + " police=" + policeOn + " passive=" + passive);
        return e;
    }

    private static float[] shield(Element e) {
        ModV34.Sh s = ModV34.bigShield.get(e);
        if (s != null) return new float[] {s.cap};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) {
            fr.testudo.spacecorsair.business.player.Shield f = ((fr.testudo.spacecorsair.business.ennemis.FrelonShip) e).shield;
            if (f != null) return new float[] {f.capacity};
        }
        return new float[] {0};
    }

    // ------------------------------------------------------------------ builders

    private static Element ship(int cls, int fi, int lv, Vector2 at, boolean passive, PlayerShip ps) {
        String key = ModCapitals.FACTIONS[fi].key;
        Ennemis e;
        ModFleet.Type t = "reaver".equals(key) || "kretari".equals(key) ? traffic("kretari".equals(key), cls, lv) : null;
        if (t != null) e = ModFleet.build(t, lv);
        else {
            // ModPolice.build would fly another class's hull resized when the roster row is empty: refuse instead
            if (ModPoliceData.sourceClass(fi, cls) != cls) throw new IllegalArgumentException(key + " has no " + CLASSES[cls]);
            e = ModPolice.build(fi, cls, lv);
        }
        if (e == null) throw new IllegalStateException("art not loaded for " + key + " " + CLASSES[cls]);
        int real = ModV35.enemyClass(e);   // the class every damage rule will read
        if (real != cls) throw new IllegalStateException(key + " " + CLASSES[cls] + " built as class " + real);
        e.position.setSameAs(at);
        e.updateSapCoords();
        if (passive) e.setIaDisabled();
        else {
            e.desengagementDistance = 9000.0f;   // ModFaction.place: does not drop the fight
            e.initAttackTarget(ps);
        }
        e.addToCurrentLevel();
        return e;
    }

    /** The traffic hull of this class: the best one the level allows, else the class's first one; null if traffic has none. */
    private static ModFleet.Type traffic(boolean kretari, int cls, int lv) {
        ModFleet.Type first = null, best = null;
        for (ModFleet.Type t : ModFleet.TYPES) {
            if (t.kretari != kretari || classOf(t) != cls) continue;
            if (first == null) first = t;
            if (ModV34.lvl(t.minLevel) <= lv) best = t;
        }
        return best != null ? best : first;
    }

    /** ModV35.enemyClass for a traffic hull before it is built (explicit class, else the drawn-size band). */
    private static int classOf(ModFleet.Type t) {
        int c = ModFleet.classOf(t.art);
        if (c >= 0) return c;
        float sz = t.size;
        return sz <= 100 ? ModShips.FRIGATE : sz <= 200 ? ModShips.DESTROYER : sz <= 320 ? ModShips.CRUISER
            : sz <= 420 ? ModShips.BATTLECRUISER : sz <= 600 ? ModShips.BATTLESHIP : ModShips.CAPITAL;
    }

    private static Element titan(int fi, int lv, Vector2 at, boolean passive) {
        String key = ModCapitals.FACTIONS[fi].key;
        // guns and skills run off ModLive.titanHostile, which bad standing alone turns on
        if (passive && ModRep.rank(key) <= ModRep.UNFRIENDLY) throw new IllegalStateException("passive titan needs neutral standing with " + key);
        GuardianCivilShip g = ModCapitals.spawnBoss(fi, lv, at);
        if (g == null) throw new IllegalStateException("titan spawn failed");
        if (passive) {
            g.setIaDisabled();        // also: hits no longer make it rebel
            g.chasseTarget = null;    // spawnBoss set it on the player
            ModCapitals.Cap c = ModCapitals.cap(g);
            if (c != null) c.boss = false;   // the scripted approach moves it even when calm
        }
        return g;
    }

    // ------------------------------------------------------------------ per frame

    /** From ModTestKit.tick, every frame, also with a null target (that is what gives the sector its police back). */
    static void tick(Element target, long j) {
        if (current == null) return;
        if (target != current || !ModTestMode.on || current.removed || current.life <= 0) { release(); return; }
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (policeOn) {
            holdPolice();
            long[] st = ModPolice.policeState(current);   // the held-off ModPolice.tick would have fired these
            if (!passiveOn && st != null && ps != null && !ps.removed) ModPolice.missiles(ps, (Ennemis) current, st, j);
        }
        if (!passiveOn) return;
        current.position.setSameAs(anchor);
        current.speed.set(0, 0);
        current.spin = spin;
        current.spinSpeed = 0;
        current.updateSapCoords();
        if (current instanceof Ennemis) ((Ennemis) current).attackTarget = null;
        else if (current instanceof GuardianCivilShip) ((GuardianCivilShip) current).chasseTarget = null;
        // hull systems that answer a hit without the AI (Ironclad sub-turrets, Resolute emitters): their shots are blanks
        Level l = ObjectRegistry.INSTANCE.game.currentLevel;
        if (l == null) return;
        blank(l.toAdd);
        blank(l.elements);
    }

    private static void blank(List<?> els) {
        for (int i = 0; i < els.size(); i++) {
            Object o = els.get(i);
            if (!(o instanceof Projectile) || ((Projectile) o).sender != current) continue;
            ((Projectile) o).damage = 0;
            ((Projectile) o).lifeTimeInMilli = 0;
        }
    }

    /** Forgets the target and gives the sector its police response back. */
    static void release() {
        current = null;
        passiveOn = policeOn = false;
        if (held == null) return;
        Level l = ObjectRegistry.INSTANCE.game.currentLevel;
        if (ModPolice.here == null && l != null && l.id == held) ModPolice.here = held;   // another sector: ModPolice.enter set its own
        held = null;
    }

    // ------------------------------------------------------------------ police response

    private static LevelId held;     // ModPolice.here while it is switched off

    /** ModPolice.here null = "a sector without police": no offences, no kill heat, no waves (as in the pirate havens). */
    private static void holdPolice() {
        if (ModPolice.here == null) return;
        held = ModPolice.here;
        ModPolice.here = null;
    }
}
