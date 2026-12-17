package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import fr.testudo.spacecorsair.engine.ObjectRegistry;

/** A handoff is a navigation hint, never an instruction to load a file or skip package validation. */
final class ModActivation {
    static volatile boolean pending;
    private static java.lang.ref.WeakReference<ModLaunch> owner;

    static void track(ModLaunch launch) {
        owner = new java.lang.ref.WeakReference<ModLaunch>(launch);
    }

    // A manual update can finish while the screen is asleep or its Activity is being replaced.
    // Defer the handoff to a focused window. A normal launch transfer has its own progress loop.
    static void deliver(Activity a) {
        if (!pending || ModUpdate.working() || a.isFinishing() || ModPrologue.active) return;
        ModLaunch current = owner == null ? null : owner.get();
        try {
            if (current != null && current.isShowing() && !current.disposed && !current.gone()) {
                ModUpdate.dismissUpdates();
                if (!current.activating) current.apply();
            } else if (!ModEntry.hold && !a.isChangingConfigurations()) {
                ModUpdate.dismissUpdates();
                ModLaunch panel = new ModLaunch(a);
                panel.show();
                track(panel);
                panel.apply();
            }
        } catch (RuntimeException stale) {
            pending = true;
            ModFault.log("launch.deliver",stale);
        }
    }
    static final String RETURN = "preloadChain";
    static boolean matches(String expected, String active, boolean safe, boolean rolledBack) {
        return expected != null && expected.equals(active) && !safe && !rolledBack;
    }
    static boolean returned(Context c) {
        SharedPreferences p = ModEntry.prefs(c);
        String key = p.getString(RETURN,null);
        if (key == null) return false;
        p.edit().remove(RETURN).commit(); // single use even after a crash-guard rollback
        return matches(key, ModContent.chainKey(c), ModContent.safeMode(c), ModContent.notice != null);
    }

    static void activate(final ModLaunch panel) {
        final int page = panel.page;
        if (ModEntry.hold) {
            if (!restart(panel.a)) panel.failedActivation();
            return;
        }
        // Station menus can pause the game loop. Use the existing pause-lock/game-thread
        // queue rather than saving concurrently with a frame or another purchase.
        ModGameQueue.submit(new java.util.concurrent.Callable<String>() {
            public String call() {
                if (ModPrologue.active || ModTestMode.profileUncertain) return null;
                ObjectRegistry.INSTANCE.storageManager.save();
                for (String file : ModTestMode.PREFS)
                    if (!panel.a.getSharedPreferences(file,0).edit()
                        .putLong("v96_flush",System.currentTimeMillis()).commit()) return null;
                return "saved";
            }
        }, new ModGameQueue.Reply(panel.a) {
            void notice(boolean running) {
                if (panel.live(page) && !running) panel.failedActivation();
            }
            void done(String result) {
                if (!panel.live(page)) return;
                if (result == null) { panel.failedActivation(); return; }
                if (!panel.root.hasWindowFocus()) { panel.apply(); return; }
                if (!restart(panel.a)) panel.failedActivation();
            }
        });
    }

    private static boolean restart(Activity a) {
        if (a.isFinishing()) return false;
        try {
            // ensure() has already indexed the old chain by the time we can quote disk space.
            // Main also created its game before our first posted UI callback. Never rebind live zips.
            String key = ModContent.keyOf(ModContent.installedChain(a));
            Intent i = a.getPackageManager().getLaunchIntentForPackage(a.getPackageName());
            if (i == null || !ModEntry.prefs(a).edit().putString(RETURN,key).commit()) return false;
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TASK | Intent.FLAG_ACTIVITY_NO_ANIMATION);
            ModContent.plannedExit();
            // Same foreground handoff as ModPrologue. No home-screen excursion or background alarm.
            a.startActivity(i);
            pending = false;
            android.os.Process.killProcess(android.os.Process.myPid());
            System.exit(0);
            return true;
        } catch (RuntimeException error) {
            ModEntry.prefs(a).edit().remove(RETURN).apply();
            ModFault.log("launch.activate",error);
            return false;
        }
    }
}
