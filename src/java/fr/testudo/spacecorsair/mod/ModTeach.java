package fr.testudo.spacecorsair.mod;

import android.content.SharedPreferences;
import java.util.ArrayList;
import java.util.List;

/**
 * Review p2-teach (Astra game review 2026-12-15, owner triage "start"): late hulls stack automatic abilities (Reaver
 * blood drain, drones, Helion veil, Kre'tari shift, Ironclad armour) that the game never names in flight. The first
 * time a set of them is flown, the ship's AI posts one line naming them (in-flight pop-up + Inbox, so it can be read
 * again). Each distinct set is said once per save profile; the full rules stay in the hull info.
 */
final class ModTeach {
    private ModTeach() {}

    static final int SETTLE_MS = 4000;   // after a sector or hull change, so the line does not race the jump-in banners
    static final String PREF = "teach_auto_";

    private static ModShips.Hull last;
    private static Object lastSector;
    private static int settle;

    static boolean unlocked(String art, int stage) {
        int kind = ModDrones.kindOf(art);
        return kind == ModDrones.NONE || ModDrones.count(kind, stage) > 0;
    }

    static boolean due(ModShips.Hull h, Object sector, long elapsed) {
        if (h != last || sector != lastSector) {
            last = h;
            lastSector = sector;
            settle = SETTLE_MS;
            return false;
        }
        if (settle <= 0) return false;
        settle -= (int) elapsed;
        return settle <= 0;
    }

    /** ModShips.tick, game thread, in flight. */
    static void tick(ModShips.Hull h, long j) {
        if (h == null || ModPrologue.active) return;
        try {
            Object sector = fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE.game.currentLevel.id;
            if (!due(h, sector, j)) return;
            // Hull info describes future drone stages as well. Keep the one-shot tip for first use.
            if (!unlocked(h.art, ModV35.stage(ModV35.level(ModV35.currentShip())))) {
                settle = SETTLE_MS;
                return;
            }
            String names = names(h.passiveText());
            if (names.length() == 0) return;
            SharedPreferences p = ModQol.prefs();
            String key = PREF + Integer.toHexString(names.hashCode());
            if (p == null || p.getBoolean(key, false)) return;
            p.edit().putBoolean(key, true).apply();
            ModQol.post(line(names));
            ModDev.ev("teach", "auto abilities named: " + names);
        } catch (Throwable t) {
            ModDev.ev("teach", "skipped " + t);
        }
    }

    static String line(String names) {
        return ModLang.trf("Automatic on this hull: %s. They work on their own in combat; the full rules are in the hull info.", names);
    }

    /** The bold ability names in hull-info html ("<b>Blood drain</b> (Reaver passive): ..."), joined with ", ". */
    static String names(String html) {
        if (html == null) return "";
        List<String> out = new ArrayList<String>();
        int i = 0;
        while (true) {
            int a = html.indexOf("<b>", i);
            if (a < 0) break;
            int b = html.indexOf("</b>", a + 3);
            if (b < 0) break;
            String n = html.substring(a + 3, b).replaceAll("<[^>]*>", "").trim();
            if (n.length() > 0 && n.length() <= 40 && !out.contains(n)) out.add(n);
            i = b + 4;
        }
        StringBuilder sb = new StringBuilder();
        for (String n : out) { if (sb.length() > 0) sb.append(", "); sb.append(n); }
        return sb.toString();
    }
}
