package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v62 elite police and CCEF (owner picks 2026-12-02, space-corsair/proposals/ability-picks/specs/police-ccef.md).
 *
 * <ul>
 * <li>Sizes: every faction's police frigates 1.15x and destroyers 1.1x (sprite and hit size); CCEF frigates and
 * destroyers another 1.35x. The ship keeps its own class for the size-banded rules (damage split, shield, threat), so
 * nothing but the size changes.</li>
 * <li>Spartan police Sentry (spartan_frigate_1) at refit stage 5: faster, brighter red/blue strobe; its wave opens with
 * "ELITE PURSUIT" and a two-tone siren (once per wave); a thin red lock line to its target for 0.5 s before it opens fire;
 * a tether harpoon (target speed -30% for 2.5 s, 15 s cooldown per ship, one tether active at a time).</li>
 * <li>CCEF Sentry (any stage): cyan after-image trail at speed, cyan warp-in shockwave, "TERMINATION SQUAD" banner on a
 * landing that brings one, and a 0.6 s dash at 2x speed (10 s cooldown) toward a cut-off point when the target runs.</li>
 * <li>Art: pol_spartan_frigate_1_stage5 / ccef_spartan_frigate_1_stage5 (GPT) when they ship, else the current art.</li>
 * </ul>
 * Every entry point swallows its own errors (visuals and abilities never break a frame).
 */
final class ModElite {
    private ModElite() {}

    static final String SENTRY = "spartan_frigate_1";
    // ================================================================== numbers (ModTune keys, defaults = owner picks)
    static final float SIZE_FRIGATE = 1.15f, SIZE_DESTROYER = 1.1f, SIZE_CCEF = 1.35f;
    static final long LOCK_MS = 500;            // red lock line before the Sentry opens fire
    static final long LOCK_RESET_MS = 1000;     // [Claude pick, asked] silent this long: the next volley locks again
    static final long LOCK_SHOW_MS = 250;       // line stays lit this long after the last shot attempt
    static final float TETHER_SLOW = 0.7f;      // target speed -30%
    static final long TETHER_MS = 2500, TETHER_CD_MS = 15000;
    static final long HARPOON_FLIGHT_MS = 250;  // [Claude pick, asked]
    static final float DASH_MULT = 2f;
    static final long DASH_MS = 600, DASH_CD_MS = 10000;   // owner round 2: 10 s
    static final float TRAIL_SPEED = 0.6f;      // [Claude pick, asked] after-images above 60% of top speed
    static final long STROBE_MS = 600;          // [Claude pick, asked] elite strobe cycle (regular police 1200)
    static final int TRAIL_N = 6;
    static final long TRAIL_STEP_MS = 45;

    static float sizeFrigate() { return ModTune.f("police.size_frigate", SIZE_FRIGATE, 0.5f, 2f); }
    static float sizeDestroyer() { return ModTune.f("police.size_destroyer", SIZE_DESTROYER, 0.5f, 2f); }
    static float sizeCcef() { return ModTune.f("ccef.size_small", SIZE_CCEF, 0.5f, 2.5f); }
    static float tetherSlow() { return ModTune.f("police.tether_slow", TETHER_SLOW, 0.1f, 1f); }
    static long tetherMs() { return (long) (ModTune.f("police.tether_s", TETHER_MS / 1000f, 0.5f, 10f) * 1000); }
    static long tetherCd() { return (long) (ModTune.f("police.tether_cd_s", TETHER_CD_MS / 1000f, 3f, 120f) * 1000); }
    static float dashMult() { return ModTune.f("ccef.dash_mult", DASH_MULT, 1f, 4f); }
    static long dashMs() { return (long) (ModTune.f("ccef.dash_s", DASH_MS / 1000f, 0.1f, 3f) * 1000); }
    static long dashCd() { return (long) (ModTune.f("ccef.dash_cd_s", DASH_CD_MS / 1000f, 2f, 120f) * 1000); }

