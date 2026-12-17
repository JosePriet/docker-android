package fr.testudo.spacecorsair.mod;

import android.content.Context;
import java.util.Calendar;
import static fr.testudo.spacecorsair.mod.ModLaunchPanel.tr;

/** Single read-only sample at the held frame boundary. No game objects retained by the UI. */
final class ModNotice {
    private static volatile ModNotice wanted;
    volatile String text;

    static int day(Calendar c) { return 1000 * c.get(Calendar.YEAR) + c.get(Calendar.DAY_OF_YEAR); }
    private static String key() { return ModTestMode.on ? "muteTest" : "mutePilot"; }
    static boolean muted(Context c) {
        return ModEntry.prefs(c).getInt(key(), -1) == day(Calendar.getInstance());
    }
    static void mute(Context c) {
        ModEntry.prefs(c).edit().putInt(key(), day(Calendar.getInstance())).apply();
    }

    static ModNotice request() {
        ModNotice n = new ModNotice();
        wanted = n;
        return n;
    }
    static void capture() {
        ModNotice n = wanted;
        if (n == null || n.text != null) return;
        try {
            String sector = ModSector.noticeSector();
            int kind = ModEvents.kind;
            long left = kind == 0 ? 0 : ModEvents.noticeSeconds();
            String event = tr("No active sector alerts.","No hay alertas activas en el sector.");
            if (sector != null && left > 0 && !ModCcef.chase()) {
                String label = kind == ModEvents.BOUNTY ? tr("Bounty target","Objetivo con recompensa")
                    : kind == ModEvents.SALVAGE ? tr("Salvage race","Carrera de rescate")
                    : tr("Distress call","Señal de auxilio");
                event = sector + " · " + label + " · " + left + " s";
            }
            n.text = event + "\nCCEF · " + (ModCcef.chase() ? tr("Pursuit in progress","Persecución en curso")
                : tr("No pursuit reported","Sin persecuciones registradas"));
        } catch (RuntimeException unavailable) {
            n.text = tr("Local feed unavailable.","Boletín local no disponible.");
        }
    }
}
