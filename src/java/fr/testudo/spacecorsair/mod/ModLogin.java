package fr.testudo.spacecorsair.mod;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import fr.testudo.spacecorsair.activity.Main;
import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObject;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.GearSpec;
import fr.testudo.spacecorsair.business.player.PlayerInfo;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.ArrayList;
import java.util.Calendar;
import static fr.testudo.spacecorsair.mod.ModLaunchPanel.tr;

/**
 * Beginner login event (owner 2026-12-31): 7 rewards, one per calendar day the game is opened, for new and existing saves.
 * A missed day loses nothing. A claim needs a new phone date and 12 hours since the last claim; a clock set back blocks
 * claims until it passes the last claim again. Kept per save in "modqol" (the test profile has its own). In co-op the
 * popup waits until 45 s of solo flight (past the reconnect window), so a shared session is never paused.
 */
final class ModLogin {
    private ModLogin() {}

    static final int DAYS = 7;
    static final long GAP_MS = 12L * 3600 * 1000;
    static final int C_DAY1 = 10000, C_DAY3 = 25000, C_DAY5 = 50000, C_DAY7 = 100000, REPAIR_KITS = 3;
    static final String SHIP = "hullHornet";
    static final String K_N = "login_n", K_DAY = "login_day", K_MS = "login_ms";

    private static volatile boolean open, claimNow;
    private static volatile AlertDialog dlg;
    private static long flightMs, openMs, coopSeenMs;
    static final long COOP_QUIET_MS = 45000;   // longer than the 30 s co-op reconnect window

    // ------------------------------------------------------------------ rules (pure, JVM-tested by VLogin)

    /** Monotonic calendar-day key from the phone's local date (year * 1000 + day of year). */
    static int dayKey(Calendar c) { return ModNotice.day(c); }

    /** Is the next reward claimable now? claimed = rewards already taken (0-7). */
    static boolean due(int claimed, int lastDay, long lastMs, int today, long now) {
        if (claimed < 0 || claimed >= DAYS) return false;
        if (claimed == 0) return true;
        return today > lastDay && now - lastMs >= GAP_MS;
    }

    /**
     * Credit days scale with the pilot's level (owner 2026-12-31): the level 1 amount x bounty per kill at the level /
     * bounty at level 1 x (1 - cut), rounded to 1,000. The cut grows evenly from none at level 1 to 20% at level 20, then
     * to 50% at level 40. Totals: 185,000 at level 1, 2,486,000 at 20, 3,470,000 at 40.
     */
    static float cut(int level) {
        if (level <= 1) return 0f;
        if (level <= 20) return 0.2f * (level - 1) / 19f;
        return Math.min(0.5f, 0.2f + 0.3f * (level - 20) / 20f);
    }

    static int scaled(int base, int level) {
        int l = Math.max(1, Math.min(ModV34.CAP, level));
        double v = base * (double) ModV34.bounty(l) / ModV34.bounty(1) * (1 - cut(l));
        return (int) (Math.round(v / 1000.0) * 1000);
    }

    /** One line per day for the popup, with the credit amounts for this level. */
    static String rewardText(int day, int level) {
        switch (day) {
            case 1: return credits(scaled(C_DAY1, level));
            case 2: return REPAIR_KITS + " " + tr("instant repair kits", "kits de reparación instantánea");
            case 3: return credits(scaled(C_DAY3, level));
            case 4: return tr("A random rare item for your level", "Un objeto raro al azar para tu nivel");
            case 5: return credits(scaled(C_DAY5, level));
            case 6: return tr("Free ship: Hornet (flyable from level ", "Nave gratis: Hornet (pilotable desde el nivel ") + shipLevel() + ")";
            case 7: return tr("A random legendary item you can equip, plus ", "Un objeto legendario al azar que puedas equipar, más ") + credits(scaled(C_DAY7, level));
            default: return "";
        }
    }

    static String credits(int n) { return String.format(java.util.Locale.US, "%,d", n) + tr(" credits", " créditos"); }