    // ================================================================== pure rules (VELITE)
    /** Drawn and hit size factor of a police hull of class {@code cls}; {@code ccef} adds the CCEF factor on top. */
    static float sizeMult(int cls, boolean ccef, float fr, float de, float cc) {
        float m = cls == ModShips.FRIGATE ? fr : cls == ModShips.DESTROYER ? de : 1f;
        if (ccef && (cls == ModShips.FRIGATE || cls == ModShips.DESTROYER)) m *= cc;
        return m;
    }

    static float sizeMult(int cls, boolean ccef) {
        return sizeMult(cls, ccef, sizeFrigate(), sizeDestroyer(), sizeCcef());
    }

    /**
     * Fire gate of an elite Sentry: true = hold this shot. {@code st} = {lockStart, lastCall} (-1 = none). A volley after
     * LOCK_RESET_MS of silence first shows the lock line for LOCK_MS; while it keeps firing nothing is held.
     */
    static boolean hold(long[] st, long now, long lockMs, long resetMs) {
        if (st[0] < 0 || now - st[1] > resetMs) st[0] = now;
        st[1] = now;
        return now - st[0] < lockMs;
    }

    /** Dash trigger: target beyond gun range and moving away (velocity has a positive part along sentry -> target). */
    static boolean runs(float sx, float sy, float tx, float ty, float tvx, float tvy, float range) {
        float dx = tx - sx, dy = ty - sy;
        float d2 = dx * dx + dy * dy;
        if (d2 <= range * range) return false;
        return dx * tvx + dy * tvy > 0;
    }

    /** Slow applied on top of a running one: the strongest wins, never stacked. */
    static float slow(float cur, long curLeft, float add) {
        return curLeft > 0 ? Math.min(cur, add) : add;
    }

    // ================================================================== per ship
    static final class S {
        final boolean ccef;
        boolean forceS5;
        final long[] lock = {-1, -1};   // game ms
        long tetherReady, dashReady, dashLeft;
        float dvx, dvy;
        final float[] tx = new float[TRAIL_N], ty = new float[TRAIL_N], tr = new float[TRAIL_N];
        int tn, ti;
        long trailAcc;
        boolean artDone;
        S(boolean ccef) { this.ccef = ccef; }
    }

    private static final Map<Element, S> sentries = Collections.synchronizedMap(new WeakHashMap<Element, S>());
    /** Police hulls drawn above their class band keep their class (ModV35.enemyClass). */
    private static final Map<Element, Integer> kept = Collections.synchronizedMap(new WeakHashMap<Element, Integer>());
    private static long clock;   // game ms (ModCaps.tick), pauses with the game

    static void keepClass(Element e, int cls) { kept.put(e, cls); }

    /** ModV35.enemyClass: the class a resized police hull keeps (-1 = none). */
    static int keptClass(Element e) {
        Integer c = kept.get(e);
        return c == null ? -1 : c;
    }

    /** ModPolice.build: a built police / CCEF hull (after its stats are set). */
    static void built(Ennemis e, String art, boolean ccef) {
        try {
            if (!SENTRY.equals(art) || !(e instanceof ModFleet.Fighter)) { sentries.remove(e); return; }
            S s = new S(ccef);
            s.forceS5 = ModDev.testFlag("corsair_elite_s5");
            sentries.put(e, s);
            art(e, s);
            ModPolice.log("elite sentry built ccef=" + ccef + " s5=" + stage5(e, s));
        } catch (Throwable t) {
            // a plain police hull
        }
    }

    /** Pooled / dead hulls drop their state (ModPolice.unvisual). */
    static void forget(Element e) {
        sentries.remove(e);
        kept.remove(e);
    }

    /** Sector change (ModPolice.enter). */
    static void clear() {
        sentries.clear();
        kept.clear();
        tether = null;
        pendingBanner = 0;
    }

    private static boolean stage5(Element e, S s) {
        return s.forceS5 || ModV35.enemyStage(e) >= 5;
    }

    /** The Spartan police Sentry at stage 5 (not CCEF). */
    static boolean eliteSentry(Element e) {
        S s = e == null ? null : sentries.get(e);
        return s != null && !s.ccef && stage5(e, s);
    }

    static boolean ccefSentry(Element e) {
        S s = e == null ? null : sentries.get(e);
        return s != null && s.ccef;
    }

