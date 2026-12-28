package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.graphics.Color;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.FrelonShip;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.util.ArrayList;

/**
 * Dev test kit (2026-12-25, Iron Saga-style test tools). Test profile only ({@link ModTestMode#on}), refused in co-op;
 * does nothing on a normal save, so it is not gameplay.
 *
 * <ul>
 * <li>Damage meter (small overlay, top left): hull damage from {@link #damage} (every Element.applyDamage: gunfire,
 *     skills, burns, lances; drones credited to the player), capped doomsday slices from {@link #slice}, and what enemy
 *     shields absorbed from {@link #shield}. Overkill is not counted.</li>
 * <li>Test range: {@code dummy} spawns a target that never dies (refilled before the hit that would kill it).</li>
 * <li>Fast battle test: {@code boss} spawns a fight; the result is logged on win / loss / timeout / aborted.</li>
 * </ul>
 * All rates use game time (the frame delta), so pauses do not count and {@code speed} does not inflate DPS. Shield
 * recharge and some mod cooldowns run on the wall clock: take balance numbers at speed 1.
 *
 * Commands: /data/local/tmp/corsair_testkit (like the other corsair_* test files; adb can always write there, unlike
 * Android/data), first line an id, then one command per line. Each id runs once; the sender deletes the file.
 * {@code tools/testkit/sc_battle.sh} drives it. Answers go to logcat, tag {@code ModTestKit}: {@code claimed <id>},
 * {@code dump|result|error <id> <json>}.
 */
public final class ModTestKit {
    private ModTestKit() {}

    static final String TAG = "ModTestKit";
    static final long WINDOW_MS = 5000, POLL_MS = 500;
    static final long DOOM_GAP_MS = 2500;   // game ms without a slice = the next slice is a new doomsday shot

    static boolean meter;
    static long clock, start, wallStart, lastPoll, lastShow;   // clock/start = game ms; the rest = wall()
    static boolean started;
    static double dealt, shield, taken;     // hull damage dealt, absorbed by enemy shields, incoming to the player (before its shield)
    static float maxHitPct, doomPct, maxDoomPct;
    static long doomAt;
    static final double[] byFam = new double[ModScars.NFAM + 1];
    static int hits, wouldKill;
    // rolling player damage: one bucket per 100 ms of game time
    static final int BUCKET_MS = 100, BUCKETS = (int) (WINDOW_MS / BUCKET_MS);
    static final double[] amt = new double[BUCKETS];
    static final long[] tick = new long[BUCKETS];
    static double peakDps;

    static Element target;        // battle / dummy target
    static boolean dummy, running, targetDown;
    static PlayerShip pilot;
    static Object level;          // the level the fight started in
    static String label = "";
    static long timeoutMs = 180000;
    static File dir;
    static TextView view;

    // ------------------------------------------------------------------ hooks

    /** Monotonic wall clock, ms. */
    static long wall() { return System.nanoTime() / 1000000L; }

    static boolean active() { return ModTestMode.on && !ModLan.connected; }

    /** ModScars.damage, first (every Element.applyDamage): f = hull damage about to be taken, sender already the credited killer. */
    static void damage(Element e, float f, Element sender, Projectile p) {
        if (!active() || e == null || f <= 0 || e.removed || e.invincible || e.life <= 0 || e.isPlayer || other(e)) return;
        try {
            boolean mine = e == target;
            boolean kill = f >= e.life;
            if (mine && dummy) {
                f = Math.min(f, e.maxLife);                          // a lethal doomsday hit asks for up to 100x the hull
                if (f >= e.maxLife * 0.999f) wouldKill++;
            } else {
                f = Math.min(f, e.life);                             // no overkill
            }
            if (sender != null && sender.isPlayer) {
                hits++;
                if (e.maxLife > 0 && !doom(p)) maxHitPct = Math.max(maxHitPct, 100f * f / e.maxLife);
                add(f, p == null ? ModScars.NFAM : ModScars.family(p, sender));
                dealt += f;
            }
            if (mine && kill && !dummy) targetDown = true;
        } catch (Throwable t) {
            android.util.Log.w(TAG, "damage " + t);
        }
    }

    /** Element.applyDamage subtracts right after the hooks, so a dummy gets the room for the whole hit here (last hook). */
    static void guard(Element e, float f) {
        if (e == null || e != target || !dummy || !active()) return;
        // a little over full: rounding must never leave it below its hull of before the hit (ModTitan.finish would hit again)
        if (e.life - f <= e.maxLife * 0.05f) e.life = e.maxLife * 1.001f + f;
    }

