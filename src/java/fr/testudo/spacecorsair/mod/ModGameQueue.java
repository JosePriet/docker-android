package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import fr.testudo.spacecorsair.engine.GameThread;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.concurrent.Callable;

/** One outstanding mutation. The UI never waits for or takes over a game job. */
final class ModGameQueue {
    private ModGameQueue() {}
    static abstract class Reply {
        final Activity activity;
        Reply(Activity activity) { this.activity = activity; }
        abstract void done(String message);
        boolean canDeliver() {
            if (activity == null) return true; // non-Activity gift code
            if (activity.isFinishing() || activity.isChangingConfigurations()) return false;
            // isDestroyed was added after our API 16 compile stub.
            try { return !Boolean.TRUE.equals(activity.getClass().getMethod("isDestroyed").invoke(activity)); }
            catch (NoSuchMethodException oldAndroid) { return true; }
            catch (Exception unavailable) { return false; }
        }
        void notice(boolean running) {
            if (activity == null) return;
            String text = ModLang.spanish()
                    ? (running ? "Guardando. Espera un momento." : "Juego ocupado. Inténtalo de nuevo.")
                    : (running ? "Saving. Please wait." : "Game busy. Try again.");
            Toast.makeText(activity, text, Toast.LENGTH_SHORT).show();
        }
    }

    interface Dispatch { void post(Runnable r, long ms); }
    private static Job active;
    static final class Job {
        final Callable<String> work;
        final Reply reply;
        final Dispatch ui;
        boolean claimed;
        Job(Callable<String> work, Reply reply, Dispatch ui) {
            this.work = work; this.reply = reply; this.ui = ui;
        }
    }

    static void submit(Callable<String> work, Reply reply) {
        final Handler main = new Handler(Looper.getMainLooper());
        final Job j = enqueue(work, reply, new Dispatch() {
            public void post(Runnable r, long delay) { main.postDelayed(r, delay); }
        });
        if (j == null) return;
        // Station activities can pause ticks. The stock loop waits on this
        // monitor in GameThread.run. Holding it also excludes resumeGame.
        new Thread(new Runnable() {
            public void run() {
                try {
                    GameThread game = ObjectRegistry.INSTANCE.game.gameThread;
                    if (game == null || !game.paused) return;
                    java.lang.reflect.Field field = GameThread.class.getDeclaredField("mPauseLock");
                    field.setAccessible(true);
                    synchronized (field.get(game)) {
                        if (game != ObjectRegistry.INSTANCE.game.gameThread || !game.paused
                                || game.getState() != Thread.State.WAITING) return;
                        // A paused flag alone cannot rule out a stalled in-flight tick.
                        for (StackTraceElement frame : game.getStackTrace()) {
                            if ("java.lang.Object".equals(frame.getClassName())) continue;
                            if (GameThread.class.getName().equals(frame.getClassName())
                                    && "run".equals(frame.getMethodName())) execute(j);
                            break;
                        }
                    }
                } catch (Exception unavailable) { ModFault.log("ModGameQueue.run", unavailable); /* normal drain or timeout */ }
            }
        }, "station-pause").start();
    }

    static Job enqueue(Callable<String> work, final Reply reply, final Dispatch ui) {
        final Job j = new Job(work, reply, ui);
        synchronized (ModGameQueue.class) {
            if (active != null) {
                ui.post(new Runnable() { public void run() { if (reply.canDeliver()) reply.notice(false); } }, 0);
                return null;
            }
            active = j;
        }
        ui.post(new Runnable() {
            public void run() {
                boolean started;
                synchronized (ModGameQueue.class) {
                    if (active != j) return;
                    started = j.claimed;
                    if (!started) active = null;
                }
                // A claimed job may already have committed. Report pending and
                // keep the slot until the definitive result, without blocking.
                if (reply.canDeliver()) reply.notice(started);
            }
        }, 2000);
        return j;
    }

    static void drain() {
        Job j;
        synchronized (ModGameQueue.class) { j = active; }
        if (j != null) execute(j);
    }

    private static void execute(final Job j) {
        synchronized (ModGameQueue.class) {
            if (active != j || j.claimed) return;
            j.claimed = true;
        }
        String result;
        try { result = j.work.call(); }
        catch (Throwable failed) { ModFault.log("ModGameQueue.execute", failed); result = null; }
        final String message = result;
        j.ui.post(new Runnable() {
            public void run() {
                synchronized (ModGameQueue.class) {
                    if (active != j) return;
                    active = null;
                }
                if (j.reply.canDeliver()) j.reply.done(message);
            }
        }, 0);
    }
}
