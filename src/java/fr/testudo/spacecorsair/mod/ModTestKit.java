package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;

/**
 * Dev test kit (2026-12-25, Iron Saga-style test tools). Test profile only ({@link ModTestMode#on}); does nothing on a
 * normal save, so it is not gameplay.
 *
 * <ul>
 * <li>Damage meter: every hit that passes ModLive.hit is counted (dealt by the player, taken by the player), total,
 *     5 s rolling DPS, per weapon family, biggest single hit as % of the target's max hull (doomsday cap check).
 *     Shown as a small overlay, top left.</li>
 * <li>Test range: {@code dummy <faction> <level>} spawns a faction flagship that never dies (hull refilled at 5%).</li>
 * <li>Fast battle test: {@code boss <faction> <level>} spawns a flagship boss; the result (win/loss, time to kill,
 *     damage dealt/taken, DPS) is written when either side dies or after {@code timeout} seconds.</li>
 * </ul>
 * Commands come from {@code Android/data/<pkg>/files/testkit/cmd} (internal files/ if no external storage) (one command per line, the file is deleted once read), so adb drives it:
 * {@code tools/testkit/sc_battle.sh}. Results: {@code testkit/result.json} in the same dir (atomic rename) and logcat tag
 * {@code ModTestKit}.
 */
public final class ModTestKit {
    private ModTestKit() {}

    static final String TAG = "ModTestKit";
    static final long WINDOW_MS = 5000, POLL_MS = 500;
    static final int FAMS = ModWeapons.COUNT;

    static boolean meter;
    static long start, lastPoll, lastShow;
    static float dealt, taken, maxHitPct;
    static final float[] byFam = new float[FAMS + 1];
    static int hits;
    // rolling window of player damage: ring of (time, amount)
    static final int RING = 512;
    static final long[] rt = new long[RING];
    static final float[] ra = new float[RING];
    static int rh;
    static float peakDps;

    static Element target;        // battle / dummy target
    static boolean dummy;
    static String label = "";
    static long timeoutMs = 180000;
    static boolean running;

    static TextView view;

    // ------------------------------------------------------------------ hooks

    /** From ModLive.hit (end): out = damage actually applied. */
    public static void onHit(Element t, float raw, float out, Projectile p) {
        if (!ModTestMode.on || t == null || out <= 0) return;
        try {
            long now = android.os.SystemClock.uptimeMillis();
            if (start == 0) start = now;
            Element src = p == null ? null : p.sender;
            if (t.isPlayer) { taken += out; return; }
            if (src == null || !src.isPlayer) return;
            dealt += out;
            hits++;
            int f = ModWeapons.familyOf(p);
            byFam[f >= 0 && f < FAMS ? f : FAMS] += out;
            if (t.maxLife > 0) maxHitPct = Math.max(maxHitPct, 100f * out / t.maxLife);
            rt[rh] = now;
            ra[rh] = out;
            rh = (rh + 1) % RING;
        } catch (Throwable e) {
            android.util.Log.w(TAG, "hit " + e);
        }
    }

    /** From Mod.tick. */
    public static void tick(PlayerShip ps, long j) {
        if (!ModTestMode.on) return;
        try {
            long now = android.os.SystemClock.uptimeMillis();
            if (now - lastPoll >= POLL_MS) { lastPoll = now; poll(ps); }
            float dps = dps(now);
            if (dps > peakDps) peakDps = dps;
            if (target != null) {
                if (dummy && target.maxLife > 0 && target.life < target.maxLife * 0.05f) target.life = target.maxLife;
                if (running) {
                    if (target.life <= 0) finish("win", now);
                    else if (ps != null && ps.life <= 0) finish("loss", now);
                    else if (now - start > timeoutMs) finish("timeout", now);
                }
            }
            if (meter && now - lastShow >= POLL_MS) { lastShow = now; show(text(now)); }
        } catch (Throwable e) {
            android.util.Log.w(TAG, "tick " + e);
        }
    }

    // ------------------------------------------------------------------ commands