    /** ModTitan.doomHit: a capped doomsday slice taken straight off the hull. */
    static void slice(Element sender, Element e, float slice) {
        if (!active() || sender == null || !sender.isPlayer || e == null || slice <= 0 || other(e)) return;
        if (e.maxLife > 0) {
            if (clock - doomAt > DOOM_GAP_MS) doomPct = 0;           // a new shot
            doomAt = clock;
            doomPct += 100f * slice / e.maxLife;
            maxDoomPct = Math.max(maxDoomPct, doomPct);
        }
        dealt += slice;
        add(slice, ModScars.LANCE);
    }

    /** ModLive.hit: what an enemy's shield took of a player hit. */
    static void shield(Element e, Projectile p, float absorbed) {
        if (!active() || absorbed <= 0 || e == null || e.isPlayer || p == null || other(e)) return;
        Element src = Mod.creditKiller(p.sender);
        if (src == null || !src.isPlayer) return;
        shield += absorbed;
        bucket(absorbed);
    }

    /** ModLive.hit, last: a FrelonShip (police cruisers, Kre'tari cruisers) has a shield of its own, taken in its applyDamage. */
    static void ownShield(Element e, Projectile p, float f) {
        if (!active() || !(e instanceof FrelonShip) || ((FrelonShip) e).shield == null) return;
        shield(e, p, Math.min(f, ((FrelonShip) e).shield.currentValue));
    }

    /** With a target up only the target counts: no rocks, missiles or escorts. */
    private static boolean other(Element e) { return target != null && e != target; }

    /** ModPrologue.damage (PlayerShip.applyDamage, before the player's shield). */
    static void taken(float f) {
        if (active() && f > 0) { begin(); taken += f; }
    }

    /** ModIronclad.playerDestroyed (PlayerShip.onDestroyed): written here, the ship's ticks stop with it. */
    static void playerDied() {
        if (!running || !active()) return;
        running = false;          // the target stays until the sector is rebuilt or the next command
        report("loss");
    }

    private static boolean doom(Projectile p) { return p != null && (p == ModTitan.doomShot || p == ModTitan.guestShot); }

    private static void begin() {
        if (started) return;
        started = true;
        start = clock;
        wallStart = wall();
    }

    private static void add(float f, int fam) {
        byFam[fam >= 0 && fam < ModScars.NFAM ? fam : ModScars.NFAM] += f;
        bucket(f);
    }

    private static void bucket(float f) {
        begin();
        long t = clock / BUCKET_MS;
        int i = (int) (t % BUCKETS);
        if (tick[i] != t) { tick[i] = t; amt[i] = 0; }
        amt[i] += f;
    }

    /** From Mod.tick, every frame in flight; j = game ms of the frame. */
    public static void tick(PlayerShip ps, long j) {
        if (!ModTestMode.on) return;
        try {
            clock += Math.max(0, j);
            long now = wall();
            if (now - lastPoll >= POLL_MS) { lastPoll = now; poll(ps); }
            peakDps = Math.max(peakDps, dps());
            if (target != null) follow(ps);
            ModTestRange.tick(target, j);   // also without a target: gives the sector its police back
            if (meter && now - lastShow >= POLL_MS) { lastShow = now; show(text()); }
        } catch (Throwable e) {
            android.util.Log.w(TAG, "tick " + e);
        }
    }

    private static void follow(PlayerShip ps) {
        if (running) {
            if (targetDown || target.life <= 0) finish("win");
            else if (ps != pilot || ps.life <= 0) finish("loss");
            else if (target.removed || ObjectRegistry.INSTANCE.game.currentLevel != level || ModLan.connected) finish("aborted");
            else if (clock - start > timeoutMs) finish("timeout");
            return;
        }
        if (target.removed || ModLan.connected || ObjectRegistry.INSTANCE.game.currentLevel != level) { clearTarget(); return; }
        if (dummy && target.life > target.maxLife) target.life = target.maxLife;
    }

    // ------------------------------------------------------------------ commands

    static final File CMD = new File("/data/local/tmp/corsair_testkit");
    static String lastId = "", id = "", fightId = "";