    /** GPT's s5 Sentry art (police or CCEF) on the hull when it ships; else the current art stays. */
    private static void art(Ennemis e, S s) {
        if (s.artDone || !stage5(e, s)) return;
        s.artDone = true;
        ModFleet.Fighter f = (ModFleet.Fighter) e;
        Texture t = ModArt.lazyTex((s.ccef ? "ccef_" : "pol_") + SENTRY + "_stage5");
        if (t == null || f.d == null || f.d.dimensions == null) return;
        f.d = new ModArt.Art(new Vector2(f.d.dimensions.x, f.d.dimensions.y), t, false);
        ModArt.prefetch(t);
    }

    // ================================================================== lock line (ModFleet.Fighter.shoot)
    /** True = the Sentry holds this shot (lock line still building). */
    static boolean holdFire(Ennemis e) {
        try {
            if (e.nextShootAlowed > 0) return false;   // stock shoot() would not fire anyway
            S s = sentries.get(e);
            if (s == null || s.ccef || !stage5(e, s)) return false;
            return hold(s.lock, clock, LOCK_MS, LOCK_RESET_MS);
        } catch (Throwable t) {
            return false;
        }
    }

    // ================================================================== wave / landing banners
    /** ModPolice.wave: ships of one wave; true when an elite Sentry flies in it (banner + siren, once per wave). */
    static void policeWave(PlayerShip ps, ArrayList<Ennemis> made) {
        try {
            for (Ennemis e : made) {
                if (!eliteSentry(e)) continue;
                ModTitanAI.banner(ModLang.tr("ELITE PURSUIT"), 1.0f, 0.3f, 0.3f, 3200);
                ModSound.play("elite_siren", 1.0f, 1.0f, 2500);
                ModPolice.log("elite pursuit");
                return;
            }
        } catch (Throwable t) {
            // no banner
        }
    }

    private static int pendingBanner;

    /** ModCcef landing: one CCEF ship placed on the field; a Sentry gets its own warp-in shockwave. */
    static void ccefLanded(Ennemis e) {
        try {
            if (!ccefSentry(e)) return;
            float sz = e.getPhysicDimension().x / 0.7f;
            ModLive.fx(fx("fx_ccef_warpin_ring", "fx_shock"), 1, 1, e.position.x, e.position.y, sz * 5f, 700, ModCcef.R, ModCcef.G, ModCcef.B, true);
            ModFx.part("fx_glow", e.position.x, e.position.y, 0, 0, 450, sz * 0.8f, sz * 2.4f, ModCcef.R, ModCcef.G, ModCcef.B, 0.9f, true, true);
            pendingBanner++;
            ModPolice.log("ccef sentry shockwave");
        } catch (Throwable t) {
            // no shockwave
        }
    }

    /** ModCcef landing done: TERMINATION SQUAD when it brought a Sentry. */
    static void ccefLandingDone() {
        if (pendingBanner <= 0) return;
        pendingBanner = 0;
        try {
            ModTitanAI.banner(ModLang.tr("TERMINATION SQUAD"), ModCcef.R, ModCcef.G, ModCcef.B, 3200);
            ModPolice.log("ccef termination squad");
        } catch (Throwable t) {
            // no banner
        }
    }

    // ================================================================== tether harpoon
    private static Ennemis tether;        // the Sentry whose harpoon is out (one at a time)
    private static Element tetherOn;
    private static long tetherHitAt, tetherEnd;
    private static boolean tetherHit;

    /** Per frame (ModCaps.tick, after ModCcef.tick). */
    static void tick(PlayerShip ps, long j) {
        clock += Math.max(0, j);
        try {
            test(ps);
            if (tether != null) tetherStep(ps);
            if (sentries.isEmpty() || ps == null || ps.removed || ps.isDocked) return;
            Object[] ks;
            synchronized (sentries) { ks = sentries.keySet().toArray(); }
            for (Object o : ks) {
                Element e = (Element) o;
                if (e == null) continue;
                S s = sentries.get(e);
                if (s == null) continue;
                if (e.removed || e.life <= 0) continue;
                if (!s.artDone && e instanceof Ennemis) art((Ennemis) e, s);
                trailSample(e, s, j);
                if (!s.ccef && tether == null && stage5(e, s) && e instanceof Ennemis) tryTether(ps, (Ennemis) e, s);
            }
        } catch (Throwable t) {
            // skip a frame
        }
    }