    static File dir() {
        // external app dir first: adb can write it without run-as (release builds are not debuggable)
        File base = null;
        try { base = ctx().getExternalFilesDir(null); } catch (Throwable e) { /* no external storage */ }
        if (base == null) base = ctx().getFilesDir();
        File d = new File(base, "testkit");
        d.mkdirs();
        return d;
    }

    static Context ctx() { return ObjectRegistry.INSTANCE.mainActivity.getApplicationContext(); }

    static void poll(PlayerShip ps) {
        File f = new File(dir(), "cmd");
        if (!f.exists()) return;
        java.util.ArrayList<String> lines = new java.util.ArrayList<String>();
        try {
            BufferedReader r = new BufferedReader(new FileReader(f));
            try { for (String l; (l = r.readLine()) != null; ) if (l.trim().length() > 0) lines.add(l.trim()); } finally { r.close(); }
        } catch (Throwable e) {
            android.util.Log.w(TAG, "cmd read " + e);
        }
        f.delete();
        for (String l : lines) run(ps, l);
    }

    static void run(PlayerShip ps, String line) {
        String[] a = line.split("\\s+");
        String c = a[0].toLowerCase();
        android.util.Log.i(TAG, "cmd " + line);
        try {
            if (c.equals("reset")) reset();
            else if (c.equals("meter")) { meter = a.length < 2 || !a[1].equals("off"); if (!meter) show(null); }
            else if (c.equals("timeout")) timeoutMs = Long.parseLong(a[1]) * 1000L;
            else if (c.equals("dump")) write(running ? "running" : "dump", android.os.SystemClock.uptimeMillis());
            else if (c.equals("boss") || c.equals("dummy")) spawn(ps, c.equals("dummy"), fi(a[1]), Integer.parseInt(a[2]), a.length > 3 ? Float.parseFloat(a[3]) : 1400f);
            else if (c.equals("clear")) clearTarget();
            else android.util.Log.w(TAG, "unknown cmd " + line);
        } catch (Throwable e) {
            android.util.Log.w(TAG, "cmd " + line + " " + e);
            writeError(line, e);
        }
    }

    /** Faction by index or key (ModCapitals.FACTIONS). */
    static int fi(String s) {
        try { return Integer.parseInt(s); } catch (NumberFormatException e) { /* key */ }
        for (int i = 0; i < ModCapitals.FACTIONS.length; i++) if (ModCapitals.FACTIONS[i].key.equalsIgnoreCase(s)) return i;
        throw new IllegalArgumentException("faction " + s);
    }

    static void spawn(PlayerShip ps, boolean asDummy, int f, int lvl, float dist) {
        clearTarget();
        reset();
        Vector2 at = new Vector2(ps.position.x + dist, ps.position.y);
        target = ModCapitals.spawnBoss(f, Math.max(1, Math.min(ModV34.CAP, lvl)), at);
        if (target == null) throw new IllegalStateException("spawn failed");
        dummy = asDummy;
        running = !asDummy;
        label = (asDummy ? "dummy " : "boss ") + ModCapitals.FACTIONS[f].key + " L" + lvl;
        meter = true;
        start = android.os.SystemClock.uptimeMillis();
    }

    static void clearTarget() {
        if (target != null && dummy) target.life = 0;   // let the dummy die so the engine removes it
        target = null;
        running = false;
        dummy = false;
    }

    static void reset() {
        start = 0;
        dealt = taken = maxHitPct = peakDps = 0;
        hits = 0;
        java.util.Arrays.fill(byFam, 0);
        java.util.Arrays.fill(rt, 0);
        rh = 0;
    }

    static void finish(String result, long now) {
        running = false;
        write(result, now);
        target = null;
    }

    // ------------------------------------------------------------------ output

    static float dps(long now) {
        float s = 0;
        for (int i = 0; i < RING; i++) if (rt[i] != 0 && now - rt[i] <= WINDOW_MS) s += ra[i];
        return s / (WINDOW_MS / 1000f);
    }

    static final String[] FAM = {"rail", "auto", "arty", "blast", "disint", "arc", "other"};