    static void poll(PlayerShip ps) {
        if (!CMD.exists()) return;
        ArrayList<String> lines = new ArrayList<String>();
        try {
            BufferedReader r = new BufferedReader(new FileReader(CMD));
            try { for (String l; (l = r.readLine()) != null; ) if (l.trim().length() > 0) lines.add(l.trim()); } finally { r.close(); }
        } catch (Throwable e) {
            return;      // deleted meanwhile
        }
        if (lines.isEmpty() || lines.get(0).equals(lastId)) return;
        lastId = id = lines.get(0);
        android.util.Log.i(TAG, "claimed " + id);
        for (int i = 1; i < lines.size(); i++) run(ps, lines.get(i));
    }

    static void run(PlayerShip ps, String line) {
        String[] a = line.split("\\s+");
        String c = a[0].toLowerCase(java.util.Locale.US);
        android.util.Log.i(TAG, "cmd " + line);
        try {
            if (c.equals("reset")) reset();
            else if (c.equals("meter")) { meter = a.length < 2 || !a[1].equals("off"); if (!meter) show(null); }
            else if (c.equals("timeout")) timeoutMs = Math.max(1, Long.parseLong(a[1])) * 1000L;
            else if (c.equals("dump")) android.util.Log.i(TAG, "dump " + id + " " + json(running ? "running" : "dump"));
            else if (c.equals("speed")) ModTestSpeed.cmd(a);
            else if (c.equals("clear")) clearTarget();
            else if (c.equals("boss") || c.equals("dummy")) spawn(ps, c.equals("dummy"), a);
            else throw new IllegalArgumentException("unknown command");
        } catch (Throwable e) {
            android.util.Log.w(TAG, "error " + id + " " + "{\"result\":\"error\",\"cmd\":" + quote(line) + ",\"error\":" + quote(String.valueOf(e)) + "}");
        }
    }

    /** Faction by index or key (ModCapitals.FACTIONS). */
    static int fi(String s) {
        for (int i = 0; i < ModCapitals.FACTIONS.length; i++)
            if (ModCapitals.FACTIONS[i].key.equalsIgnoreCase(s) || String.valueOf(i).equals(s)) return i;
        throw new IllegalArgumentException("no faction " + s);
    }

    /** {@code boss|dummy [class] <faction> <level> [distance]}; no class = the faction's flagship. */
    static void spawn(PlayerShip ps, boolean asDummy, String[] a) {
        if (ModLan.connected) throw new IllegalStateException("not in co-op");
        if (ModPrologue.active || ps == null || ps.removed || ps.isDocked || ps.life <= 0) throw new IllegalStateException("player not in space");
        int cls = ModTestRange.cls(a[1]), n = cls >= 0 ? 2 : 1;
        int f = fi(a[n]), lvl = Math.max(1, Math.min(ModV34.CAP, Integer.parseInt(a[n + 1])));
        float dist = a.length > n + 2 ? Float.parseFloat(a[n + 2]) : 1400f;
        clearTarget();
        reset();
        Vector2 at = new Vector2(ps.position.x + dist, ps.position.y);
        Element t = cls >= 0 ? ModTestRange.spawn(cls, f, lvl, at, asDummy) : ModCapitals.spawnBoss(f, lvl, at);
        if (t == null) throw new IllegalStateException("spawn failed");
        target = t;
        dummy = asDummy;
        running = !asDummy;
        targetDown = false;
        pilot = ps;
        level = ObjectRegistry.INSTANCE.game.currentLevel;
        fightId = id;
        label = a[0].toLowerCase(java.util.Locale.US) + " " + (cls >= 0 ? a[1].toLowerCase(java.util.Locale.US) : "flagship") + " " + ModCapitals.FACTIONS[f].key + " L" + lvl;
        meter = true;
        if (running) begin();     // a fight is timed from the spawn, a dummy from the first hit
        android.util.Log.i(TAG, "spawned " + label + " hull " + Math.round(t.maxLife));
    }

    /** A flagship's rail drones outlive it and would shoot into the next fight. */
    private static void escorts() {
        if (target instanceof GuardianCivilShip) ModAegisDrones.drop((GuardianCivilShip) target);
    }

    static void clearTarget() {
        escorts();
        // ships are pooled: after a sector change this object may already be somebody else
        if (target != null && !target.removed && ObjectRegistry.INSTANCE.game.currentLevel == level) target.remove();
        target = null;
        running = dummy = false;
        label = "";
    }