    private static void tryTether(PlayerShip ps, Ennemis e, S s) {
        if (clock < s.tetherReady || e.attackTarget != ps || ps.life <= 0) return;
        if (ModView.outside(e)) return;   // never from off screen
        if (e.position.distance(ps.position) > e.distanceShoot) return;
        s.tetherReady = clock + tetherCd();
        tether = e;
        tetherOn = ps;
        tetherHit = false;
        tetherHitAt = clock + HARPOON_FLIGHT_MS;
        tetherEnd = tetherHitAt + tetherMs();
        ModSound.play("wpn_rail", 0.6f, 1.5f, 300);
        ModPolice.log("tether fired");
    }

    private static void tetherStep(PlayerShip ps) {
        Ennemis e = tether;
        if (e == null) return;
        if (e.removed || e.life <= 0 || tetherOn == null || tetherOn.removed || clock >= tetherEnd || ps == null || tetherOn != ps) {
            tether = null;   // the cable snaps (the slow already applied runs out on its own)
            return;
        }
        if (!tetherHit && clock >= tetherHitAt) {
            tetherHit = true;
            float v = tetherSlow();
            int left = (int) Math.max(0, tetherEnd - clock);
            ps.alterationSnareValue = slow(ps.alterationSnareValue, ps.alterationSnareDuree, v);
            ps.alterationSnareDuree = Math.max(ps.alterationSnareDuree, left);
            for (int k = 0; k < 10; k++) {   // snag spark on the hull
                float a = (float) (Math.random() * Math.PI * 2), sp = 300 + (float) Math.random() * 500;
                ModFx.part("fx_spark", ps.position.x, ps.position.y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 260, 24, 6, 1f, 0.75f, 0.4f, 1f, true, true);
                ModFx.lastStretch(0.04f);
            }
            ModFx.part(fx("fx_police_snag_spark", "fx_glow"), ps.position.x, ps.position.y, 0, 0, 320, 90, 200, 1f, 0.55f, 0.4f, 0.95f, true, true);
            Mod.floatText(ps, ModLang.tr("TETHERED"), 1.0f, 0.4f, 0.35f);
            ModSound.play("hull_breach", 0.5f, 1.6f, 400);
            ModPolice.log("tether hit");
        }
    }

    // ================================================================== dash (ModCcef.ai, after its steering)
    static void dash(Ennemis e, long j) {
        try {
            S s = sentries.get(e);
            if (s == null || !s.ccef) return;
            Element tg = e.attackTarget;
            if (tg == null || tg.removed || !(tg.isPlayer || tg == ModLan.proxy)) { s.dashLeft = 0; return; }
            float v = 6f * ModCcef.speed() * dashMult();   // ModCcef.steer cap (per 10 ms) x 2
            if (s.dashLeft > 0) {
                s.dashLeft -= j;
                e.speed.set(s.dvx * v, s.dvy * v);
                return;
            }
            if (clock < s.dashReady) return;
            if (!runs(e.position.x, e.position.y, tg.position.x, tg.position.y, tg.speed.x, tg.speed.y, e.distanceShoot)) return;
            // cut-off point: where the target will be at the end of the dash
            float steps = dashMs() / 10f;
            float cx = tg.position.x + tg.speed.x * steps - e.position.x, cy = tg.position.y + tg.speed.y * steps - e.position.y;
            float d = Math.max(1f, (float) Math.sqrt(cx * cx + cy * cy));
            s.dvx = cx / d;
            s.dvy = cy / d;
            s.dashLeft = dashMs();
            s.dashReady = clock + dashMs() + dashCd();
            e.speed.set(s.dvx * v, s.dvy * v);
            String db = fx("fx_ccef_dash_burst", null);
            if (db != null) {   // Gemini dash burst, motion up = along the dash
                ModFx.part(db, e.position.x, e.position.y, 0, 0, 420, 140, 260, ModCcef.R, ModCcef.G, ModCcef.B, 0.9f, true, true);
                ModFx.lastSpin((float) Math.toDegrees(Math.atan2(s.dvy, s.dvx)) - 90f, 0);
            } else ModFx.part("fx_glow", e.position.x, e.position.y, 0, 0, 300, 60, 220, ModCcef.R, ModCcef.G, ModCcef.B, 0.8f, true, true);
            ModPolice.log("ccef dash");
        } catch (Throwable t) {
            // stock steering
        }
    }

