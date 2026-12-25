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

    // One process owns this installation. Recreating a window must not cancel or repeat its save.
    // Only the main thread changes this state. A cold start already reads the installed chain.
    static class Handoff extends ModGameQueue.Reply {
        enum Action { WAIT, SAVE, RESTART, FAILED }
        private boolean saving, saved, restarting, failed;

        Handoff() { super(null); } // process callback, no Activity retained by the queue

        Action advance(boolean focused, boolean heldLaunch) {
            if (!focused || saving || restarting) return Action.WAIT;
            if (failed) {
                failed = false;
                return Action.FAILED;
            }
            if (!heldLaunch && !saved) {
                saving = true;
                return Action.SAVE;
            }
            restarting = true;
            return Action.RESTART;
        }

        void restartFailed() { restarting = false; }
        void notice(boolean running) { if (!running) done(null); }
        void done(String result) {
            if (!saving) return;
            saving = false;
            saved = "saved".equals(result);
            failed = !saved;
            changed();
        }
        void changed() {
            ModLaunch panel = owner == null ? null : owner.get();
            if (panel != null) activate(panel);
        }
    }
    private static final Handoff handoff = new Handoff();

    static void track(ModLaunch launch) {
        owner = new java.lang.ref.WeakReference<ModLaunch>(launch);
    }

    // A manual update can finish while the screen is asleep or its Activity is being replaced.
    // Defer the handoff to a focused window. A normal launch transfer has its own progress loop.
    static void deliver(Activity a) {
        if (!pending || ModUpdate.working() || a.isFinishing() || a.isChangingConfigurations() || ModPrologue.active) return;
        ModLaunch current = owner == null ? null : owner.get();
        try {
            if (current != null && current.isShowing() && !current.disposed && !current.gone()
                    && !current.a.isChangingConfigurations() && (current.a == a || ModEntry.hold)) {
                ModUpdate.dismissUpdates();
                if (!current.activating) current.apply();
            } else if (!ModEntry.hold) {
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

    static final long SAVE_ROOM = 4L << 20;
    private static final long OLD = 1000000000000L;   // 2001: no save of this game carries it
    /** Dates the current file back, so a save that never opened it cannot pass for a new one. */
    static boolean age(java.io.File f) { return !f.exists() || f.setLastModified(OLD) && f.lastModified() == OLD; }
    /** Written since age() and complete. */
    static boolean written(java.io.File f) { return f.lastModified() != OLD && whole(f); }

    /** A stock save file that parses to its end (a cut-off write does not). */
    static boolean whole(java.io.File f) {
        try {
            java.io.Reader in = new java.io.InputStreamReader(new java.io.FileInputStream(f), "UTF-8");
            try { return new com.google.gson.JsonParser().parse(in).isJsonObject(); } finally { in.close(); }
        } catch (Exception broken) { return false; }
        catch (StackOverflowError broken) { return false; }
    }

    static void activate(ModLaunch panel) {
        if (owner == null || owner.get() != panel || !panel.activating
                || !panel.live(panel.activationPage) || panel.gone() || panel.a.isChangingConfigurations()) return;
        Handoff.Action action = handoff.advance(panel.root.hasWindowFocus(), ModEntry.hold);
        if (action == Handoff.Action.WAIT) return;
        if (action == Handoff.Action.FAILED) { panel.failedActivation(); return; }
        if (action == Handoff.Action.RESTART) {
            if (!restart(panel.a)) { handoff.restartFailed(); panel.failedActivation(); }
            return;
        }
        final Context app = panel.a.getApplicationContext();
        // Station menus can pause the game loop. Use the existing pause-lock/game-thread
        // queue rather than saving concurrently with a frame or another purchase.
        ModGameQueue.submit(new java.util.concurrent.Callable<String>() {
            public String call() {
                if (ModPrologue.active || ModTestMode.profileUncertain) return null;
                // Stock storage truncates each file first and swallows write errors: never start without room, and never
                // restart unless the files that hold credits, cargo and pilot read back whole.
                if (app.getFilesDir().getUsableSpace() < SAVE_ROOM) return null;
                if (ModJournal.open()) return null;   // the next start installs it, and the packs with it
                java.io.File cargo = new java.io.File(app.getFilesDir(), "inventory");
                java.io.File pilot = new java.io.File(app.getFilesDir(), "playerinfo");
                // An unchanged inventory that reads back whole is left alone, as the stock save does.
                boolean changed = ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.isDirty() || !whole(cargo);
                if (changed) ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.setDirty(true);
                long cargoTime = cargo.lastModified();
                if (!age(pilot)) return null;
                if (changed && !age(cargo)) { cargo.setLastModified(cargoTime); return null; }   // never left dated back
                ObjectRegistry.INSTANCE.storageManager.save();
                if (changed && !written(cargo) || !written(pilot)) {
                    if (cargo.lastModified() == OLD) cargo.setLastModified(cargoTime);   // ModJournal compares this date
                    if (changed) ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.setDirty(true);   // the next save writes it again
                    return null;
                }
                for (String file : ModTestMode.PREFS)
                    if (!app.getSharedPreferences(file,0).edit()
                        .putLong("v96_flush",System.currentTimeMillis()).commit()) return null;
                return "saved";
            }
        }, handoff);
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