    static String text(long now) {
        float secs = start == 0 ? 0 : (now - start) / 1000f;
        StringBuilder b = new StringBuilder();
        if (label.length() > 0) b.append(label).append('\n');
        b.append(String.format("DPS %.0f  avg %.0f  peak %.0f\n", dps(now), secs > 0 ? dealt / secs : 0, peakDps));
        b.append(String.format("dealt %.0f  taken %.0f  %.1fs\n", dealt, taken, secs));
        b.append(String.format("hits %d  max hit %.2f%%", hits, maxHitPct));
        if (target != null && target.maxLife > 0) b.append(String.format("\ntarget %.1f%%", 100f * Math.max(0, target.life) / target.maxLife));
        for (int i = 0; i <= FAMS; i++) if (byFam[i] > 0) b.append(String.format("\n %s %.0f%%", FAM[i], 100f * byFam[i] / Math.max(1, dealt)));
        return b.toString();
    }

    static String json(String result, long now) {
        float secs = start == 0 ? 0 : (now - start) / 1000f;
        StringBuilder b = new StringBuilder("{");
        b.append("\"result\":\"").append(result).append("\",\"label\":\"").append(label).append('"');
        b.append(",\"seconds\":").append(secs).append(",\"dealt\":").append(dealt).append(",\"taken\":").append(taken);
        b.append(",\"avgDps\":").append(secs > 0 ? dealt / secs : 0).append(",\"peakDps\":").append(peakDps);
        b.append(",\"hits\":").append(hits).append(",\"maxHitPct\":").append(maxHitPct);
        b.append(",\"byFamily\":{");
        for (int i = 0; i <= FAMS; i++) b.append(i > 0 ? "," : "").append('"').append(FAM[i]).append("\":").append(byFam[i]);
        b.append("},\"playerLevel\":").append(ModV34.playerLevel());
        return b.append('}').toString();
    }

    static void write(String result, long now) {
        String s = json(result, now);
        android.util.Log.i(TAG, "result " + s);
        atomic("result.json", s);
    }

    static void writeError(String line, Throwable e) {
        atomic("result.json", "{\"result\":\"error\",\"cmd\":\"" + line.replace("\"", "'") + "\",\"error\":\"" + String.valueOf(e).replace("\"", "'") + "\"}");
    }

    static void atomic(String name, String s) {
        try {
            File d = dir(), tmp = new File(d, name + ".tmp");
            FileOutputStream o = new FileOutputStream(tmp);
            try { o.write(s.getBytes("UTF-8")); o.getFD().sync(); } finally { o.close(); }
            if (!tmp.renameTo(new File(d, name))) android.util.Log.w(TAG, "rename failed " + name);
        } catch (Throwable e) {
            android.util.Log.w(TAG, "write " + e);
        }
    }

    static void show(final String s) {
        try {
            final Activity a = (Activity) ObjectRegistry.INSTANCE.mainActivity;
            a.runOnUiThread(new Runnable() {
                public void run() {
                    try {
                        if (s == null) {
                            if (view != null && view.getParent() != null) ((ViewGroup) view.getParent()).removeView(view);
                            view = null;
                            return;
                        }
                        if (view == null || view.getParent() == null) {
                            ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);
                            if (content == null) return;
                            view = new TextView(a);
                            view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10);
                            view.setTextColor(Color.WHITE);
                            view.setBackgroundColor(0x99000000);
                            view.setTypeface(android.graphics.Typeface.MONOSPACE);
                            float dp = a.getResources().getDisplayMetrics().density;
                            view.setPadding((int) (6 * dp), (int) (4 * dp), (int) (6 * dp), (int) (4 * dp));
                            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.LEFT);
                            lp.setMargins((int) (8 * dp), (int) (60 * dp), 0, 0);
                            content.addView(view, lp);
                        }
                        view.setText(s);
                    } catch (Throwable e) {
                        android.util.Log.w(TAG, "show " + e);
                    }
                }
            });
        } catch (Throwable e) {
            android.util.Log.w(TAG, "show " + e);
        }
    }
}