    // ================================================================== emulator test
    private static long testAt;

    /**
     * Emulator only: /data/local/tmp/corsair_elite_flee makes the player bolt away from the nearest CCEF Sentry every 4 s
     * (jump to 600 beyond its gun range, moving away), so the dash can be seen. corsair_elite_s5 (read at build) makes every
     * Sentry count as stage 5.
     */
    private static void test(PlayerShip ps) {
        if (clock - testAt < 4000 || ps == null || ps.removed) return;
        testAt = clock;
        if (!ModDev.testFlag("corsair_elite_flee")) return;
        Element best = null;
        float bd = Float.MAX_VALUE;
        Object[] ks;
        synchronized (sentries) { ks = sentries.keySet().toArray(); }
        for (Object o : ks) {
            Element e = (Element) o;
            S s = e == null ? null : sentries.get(e);
            if (s == null || !s.ccef || e.removed || e.life <= 0) continue;
            float d = e.position.distance(ps.position);
            if (d < bd) { bd = d; best = e; }
        }
        if (best == null) return;
        float dx = ps.position.x - best.position.x, dy = ps.position.y - best.position.y;
        float d = Math.max(1f, (float) Math.sqrt(dx * dx + dy * dy));
        float out = ((Ennemis) best).distanceShoot + 600f - d;   // just out of its gun range (sc-elite3: +1800 every 4 s outran it for good)
        if (out > 0) ps.position.add(dx / d * out, dy / d * out);
        try { ps.updateSapCoords(); } catch (Throwable t) { /* next frame */ }
        ps.speed.set(dx / d * 6f, dy / d * 6f);
        ModPolice.log("elite test flee d=" + Math.round(d) + " range=" + Math.round(((Ennemis) best).distanceShoot) + " dashIn=" + Math.max(0, sentries.get(best).dashReady - clock));
    }

    // ================================================================== visuals
    private static void trailSample(Element e, S s, long j) {
        if (!s.ccef) return;
        float cap = 6f * ModCcef.speed();
        float sp = (float) Math.sqrt(e.speed.x * e.speed.x + e.speed.y * e.speed.y);
        boolean on = s.dashLeft > 0 || sp >= cap * TRAIL_SPEED;
        s.trailAcc += j;
        if (s.trailAcc < TRAIL_STEP_MS) return;
        s.trailAcc = 0;
        if (!on) { if (s.tn > 0) s.tn--; return; }   // fades out one ghost per step
        s.tx[s.ti] = e.position.x;
        s.ty[s.ti] = e.position.y;
        s.tr[s.ti] = e.spin;
        s.ti = (s.ti + 1) % TRAIL_N;
        if (s.tn < TRAIL_N) s.tn++;
    }

    /** ModPolice.under (before the hull): the CCEF after-image trail. */
    static void under(Element e) {
        S s = sentries.get(e);
        if (s == null || !s.ccef || s.tn == 0 || e.removed) return;
        try {
            Drawable d = e.getDrawableObject();
            if (d == null || d.myTexture == null || d.dimensions == null) return;
            for (int k = 1; k <= s.tn; k++) {   // newest first, fading
                int i = ((s.ti - k) % TRAIL_N + TRAIL_N) % TRAIL_N;
                float a = 0.45f * (1f - (k - 1f) / TRAIL_N);
                ModFx.sprTex(d.myTexture, s.tx[i], s.ty[i], d.dimensions.x, d.dimensions.y, s.tr[i], ModCcef.R, ModCcef.G, ModCcef.B, a, true, 0, 0, 1, 1);
            }
        } catch (Throwable t) {
            // no trail
        }
    }

