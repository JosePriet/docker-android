package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.ennemis.TaupeShip;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.business.world.civil.CivilState;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.business.world.station.DestroyablePirateStation;
import fr.testudo.spacecorsair.business.world.station.Station;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.game.levels.Level;
import fr.testudo.spacecorsair.game.levels.LevelId;

import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Who a doomsday hits and how hard (owner 2026-12-28): no ship is immune except allies (the co-op guest outside PvP, drones on
 * the player's side). Enemies, and ships fighting the player, take the full doomsday. Everything else that gets in the way takes
 * 85% less: 15% of its hull per full shot, or 15% of its cap for a flagship. Burrowed enemies and mission pirate stations are on
 * the reduced list too (owner's own words). Rocks, mines and wrecks still break; portals, loot and astronauts are left alone.
 *
 * A target's status is read when the shot starts and holds until it ends, so a civilian angered halfway through does not die
 * from the same shot. The first shot that clips a non-hostile ship has no consequences unless it destroys it.
 */
final class ModDoom {
    private ModDoom() {}

    static final int NONE = 0, FOE = 1, SPARED = 2, STATION = 3;
    /** 85% less damage. */
    static final float SPARED_SHARE = 0.15f;

    /** One shooter's current shot (the player, or the co-op guest on the host). */
    static final class Shot {
        final Map<Element, Integer> kinds = new WeakHashMap<Element, Integer>();
        /** Non-hostile ship -> the shot that hit it first. */
        final Map<Element, Integer> first = new WeakHashMap<Element, Integer>();
        int id;

        void start(int shotId) {
            id = shotId;
            kinds.clear();
        }

        /** Fills out with everything the shot may hit; statuses are fixed on the first call of a shot. */
        void targets(List<? extends Element> level, List<Element> out) {
            out.clear();
            forgetRemoved(kinds);
            for (int i = 0; i < level.size(); i++) {
                Element e = level.get(i);
                if (e == null || e.removed) continue;
                Integer k = kinds.get(e);
                if (k == null) {
                    k = kind(e);
                    kinds.put(e, k);   // ships that arrive mid-shot are read when they arrive
                }
                if (k == NONE || ModWarpOut.active(e)) continue;
                if (k == SPARED && e.life <= 0) continue;   // a pirate station burns for 6 s before it is removed
                out.add(e);
            }
        }

        int kindOf(Element e) {
            Integer k = kinds.get(e);
            return k == null ? NONE : k;
        }

        /** True while this is still the first shot to touch a non-hostile ship: no anger, wanted level or standing loss. */
        boolean accident(Element e) {
            Integer at = first.get(e);
            if (at == null) { first.put(e, id); return true; }
            return at == id;
        }
    }

    static final Shot mine = new Shot(), guest = new Shot();

    private static LevelId level;

    /** Pooled objects come back as other ships: per-ship notes go when the ship is removed or the sector changes. Per frame. */
    static void tick() {
        Level l = ObjectRegistry.INSTANCE.game.currentLevel;
        LevelId id = l == null ? null : l.id;
        if (id != level) {
            level = id;
            mine.first.clear();
            guest.first.clear();
        }
        forgetRemoved(mine.first);
        forgetRemoved(guest.first);
    }

    private static void forgetRemoved(Map<Element, Integer> m) {
        if (m.isEmpty()) return;
        for (Iterator<Element> it = m.keySet().iterator(); it.hasNext(); ) {
            Element e = it.next();
            if (e == null || e.removed) it.remove();
        }
    }

    static int kind(Element e) {
        if (e == null || e.removed || e.isPlayer || Mod.isDrone(e)) return NONE;   // isDrone: every ally, the co-op guest outside PvP too
        if (ModCcef.isSweeper(e)) return SPARED;   // a CCEF zone sweep hunts criminals, not the player, until provoked
        if (e instanceof Ennemis) return e instanceof TaupeShip && ((TaupeShip) e).isHiddenMode ? SPARED : FOE;
        if (e instanceof CivilShip) return hostile((CivilShip) e) ? FOE : SPARED;
        if (e instanceof DestroyablePirateStation) return e.invincible || e.life <= 0 ? NONE : SPARED;
        // owner 2026-12-29: immune until the player is wanted here, the same condition that makes its turrets fire at the player
        if (e instanceof Station) return ModStationGuns.playerWanted() ? STATION : NONE;
        return NONE;
    }

    /** Fighting the player (or the co-op guest) right now. A flagship also counts while its faction attacks on sight, unless it is
     *  busy with somebody else; police titans always do. */
    static boolean hostile(CivilShip c) {
        Element prey = c.chasseTarget;
        boolean onUs = prey != null && (prey.isPlayer || ModLan.isProxy(prey));
        ModCapitals.Cap cap = ModCapitals.cap(c);
        if (cap != null) return cap.police || onUs || prey == null && ModLive.titanHostile((GuardianCivilShip) c, cap);
        return onUs && c.curState != CivilState.ESCAPE;
    }
}