    static void reset() {
        started = running;
        start = clock;
        wallStart = wall();
        dealt = shield = taken = peakDps = 0;
        maxHitPct = doomPct = maxDoomPct = 0;
        hits = wouldKill = 0;
        java.util.Arrays.fill(byFam, 0);
        java.util.Arrays.fill(tick, -1);
        java.util.Arrays.fill(amt, 0);
    }

    static void finish(String result) {
        running = false;
        report(result);
        escorts();
        if (result.equals("win")) target = null; else clearTarget();
    }

    private static void report(String result) {
        android.util.Log.i(TAG, "result " + fightId + " " + json(result));
    }

    // ------------------------------------------------------------------ output

    static double dps() {
        double s = 0;
        long t = clock / BUCKET_MS;
        for (int i = 0; i < BUCKETS; i++) if (tick[i] >= 0 && t - tick[i] < BUCKETS) s += amt[i];
        return s * 1000 / WINDOW_MS;
    }

    static double secs() { return started ? (clock - start) / 1000.0 : 0; }

    static double avg() { double s = secs(); return s > 0 ? (dealt + shield) / s : 0; }

    static final String[] FAM = {"rail", "auto", "arty", "blast", "disint", "arc", "laser", "missile", "flak", "lance", "spines", "other"};

    static String text() {
        StringBuilder b = new StringBuilder();
        if (label.length() > 0) b.append(label).append('\n');
        b.append(fmt("DPS %.0f  avg %.0f  peak %.0f\n", dps(), avg(), peakDps));
        b.append(fmt("hull %.0f  shield %.0f  taken %.0f\n", dealt, shield, taken));
        b.append(fmt("%.1fs  hits %d  max hit %.2f%%", secs(), hits, maxHitPct));
        if (maxDoomPct > 0) b.append(fmt("\ndoomsday %.2f%%  best %.2f%%", doomPct, maxDoomPct));
        if (wouldKill > 0) b.append(fmt("\none-shot x%d", wouldKill));
        if (target != null && target.maxLife > 0) b.append(fmt("\ntarget %.1f%%", 100f * Math.max(0, target.life) / target.maxLife));
        for (int i = 0; i < byFam.length; i++) if (byFam[i] > 0) b.append(fmt("\n %s %.0f%%", FAM[i], 100 * byFam[i] / dealt));
        return b.toString();
    }

    private static String fmt(String f, Object... a) { return String.format(java.util.Locale.US, f, a); }

    static String json(String result) {
        double wall = started ? (wall() - wallStart) / 1000.0 : 0;
        StringBuilder b = new StringBuilder("{\"result\":").append(quote(result)).append(",\"label\":").append(quote(label));
        b.append(fmt(",\"seconds\":%.2f,\"wallSeconds\":%.2f,\"speed\":%.2f", secs(), wall, wall > 0 ? secs() / wall : 1));
        b.append(fmt(",\"hull\":%.0f,\"shield\":%.0f,\"taken\":%.0f", dealt, shield, taken));
        b.append(fmt(",\"avgDps\":%.1f,\"peakDps\":%.1f,\"hits\":%d,\"maxHitPct\":%.3f", avg(), peakDps, hits, maxHitPct));
        b.append(fmt(",\"maxDoomPct\":%.3f,\"oneShots\":%d", maxDoomPct, wouldKill));
        b.append(fmt(",\"targetPct\":%.2f", target == null || target.maxLife <= 0 ? 0 : 100f * Math.max(0, target.life) / target.maxLife));
        b.append(",\"byFamily\":{");
        for (int i = 0; i < byFam.length; i++) b.append(i > 0 ? "," : "").append(quote(FAM[i])).append(fmt(":%.0f", byFam[i]));
        return b.append("},\"playerLevel\":").append(ModV34.playerLevel()).append('}').toString();
    }

    static String quote(String s) {
        return '"' + s.replace('\\', '/').replace('"', '\'').replaceAll("[\\x00-\\x1f]", " ") + '"';
    }

    static void show(final String s) {
        try {
            final Activity a = ObjectRegistry.INSTANCE.mainActivity;
            a.runOnUiThread(new Runnable() {
                public void run() {
                    try {
                        if (s == null) {
                            if (view != null && view.getParent() != null) ((ViewGroup) view.getParent()).removeView(view);
                            view = null;
                            return;
                        }
                        if (view == null || view.getContext() != a || view.getParent() == null) {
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
