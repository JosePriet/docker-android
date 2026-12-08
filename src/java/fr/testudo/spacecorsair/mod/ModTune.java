package fr.testudo.spacecorsair.mod;

import java.io.InputStream;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Content updates phase 2: balance numbers a content pack can change without a game update. A pack carries
 * data/tune.txt ("key=value" lines, '#' comments); later packs in the chain win. Code reads a number through
 * f(key, default, min, max): no pack (or no such key) = the built-in default, out-of-range values are clamped,
 * anything unparsable is ignored. Values are read once per process, after the pack chain is loaded, so they never
 * change during a run. MP is safe: the join hash already covers the active pack chain. Keys in use: KEYS below.
 */
public final class ModTune {
    private ModTune() {}

    /** Every key the code reads (documentation for pack authors; tools/updates/README.md lists the ranges). */
    static final String[] KEYS = {
        "capital.dmg_mult", "police.dmg_bonus", "police.hull_bonus", "police_titan.stat_mult", "police_titan.over_pass",
        "aegis.drones_min", "aegis.drones_max", "aegis.respawn_s",
        "hold.police_lo", "hold.police_hi", "hold.flag_lo", "hold.flag_hi",
        "events.first_s", "events.gap_min_s", "events.gap_max_s", "events.distress_pay", "events.bounty_pay",
        "chain.window_s", "chain.step", "chain.cap",
        "ccef.speed", "ccef.dmg_taken", "ccef.player_dmg", "ccef.warp_in_s", "ccef.survive_s", "ccef.warp_mult", "ccef.reward_credits",
        "kretari.regen_pct", "kretari.max_stacks", "kretari.stack_s", "kretari.stack_cut",
        "police.size_frigate", "police.size_destroyer", "ccef.size_small", "police.tether_slow", "police.tether_s", "police.tether_cd_s",
        "ccef.dash_mult", "ccef.dash_s", "ccef.dash_cd_s",
        "resolute.dr", "resolute.trig_hull", "resolute.trig_shield", "resolute.window_s", "resolute.soak_s", "resolute.fire_s",
        "resolute.cd_s", "resolute.police_cd_s", "resolute.big_cut", "resolute.police_dr", "resolute.police_cap",
        "dimension.fill_s", "dimension.hit_add", "dimension.dur_s", "dimension.cut_pct", "dimension.cut_s", "dimension.combat_s",
        "dimension.speed", "dimension.shield_regen", "dimension.dmg", "dimension.taken", "dimension.brood_at", "dimension.brood_regen",
        "reaver.combat_s", "reaver.ramp_s", "reaver.drain_lo", "reaver.drain_hi", "reaver.bonus_lo", "reaver.bonus_hi", "reaver.floor",
        "reaver.heal_cap", "reaver.enemy_mult", "reaver.steal_s1", "reaver.steal_s2", "reaver.steal_s3", "reaver.steal_s4", "reaver.steal_s5",
        "drones.mantis_s3", "drones.mantis_s4", "drones.mantis_s5", "drones.mantis_hull", "drones.mantis_repair_s",
        "drones.verdant_range", "drones.verdant_radius", "drones.verdant_push", "drones.verdant_dps_s", "drones.verdant_big_pct",
        "drones.verdant_hull", "drones.verdant_regrow_s", "drones.verdant_down_s", "drones.verdant_s1", "drones.verdant_s2",
        "drones.verdant_s3", "drones.verdant_s4", "drones.verdant_s5", "drones.refit_hull", "drones.refit_time", "drones.memory_s",
        "drones.sub_hit",
        "ironclad.armour", "ironclad.enemy_armour", "ironclad.split", "ironclad.speed", "ironclad.gun_share", "ironclad.drone_hit",
        "ironclad.brood_cut", "ironclad.range", "ironclad.missile_s", "ironclad.gun_s", "ironclad.repair_s", "ironclad.repair_m",
        "ironclad.repair_l", "ironclad.repair_cap",
        "helion.arm_s", "helion.search_s", "helion.refill_s", "helion.cloak_s", "helion.visible_s", "helion.spot", "helion.big_dr",
        "helion.own_alpha", "helion.partner_alpha", "helion.speed_s1", "helion.speed_s2", "helion.speed_s3", "helion.speed_s4", "helion.speed_s5",
        "helion.flight_s1", "helion.flight_s2", "helion.flight_s3", "helion.flight_s4", "helion.flight_s5",
        "helion.dmg_s1", "helion.dmg_s2", "helion.dmg_s3", "helion.dmg_s4", "helion.dmg_s5",
    };

    private static volatile Map<String, Float> vals;
    private static final Map<String, Float> NONE = java.util.Collections.<String, Float>emptyMap();
    private static final Set<String> warned = new HashSet<String>();

    public static float f(String key, float def, float min, float max) {
        Map<String, Float> m = vals;
        if (m == null) m = load();
        Float v = m.get(key);
        if (v == null) return def;
        float x = v.floatValue();
        if (x < min || x > max) {
            warn(key, x);
            return x < min ? min : max;
        }
        return x;
    }

    public static int i(String key, int def, int min, int max) {
        return Math.round(f(key, def, min, max));
    }

    private static void warn(String key, float x) {
        synchronized (warned) { if (!warned.add(key)) return; }
        ModDev.ev("content", "tune " + key + "=" + x + " out of range, clamped");
    }

    /** Reads the pack layers once the chain is known; before that, defaults (not cached, so a later call reads the packs). */
    private static synchronized Map<String, Float> load() {
        if (vals != null) return vals;
        if (!ModContent.isReady()) {   // read the chain now if the game has a context, so values never switch mid-run
            try { ModContent.ensure(fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE.game.context); } catch (Throwable t) { /* JVM tests, early start */ }
            if (!ModContent.isReady()) return NONE;
        }
        Map<String, Float> m = new HashMap<String, Float>();
        for (InputStream in : ModContent.layers(null, "data/tune.txt")) {
            try { parse(ModContent.readLines(in), m); } catch (Throwable t) { ModDev.ev("content", "tune.txt: " + t); }
            finally { try { in.close(); } catch (Throwable t) { /* closed */ } }
        }
        if (!m.isEmpty()) ModDev.ev("content", "tune: " + m.size() + " values from packs");
        vals = m;
        return m;
    }

    /** "key=value" lines into out (later lines win). Pure Java (V60U). */
    static void parse(String[] lines, Map<String, Float> out) {
        for (String l : lines) {
            if (l.startsWith("#")) continue;
            int e = l.indexOf('=');
            if (e <= 0) continue;
            String k = l.substring(0, e).trim();
            try {
                float x = Float.parseFloat(l.substring(e + 1).trim());
                if (!Float.isNaN(x) && !Float.isInfinite(x) && k.length() > 0 && k.length() <= 64) out.put(k, x);
            } catch (NumberFormatException n) { /* ignored */ }
        }
    }

    /** Test hook (V60U). */
    static synchronized void testSet(Map<String, Float> m) { vals = m; synchronized (warned) { warned.clear(); } }
}
