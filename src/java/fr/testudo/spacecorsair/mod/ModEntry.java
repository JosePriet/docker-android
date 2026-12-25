package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import fr.testudo.spacecorsair.engine.GameThread;
import fr.testudo.spacecorsair.engine.ObjectRegistry;

/** The handoff lives outside the three preferences swapped by the test profile and prologue. */
final class ModEntry {
    static volatile boolean hold;
    private static int recovery;
    private static boolean test;
    private static Runnable welcome;
    private static int generation;
    private static boolean completed;

    static SharedPreferences prefs(Context c) { return c.getSharedPreferences("corsair_launch", 0); }

    static void markRecovery(Context c, int cause) {
        prefs(c).edit().putInt("recovery", cause).putBoolean("test", ModTestMode.on).commit();
    }

    /** The manifest gives Main a black, title-less theme (src/set_theme.py), so the start window is dark. The menus and
     *  dialogs opened from Main keep the system default theme they always had, now over a dark window background.
     *  Runs before the window has any view. */
    private static void window(Activity a) {
        try {
            a.setTheme(android.os.Build.VERSION.SDK_INT < 24 ? android.R.style.Theme_DeviceDefault
                : android.R.style.Theme_DeviceDefault_Light_DarkActionBar);
            a.getWindow().setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(ModLaunchPanel.INK));
        } catch (RuntimeException e) { ModFault.log("ModEntry.window", e); }
    }

    static boolean attach(final Activity a) {
        window(a);
        SharedPreferences p = prefs(a);
        if (p.contains("recovery")) {
            recovery = p.getInt("recovery", 0);
            test = p.getBoolean("test", false);
            p.edit().remove("recovery").commit();
        }
        if (completed) return true;
        if (ModDev.noDialog(null)) { boolean skip = recovery != 0; recovery = 0; return skip; }
        synchronized (ModEntry.class) { welcome = null; } // old Main may have queued a tutorial callback
        hold = true;
        final int id = ++generation;
        // CommonActivity calls us before Main.requestWindowFeature. Do not inflate its decor here.
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
            public void run() {
                if (generation != id || a.isFinishing()) return;
                try {
                    if (recovery == 0) {
                        new ModLaunch(a).begin();
                        return;
                    }
                    if (test != ModTestMode.on || ModTestMode.profileUncertain) { finish(); return; }
                    new ModBriefing(a, recovery, new Runnable() {
                        public void run() { if (generation == id) finish(); }
                    }).begin();
                } catch (RuntimeException e) { finish(); }
            }
        });
        return true;
    }

    static synchronized boolean defer(final GameThread gt, final int image, final int name,
            final int text, final int delay, final boolean force, final String post) {
        if (!hold) return false;
        if (welcome == null) welcome = new Runnable() {
            public void run() {
                if (gt != null && ObjectRegistry.INSTANCE.game.gameThread == gt)
                    gt.showDialog(image, name, text, delay, force, post);
            }
        };
        return true;
    }

    static synchronized void finish() {
        completed = true;
        recovery = 0;
        hold = false;
        Runnable r = welcome;
        welcome = null;
        if (r != null && !ModPrologue.waiting()) r.run();
    }
}
