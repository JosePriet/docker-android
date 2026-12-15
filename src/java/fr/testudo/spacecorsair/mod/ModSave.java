package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.SpaceObject;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.player.Inventory;
import fr.testudo.spacecorsair.business.player.PlayerGear;
import fr.testudo.spacecorsair.business.player.PlayerInfo;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.lang.reflect.Field;
import java.util.Iterator;
import java.util.Map;

/**
 * Save safety. Gson turns an item name that no longer exists into null; this removes or replaces those
 * nulls right after the save is loaded so a renamed/removed item can never crash the game.
 */
public class ModSave {
    /** Opt-in validation of stored preferences, profile markers and peer records. */
    static boolean strictInputs = false;

    public static void sanitize() {
        try {
            ModJournal j = ModJournal.current();
            ObjectRegistry.INSTANCE.game.playerCurrentShipInventory = j.recover();
        } catch (Exception error) {
            ModDev.ev("wallet", "restore pending: " + error);
        }
        ModV34.boot();
        try {
            Inventory inv = ObjectRegistry.INSTANCE.game.playerCurrentShipInventory;
            if (inv != null) {
                Field f = Inventory.class.getDeclaredField("content");
                f.setAccessible(true);
                Map<?, ?> content = (Map<?, ?>) f.get(inv);
                if (content != null) {
                    Iterator<? extends Map.Entry<?, ?>> it = content.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry<?, ?> e = it.next();
                        Object v = e.getValue();
                        if (e.getKey() == null || v == null || ((SpaceObject) v).getSpaceObjectType() == null) {
                            it.remove();
                        }
                    }
                }
            }
        } catch (Exception e) {
            ModFault.log("ModSave.sanitize", e);
            // keep going
        }
        try {
            PlayerInfo pi = ObjectRegistry.INSTANCE.game.playerInfo;
            if (pi == null) return;
            PlayerGear g = pi.playerGear;
            if (g != null) {
                if (g.shield == null) g.shield = SpaceObjectType.basicShieldLevel0;
                if (g.laser == null) g.laser = SpaceObjectType.standardLaserLevel0;
                if (g.missile == null) g.missile = SpaceObjectType.noMissileMod;
                if (g.booster == null) g.booster = SpaceObjectType.nopBooster;
                if (g.hyperdriveEngine == null) g.hyperdriveEngine = SpaceObjectType.nopHyperdriveEngine;
                if (g.playerShip == null) g.playerShip = SpaceObjectType.defaultPlayerShip;
            }
            if (pi.availShips != null) {
                while (pi.availShips.remove(null)) {
                    // drop unknown ships
                }
                if (!pi.availShips.contains(SpaceObjectType.defaultPlayerShip)) {
                    pi.availShips.add(SpaceObjectType.defaultPlayerShip);
                }
                ModV34.refundIndustrials(pi);
                ModV34.relevel(pi);   // v57 leveling P1: once per profile
                if (g != null && !pi.availShips.contains(g.playerShip)) {
                    g.playerShip = SpaceObjectType.defaultPlayerShip;
                }
            }
        } catch (Exception e) {
            ModFault.log("ModSave.sanitize.2", e);
            // keep going
        }
    }
}
