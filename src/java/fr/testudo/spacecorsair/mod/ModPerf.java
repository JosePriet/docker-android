package fr.testudo.spacecorsair.mod;

import android.os.SystemClock;
import java.util.Locale;
import javax.microedition.khronos.opengles.GL10;

/**
 * Review p1-perf (Astra game review 2026-12-15, owner triage "start"): nobody has measured frame time, stalls or memory
 * on a low-end phone. This recorder is off for players. It runs in test mode (10 taps on "Cheater") or with the emulator
 * switch /data/local/tmp/corsair_perf, and every 5 minutes of flight (and before each pause / loading gap over 1 s) it
 * writes one summary line: frame-time p50 / p90 / p99 / max, share of frames over 33 ms, stalls over 100 ms, peak Java
 * and native heap, GL errors, cosmetic FX drops, CCEF clears and the quality tier. Test mode also puts the line in the
 * Inbox (the test profile's own), so a phone run can be read back without a cable. Logcat tag "ModPerf".
 * Cost while on: one histogram increment a frame; heap and GL error sampled once a second. Nothing runs when off.
 */
final class ModPerf {
    private ModPerf() {}

    static final int MAX_MS = 1000;            // frames longer than this are gaps (pause, loading, background), not frames
    static final int STALL_MS = 100;
    static final int SLOW_MS = 33;             // below 30 FPS
    static final long REPORT_MS = 300000;      // one line per 5 min of flight

    private static final int[] hist = new int[MAX_MS + 1];
    private static int frames, stalls, slow, maxDt, glErrors, gaps;
    private static long flightMs, peakHeap, peakNative, lastSample, onCheckAt, dropBase, softBase;
    private static boolean on;

    static boolean on() {
        long t = SystemClock.uptimeMillis();
        if (t - onCheckAt > 5000) {   // the switch file is checked every 5 s, not every frame
            onCheckAt = t;
            boolean was = on;
            on = ModTestMode.on || ModDev.testFlag("corsair_perf");
            if (on && !was) reset();
        }
        return on;
    }

    /** ModVfx.watch, once per game frame: dt = wall time since the last frame; idle = galaxy map or a dialog. */
    static void frame(long dt, boolean idle) {
        if (!on() || dt <= 0) return;
        if (dt > MAX_MS) {   // a pause or loading gap: close the segment so "after backgrounding" reads on its own
            gaps++;
            if (frames > 0) report("before gap " + gaps + " (" + dt / 1000 + " s)");
            return;
        }
        if (idle) return;
        hist[(int) dt]++;
        frames++;
        flightMs += dt;
        if (dt > SLOW_MS) slow++;
        if (dt > STALL_MS) stalls++;
        if (dt > maxDt) maxDt = (int) dt;
        long t = SystemClock.uptimeMillis();
        if (t - lastSample >= 1000) {
            lastSample = t;
            Runtime r = Runtime.getRuntime();
            peakHeap = Math.max(peakHeap, r.totalMemory() - r.freeMemory());
            try { peakNative = Math.max(peakNative, android.os.Debug.getNativeHeapAllocatedSize()); } catch (Throwable e) { /* stub */ }
        }
        if (flightMs >= REPORT_MS) report("5 min");
    }

    /** ModArt.frameEnd (GL thread): GL errors, sampled once a second while on. */
    private static long glAt;
    static void gl(GL10 gl) {
        if (!on || gl == null) return;
        long t = SystemClock.uptimeMillis();
        if (t - glAt < 1000) return;
        glAt = t;
        try {
            for (int i = 0, e; i < 8 && (e = android.opengl.GLES10.glGetError()) != 0; i++) {
                glErrors++;
                if (glErrors <= 5) android.util.Log.w("ModPerf", "GL error 0x" + Integer.toHexString(e));
            }
        } catch (Throwable x) {
            // no context
        }
    }

    /** Frame time (ms) at quantile q (0..1) of a 1-ms histogram holding total frames; 0 when empty. */
    static int pct(int[] h, int total, double q) {
        if (total <= 0) return 0;
        long need = Math.max(1, (long) Math.ceil(q * total)), seen = 0;
        for (int i = 0; i < h.length; i++) {
            seen += h[i];
            if (seen >= need) return i;
        }
        return h.length - 1;
    }

    static String line(String why, int[] h, int n, int slow, int stalls, int max, long ms, long heap, long nat, int gl,
                       int capDrops, int softDrops, int clears, String q) {
        return String.format(Locale.US, "PERF %s: %.1f min, %d frames, p50 %d / p90 %d / p99 %d / max %d ms, over 33 ms %.1f%%, "
                + "stalls %d, heap %d MB, native %d MB, GL errors %d, FX drops %d+%d, CCEF clears %d, quality %s",
            why, ms / 60000.0, n, pct(h, n, 0.5), pct(h, n, 0.9), pct(h, n, 0.99), max, n == 0 ? 0 : 100.0 * slow / n,
            stalls, heap >> 20, nat >> 20, gl, capDrops, softDrops, clears, q);
    }

    private static void report(String why) {
        try {
            String q = ModVfx.quality() == ModVfx.LOW ? "Low" : ModVfx.quality() == ModVfx.HIGH ? "High" : "Medium";
            String s = line(why, hist, frames, slow, stalls, maxDt, flightMs, peakHeap, peakNative, glErrors,
                ModFx.capDrops - (int) dropBase, ModFx.softDrops - (int) softBase, ModCcef.clears(), q);
            android.util.Log.i("ModPerf", s);
            ModDev.ev("perf", s);
            if (ModTestMode.on) ModQol.note(s);
        } catch (Throwable t) {
            // a report never breaks the frame
        }
        reset();
    }

    private static void reset() {
        java.util.Arrays.fill(hist, 0);
        frames = stalls = slow = maxDt = glErrors = 0;
        flightMs = peakHeap = peakNative = 0;
        dropBase = ModFx.capDrops;
        softBase = ModFx.softDrops;
    }
}