    /**
     * Gear pool for days 4 and 7: equippable gear of one rarity, not a ship, not consumable, fits any hull (no alien,
     * Megatron, Phoenix Lance or DEV kit), at or below the pilot's level. Legendary also leaves out faction weapons
     * (owner 2026-12-30), faction secrets and the stock debug shield. Rare prefers items within 6 levels of the pilot.
     */
    static ArrayList<SpaceObjectType> pool(LootRarety r, int level) {
        ArrayList<SpaceObjectType> all = new ArrayList<SpaceObjectType>(), near = new ArrayList<SpaceObjectType>();
        for (SpaceObjectType t : SpaceObjectType.values()) {
            try {
                if (t.getRarety() != r || !t.isEquipable() || t.isConsommable() || t.isMap()) continue;
                // ALL_INAPP is not skipped: the stock legendary gear (Bad Ass Laser, Diamond Shield...) was a paid item in the
                // original game and sits in that list, so skipping it would leave no legendary at all.
                if (SpaceObjectType.ALL_SHIPS.contains(t)) continue;
                GearSpec g = t.getGearSpec();
                if (g == null || g.level > level) continue;
                String n = t.name();
                if (ModLock.requiredShip(t) != null || ModDev.isDev(t) || n.startsWith("dev") || n.startsWith("debug")) continue;
                if (r == LootRarety.LEGENDARY && (n.startsWith("mod") || n.startsWith("rep") || ModRep.secretIndex(t) >= 0)) continue;
                all.add(t);
                if (g.level >= level - 6) near.add(t);
            } catch (Throwable e) {
                // odd entry: skip
            }
        }
        return r == LootRarety.LEGENDARY || near.isEmpty() ? all : near;
    }

    static int shipLevel() {
        try { return SpaceObjectType.valueOf(SHIP).getGearSpec().level; } catch (Throwable t) { return 10; }
    }

    // ------------------------------------------------------------------ game thread