    private static final Vector2 lb = new Vector2();

    /** Gemini effect art (asset pack art-N, work/packart/modart) once it is on the GPU, else the stock effect. */
    static String fx(String gemini, String fallback) {
        try { return ModArt.ready(gemini) != null ? gemini : fallback; } catch (Throwable t) { return fallback; }
    }

    /** ModPolice.lights (after the hull): true = drew the elite strobe (the regular light bar is skipped). */
    static boolean over(Element e, float sz) {
        S s = sentries.get(e);
        if (s == null || e.removed) return false;
        try {
            if (e == tether && tetherOn != null) cable(e);
            if (s.ccef || !stage5(e, s)) return false;
            lockLine(e, s);
            long t = System.currentTimeMillis() % STROBE_MS;
            boolean redHalf = t < STROBE_MS / 2;
            boolean on = (t % (STROBE_MS / 4)) < STROBE_MS / 6;
            float w = Math.max(48f, sz * 0.3f);
            ModFx.local(e.position, e.spin, -sz * 0.12f, -sz * 0.05f, lb);
            String fl = fx("fx_police_strobe_flare", "fx_core"), so = fx("fx_police_strobe_soft", "fx_glow");
            ModFx.spr(fl, lb.x, lb.y, w, w, 0, 1f, 0.1f, 0.08f, redHalf && on ? 1f : 0.15f, true);
            if (redHalf && on) ModFx.spr(so, lb.x, lb.y, w * 2.6f, w * 2.6f, 0, 1f, 0.15f, 0.1f, 0.55f, true);
            ModFx.local(e.position, e.spin, sz * 0.12f, -sz * 0.05f, lb);
            ModFx.spr(fl, lb.x, lb.y, w, w, 0, 0.12f, 0.35f, 1f, !redHalf && on ? 1f : 0.15f, true);
            if (!redHalf && on) ModFx.spr(so, lb.x, lb.y, w * 2.6f, w * 2.6f, 0, 0.15f, 0.4f, 1f, 0.55f, true);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void lockLine(Element e, S s) {
        if (!(e instanceof Ennemis) || s.lock[0] < 0 || clock - s.lock[1] > LOCK_SHOW_MS) return;
        Element tg = ((Ennemis) e).attackTarget;
        if (tg == null || tg.removed) return;
        float k = Math.min(1f, (clock - s.lock[0]) / (float) LOCK_MS);   // brightens as the lock completes
        ModFx.strip(fx("fx_police_lock_line_strip", "fx_beam"), e.position.x, e.position.y, tg.position.x, tg.position.y, 10f, 1f, 0.08f, 0.06f, 0.35f + 0.55f * k, true);
        ModFx.line(e.position.x, e.position.y, tg.position.x, tg.position.y, 1f, 0.15f, 0.1f, 0.5f + 0.5f * k);
    }

    private static void cable(Element e) {
        Element p = tetherOn;
        float x2 = p.position.x, y2 = p.position.y;
        if (!tetherHit) {   // harpoon in flight
            float k = 1f - Math.max(0, tetherHitAt - clock) / (float) HARPOON_FLIGHT_MS;
            x2 = e.position.x + (x2 - e.position.x) * k;
            y2 = e.position.y + (y2 - e.position.y) * k;
            String hh = fx("fx_police_harpoon_head", null);
            if (hh != null) ModFx.spr(hh, x2, y2, 60, 60, (float) Math.toDegrees(Math.atan2(y2 - e.position.y, x2 - e.position.x)) - 90f, 1f, 0.9f, 0.75f, 1f, true);
            else ModFx.spr("fx_core", x2, y2, 34, 34, 0, 1f, 0.85f, 0.6f, 1f, true);
        }
        float wob = (float) Math.sin(clock / 40.0) * 0.15f;
        ModFx.strip(fx("fx_police_tether_strip", "fx_beamcore"), e.position.x, e.position.y, x2, y2, 14f, 0.75f, 0.8f, 0.9f, 0.65f + wob, true);
        ModFx.line(e.position.x, e.position.y, x2, y2, 0.9f, 0.95f, 1f, 0.9f);
    }
}