    /** Mod.tick, every frame in flight. */
    static void tick(PlayerShip ps, long j) {
        try {
            if (claimNow) { claimNow = false; open = false; claim(); return; }
            if (open) {
                // The popup pauses the game. Frames running means the game resumed behind it (returning from another
                // app resumes the game) or the popup was lost with a rebuilt screen.
                openMs += j;
                if (openMs > 1000) {
                    final AlertDialog d = dlg;
                    if (d != null && d.isShowing()) { openMs = 0; repause(); }   // still up: pause again, never stack a second one
                    else if (openMs > 3000) { open = false; dlg = null; flightMs = 0; }   // lost: offer it again later
                }
                return;
            }
            long now = System.currentTimeMillis();
            if (ModLan.connected || ModLan.role != ModLan.NONE) coopSeenMs = now;
            if (ps == null || ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            if (ModIntro.isActive() || ModPrologue.ownsScreen() || now - coopSeenMs < COOP_QUIET_MS) { flightMs = 0; return; }
            flightMs += j;
            if (flightMs < 4000) return;   // let the sector settle first
            flightMs = -56000;             // then check about once a minute of flight (the game can stay open past midnight)
            SharedPreferences p = ModQol.prefs();
            if (p == null) return;
            int n = p.getInt(K_N, 0);
            if (!due(n, p.getInt(K_DAY, 0), p.getLong(K_MS, 0), dayKey(Calendar.getInstance()), System.currentTimeMillis())) return;
            open = true;
            openMs = 0;
            offer(n + 1);
        } catch (Throwable t) {
            ModFault.log("ModLogin.tick", t);
            open = false;
        }
    }

    /** Game thread, after Claim: grant, save the game, then record the claim. */
    private static void claim() {
        SharedPreferences p = ModQol.prefs();
        if (p == null) return;
        int n = p.getInt(K_N, 0);
        if (!due(n, p.getInt(K_DAY, 0), p.getLong(K_MS, 0), dayKey(Calendar.getInstance()), System.currentTimeMillis())) return;
        int day = n + 1;
        String got = grant(day);
        try { ObjectRegistry.INSTANCE.storageManager.save(); } catch (Throwable t) { ModFault.log("ModLogin.save", t); }
        p.edit().putInt(K_N, day).putInt(K_DAY, dayKey(Calendar.getInstance())).putLong(K_MS, System.currentTimeMillis()).commit();
        ModDev.ev("login", "day " + day + ": " + got);
        dialog(tr("Reward received", "Recompensa recibida"), got
            + (day < DAYS ? "\n\n" + tr("Come back tomorrow for day ", "Vuelve mañana para el día ") + (day + 1) + "."
                          : "\n\n" + tr("Beginner event complete.", "Evento de bienvenida completado.")), null);
    }

    /** Pays one day's reward; returns what was given, one item per line. */
    static String grant(int day) {
        PlayerInfo pi = ObjectRegistry.INSTANCE.game.playerInfo;
        StringBuilder s = new StringBuilder();
        switch (day) {
            case 1: pay(scaled(C_DAY1, pi.level), s); break;
            case 2:
                for (int i = 0; i < REPAIR_KITS; i++) item(SpaceObjectType.instaRepair, s, false);
                s.append(REPAIR_KITS).append(" x ").append(Mod.label(SpaceObjectType.instaRepair));
                break;
            case 3: pay(scaled(C_DAY3, pi.level), s); break;
            case 4: item(pick(LootRarety.RARE, pi.level), s, true); break;
            case 5: pay(scaled(C_DAY5, pi.level), s); break;
            case 6: {
                SpaceObjectType hull = SpaceObjectType.valueOf(SHIP);
                if (!pi.availShips.contains(hull)) {
                    pi.availShips.add(hull);
                    s.append(tr("New ship: ", "Nave nueva: ")).append(Mod.label(hull))
                        .append(pi.level < shipLevel() ? tr(" (flyable from level ", " (pilotable desde el nivel ") + shipLevel() + ")" : "");
                } else {
                    ModShips.Hull h = ModShips.hull(hull);
                    s.append(tr("You already own the Hornet: ", "Ya tienes la Hornet: "));
                    pay(h != null ? h.price : 80000, s);
                }
                break;
            }
            case 7:
                item(pick(LootRarety.LEGENDARY, pi.level), s, true);
                s.append('\n');
                pay(scaled(C_DAY7, pi.level), s);
                break;
            default: break;
        }
        return s.toString();
    }

    /** From the pool, keeping only gear that fits the current hull's weapon slot when any does. */
    static SpaceObjectType pick(LootRarety r, int level) {
        ArrayList<SpaceObjectType> l = pool(r, level), fit = new ArrayList<SpaceObjectType>();
        for (SpaceObjectType t : l) if (ModV34.fits(t)) fit.add(t);
        if (!fit.isEmpty()) l = fit;
        return l.isEmpty() ? null : l.get((int) (Math.random() * l.size()));
    }

    private static void pay(int c, StringBuilder s) {
        ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.addCredit(c);
        s.append(credits(c));
    }

    private static void item(SpaceObjectType t, StringBuilder s, boolean say) {
        if (t == null) { if (say) s.append('-'); return; }
        ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.forceAddObject(SpaceObject.of(t));
        if (say) s.append(Mod.label(t)).append(tr(" (in your hold)", " (en tu bodega)"));
    }

    // ------------------------------------------------------------------ UI thread

    private static void offer(int day) {
        int level = 1;
        try { level = ObjectRegistry.INSTANCE.game.playerInfo.level; } catch (Throwable t) { /* level 1 amounts */ }
        StringBuilder b = new StringBuilder();
        for (int d = 1; d <= DAYS; d++) {
            b.append(d < day ? "\u2713 " : d == day ? "\u25B6 " : "\u2022 ")
                .append(tr("Day ", "Día ")).append(d).append(": ").append(rewardText(d, level)).append('\n');
        }
        b.append('\n').append(tr("One reward per day you play. Missed days are kept.",
            "Una recompensa por cada día que juegues. Los días perdidos se guardan."));
        dialog(tr("Beginner login rewards", "Recompensas de bienvenida") + " \u00B7 " + tr("Day ", "Día ") + day + "/" + DAYS,
            b.toString(), tr("Claim", "Reclamar"));
    }

    private static void repause() {
        try {
            ObjectRegistry.INSTANCE.mainActivity.runOnUiThread(new Runnable() {
                public void run() {
                    try { if (dlg != null && dlg.isShowing()) ObjectRegistry.INSTANCE.game.pause(); } catch (Throwable t) { /* ignore */ }
                }
            });
        } catch (Throwable t) {
            ModFault.log("ModLogin.repause", t);
        }
    }

    /** claim != null: the button sets claimNow (paid on the game thread after resume). */
    private static void dialog(final String title, final String text, final String claim) {
        try {
            final Main a = ObjectRegistry.INSTANCE.mainActivity;
            a.runOnUiThread(new Runnable() {
                public void run() {
                    try {
                        ObjectRegistry.INSTANCE.game.pause();
                        AlertDialog shown = new AlertDialog.Builder(a).setTitle(title).setMessage(text).setCancelable(false)
                            .setPositiveButton(claim != null ? claim : ModLang.tr("OK"), new DialogInterface.OnClickListener() {
                                public void onClick(DialogInterface d, int w) {
                                    if (claim != null) { dlg = null; claimNow = true; }
                                    ObjectRegistry.resume();
                                }
                            }).show();
                        if (claim != null) dlg = shown;
                    } catch (Throwable t) {
                        try { ObjectRegistry.resume(); } catch (Throwable t2) { /* ignore */ }
                    }
                }
            });
        } catch (Throwable t) {
            ModFault.log("ModLogin.dialog", t);
        }
    }
}
