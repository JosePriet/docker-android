package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * FX batch 1 (owner picks 2026-12-14, space-corsair/proposals/visual-fx/FINAL-PLAN.md; the owner's notes win over the radio
 * picks). Visual only: nothing here changes damage, speed, shields or any other number.
 * 1 Shield (pick C): the player's shell is in ModShield (dent on impact, sequential break from the impact point, shards on
 *   Battleship+). Here: big NPC shields (ModV34 bigShield) get the same ripple at the impact point and the same break wave.
 * 2 Engine (pick B): a ring pops ONCE per sector, the moment the player's ship first goes past the top speed it reaches
 *   without boosters (learnt from flight, there is no stat for it); after that a faint ring stays behind the engines while
 *   the ship is above that speed. Cruiser and bigger hulls steer with thin short side trails (bow and stern thrusters)
 *   instead of the vent puffs.
 * 3 Hull glow and damage (pick C): lights turn to red emergency lighting under 25% hull, a blinking fault light under 12%;
 *   glowing seams appear along the hull's own wreck break lines (ModWreckData pieces), brighter on the side the damage
 *   comes from and coloured by the damage family; burn (scorch) decals only when heat-producing weapons did the damage;
 *   barrel glow builds only on mounts that fire in a continuous cycle (shots under CONT_MS apart; 1-2 s guns never heat).
 * Quality: Low = none of it (except the emergency light tint, which costs nothing); Medium = seams and steering trails,
 * no shards; High = all. Every added glow is ModFx.cosmetic (the batch 0 cap may drop it).
 */
public final class ModShipFx {
    private ModShipFx() {}

    private static final Vector2 tv = new Vector2(), tv2 = new Vector2();

    static boolean on() {
        return ModVfx.quality() != ModVfx.LOW;
    }

    // ================================================================== 1 big NPC shields
    /** Break wave length (ms): the shell goes from the impact point round both sides to the opposite point. */
    static final long BREAK_MS = 650;
    static final long RIPPLE_MS = 520;
    static final int RIM_N = 12;
    // A pooled ship gets a new Sh on every spawn. Never carry a prior shell's hit, direction or break over.
    private static final Map<ModV34.Sh, Shell> SH = Collections.synchronizedMap(new WeakHashMap<ModV34.Sh, Shell>());

    static final class Shell {
        float frac, hitDeg, breakDeg, strength;
        long hitAt = Long.MIN_VALUE / 4, breakAt = Long.MIN_VALUE / 4;

        boolean ripple(long now) { return now >= hitAt && now - hitAt < RIPPLE_MS; }
        boolean breaking(long now) { return now >= breakAt && now - breakAt < BREAK_MS + 200; }

        void update(float charge, float spin, long now) {
            if (frac > 0 && charge <= 0) {
                breakAt = now;
                breakDeg = ripple(now) ? hitDeg : spin;
            }
            frac = charge;
        }
    }

    static Shell shell(Element e, boolean create) {
        ModV34.Sh shield = ModV34.bigShield.get(e);
        if (shield == null) return null;
        Shell s = SH.get(shield);
        if (s == null && create) { s = new Shell(); SH.put(shield, s); }
        return s;
    }

    /** Break time of a rim point (ms after the collapse): 0 at the impact point, BREAK_MS at the opposite point. */
    static float breakAt(float pointDeg, float hitDeg) {
        return Math.abs(ModLive.normDelta(pointDeg - hitDeg)) / 180.0f * BREAK_MS;
    }

    /** ModLive.hit for a non-player target: remembers where a big NPC shield was hit. */
    static void npcHit(Element t, Vector2 at, float dmg) {
        if (t == null || at == null || t.isPlayer) return;
        Shell s = shell(t, false);
        if (s == null) return;   // only shields that ModV34.shieldDraw has seen
        s.hitDeg = Element.normalizeSpin(((float) Math.toDegrees(t.position.getAngularWithInRad(at))) % 360.0f + 90.0f);
        s.hitAt = System.nanoTime() / 1000000L;
        s.strength = Math.min(1.0f, Math.max(0.25f, dmg / Math.max(1.0f, t.maxLife * 0.03f)));
    }

    /** ModV34.shieldDraw, every frame for a big NPC shield (frac = charge left, 0 when down). */
    static void npcShield(Element e, float side, float frac) {
        Shell s = shell(e, true);
        if (s == null) return;
        long now = System.nanoTime() / 1000000L;
        s.update(frac, e.spin, now);
        if (!on()) return;
        float rad = side * 1.15f * 0.5f;
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;
        try {
            if (frac > 0 && s.ripple(now)) {
                float k = (now - s.hitAt) / (float) RIPPLE_MS;
                tv.set(0, -rad * 0.97f).applyRotatation(Math.toRadians(s.hitDeg)).add(e.position);
                ModFx.spr("shield_ripple", tv.x, tv.y, side * (0.3f + 0.18f * k), side * (0.3f + 0.18f * k), s.hitDeg,
                    0.45f, 0.75f, 1.0f, (1 - k) * (1 - k) * (0.5f + 0.45f * s.strength), true);
            }
            if (frac <= 0 && s.breaking(now)) {
                float a = now - s.breakAt;
                for (int i = 0; i < RIM_N; i++) {
                    float deg = s.breakDeg + i * (360.0f / RIM_N);
                    float bt = breakAt(deg, s.breakDeg);
                    float l = a - bt;
                    if (l < -BREAK_MS) continue;
                    float al = l < 0 ? 0.35f : l < 160 ? 0.9f * (1 - l / 160.0f) : 0;   // lit, flash as it breaks, gone
                    if (al <= 0.01f) continue;
                    tv.set(0, -rad).applyRotatation(Math.toRadians(deg)).add(e.position);
                    ModFx.spr("shield_ripple", tv.x, tv.y, side * 0.3f, side * 0.3f, deg, 0.45f, 0.75f, 1.0f, al, true);
                }
            }
        } catch (Throwable t) {
            // cosmetic
        } finally {
            ModFx.cosmetic = was;
        }
    }

    // ================================================================== 2 engine
    /** Above the learnt non-boost top speed by this factor counts as "past the cap". */
    static final float OVER = 1.08f;
    /** Non-boost speed must have been seen this long (ms of flight) before the cap is trusted. */
    static final long LEARN_MS = 1500;
    /** After a boost the ship coasts down from boosted speed: no learning for this long (ms). */
    static final long COAST_MS = 3000;
    private static float cap, lastV;
    private static long learnt, sinceBoost = Long.MAX_VALUE / 2;
    private static Object capSpec;
    private static boolean popped;   // ring already fired in this sector

    /** Sector change (ModCaps level change): the ring may fire once more. */
    static void onLevel() {
        popped = false;
    }

    /** Learns the top speed reached without boosters. Returns true on the frame the ring should pop. Pure (tested). */
    static boolean speedStep(float v, boolean boost, long dtMs) {
        lastV = v;
        if (!boost) {
            sinceBoost += dtMs;
            if (sinceBoost < COAST_MS) return false;   // still coasting down from a boost: not the cruise top speed
            if (v > cap) cap = v;
            if (v > 1) learnt += dtMs;
            return false;
        }
        sinceBoost = 0;
        if (popped || learnt < LEARN_MS || cap <= 1) return false;
        if (v > cap * OVER) { popped = true; return true; }
        return false;
    }

    static boolean overCap() {
        return popped && cap > 1 && lastV > cap * OVER;
    }

    static void resetEngine() {
        cap = 0; lastV = 0; learnt = 0; popped = false; sinceBoost = Long.MAX_VALUE / 2;
    }

    /** ModCaps.drawOver, after the engine ribbon: the once-per-sector ring and the steady ring while over the cap. */
    static void engine(PlayerShip ps, float sz, float r, float g, float b, long dtMs) {
        try {
            if (ps.shipSpec != capSpec) { capSpec = ps.shipSpec; boolean p = popped; resetEngine(); popped = p; }
            float v = ps.speed == null ? 0 : (float) Math.sqrt(ps.speed.x * ps.speed.x + ps.speed.y * ps.speed.y);
            boolean pop = speedStep(v, ps.isBoosterEnabled, Math.min(100, Math.max(0, dtMs)));
            if (!on()) return;
            ModFx.local(ps.position, ps.spin, 0, sz * 0.5f, tv);
            boolean was = ModFx.cosmetic;
            ModFx.cosmetic = true;
            try {
                if (pop) {
                    ModVfx.particleRing("fx_ring", tv.x, tv.y, sz * 0.25f, sz * 1.5f, 480, new float[]{r, g, b}, 0.85f);
                    ModFx.part("fx_glow", tv.x, tv.y, 0, 0, 260, sz * 0.4f, sz * 0.9f, r, g, b, 0.6f, true, false);
                } else if (overCap()) {
                    float pulse = 0.75f + 0.25f * (float) Math.sin(System.currentTimeMillis() / 90.0d);
                    ModFx.spr("fx_ring", tv.x, tv.y, sz * 0.34f, sz * 0.34f, ps.spin, r, g, b, 0.28f * pulse, true);
                    ModFx.local(ps.position, ps.spin, 0, sz * 0.62f, tv2);
                    ModFx.spr("fx_ring", tv2.x, tv2.y, sz * 0.22f, sz * 0.22f, ps.spin, r, g, b, 0.18f * pulse, true);
                }
            } finally {
                ModFx.cosmetic = was;
            }
        } catch (Throwable t) {
            // cosmetic
        }
    }

    // per element smoothed turn rate (deg per frame)
    private static final Map<Element, float[]> TURN = Collections.synchronizedMap(new WeakHashMap<Element, float[]>());

    /** Cruiser and bigger (size class 2+) steer with thin trails; smaller hulls keep the vent puffs. */
    static boolean steers(Element e) {
        return ModScars.cls(e) >= 2 && on();   // Low keeps the vent puffs
    }

    /** ModLive.damage: thin, short side trails at the bow and stern thrusters while the hull turns (dl = spin change). */
    static void steer(Element e, float w, float dl) {
        float[] s = TURN.get(e);
        if (s == null) { s = new float[1]; TURN.put(e, s); }
        s[0] = s[0] * 0.8f + dl * 0.2f;
        float k = Math.min(1.0f, (Math.abs(s[0]) - 0.35f) / 1.6f);
        if (k <= 0 || !on()) return;
        float side = s[0] >= 0 ? 1 : -1;
        float len = w * (0.06f + 0.08f * k), width = Math.max(3, w * 0.016f);
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;
        try {
            thruster(e, side * w * 0.2f, -w * 0.32f, side, len, width, k);    // bow pushes one way
            thruster(e, -side * w * 0.2f, w * 0.3f, -side, len, width, k);    // stern the other way
        } catch (Throwable t) {
            // cosmetic
        } finally {
            ModFx.cosmetic = was;
        }
    }

    private static void thruster(Element e, float lx, float ly, float dir, float len, float width, float k) {
        ModFx.local(e.position, e.spin, lx, ly, tv);
        ModFx.local(e.position, e.spin, lx + dir * len, ly, tv2);
        float fl = 0.8f + 0.2f * (float) Math.random();
        String t = ModArt.ready("fx_tail_laser_strip") != null ? "fx_tail_laser_strip" : "fx_beam";
        ModFx.strip(t, tv.x, tv.y, tv2.x, tv2.y, width, 0.7f, 0.85f, 1.0f, 0.55f * k * fl, true);
    }

    // ================================================================== 3 hull glow and damage
    static final float EMERGENCY = 0.25f, FAULT = 0.12f;

    /** Light tint under EMERGENCY (red emergency lighting, slow pulse); null = normal. Pure (tested). */
    private static final float[] EMG = {1.0f, 0.2f, 0.15f, 0};

    static float[] emergency(float hp, long t, float ph) {
        if (hp >= EMERGENCY) return null;
        EMG[3] = 0.5f + 0.35f * (float) Math.sin(t / 420.0d + ph);   // reused array: read it at once (draw thread only)
        return EMG;
    }

    // ================================================================== 4 boost tint (EVE touch, PARTS-PLAN "hull tint shifts under boost")
    /** Ease time of the boost tint, ms (in and out). */
    static final float BOOST_TINT_MS = 300f;
    private static float boostK;
    private static long boostT;

    /** v50: 0..1 boost tint of the player's hull, easing toward 1 while the booster burns and back to 0 after. Pure step (tested). */
    static float boostStep(float k, boolean on, long dtMs) {
        float d = Math.max(0, Math.min(100, dtMs)) / BOOST_TINT_MS;
        k += on ? d : -d;
        return k < 0 ? 0 : k > 1 ? 1 : k;
    }

    /** Draw thread: the player's current boost tint (one call per frame from ModLive.layers). */
    static float boostTint(boolean on, long t) {
        long dt = boostT == 0 ? 0 : t - boostT;
        boostT = t;
        boostK = boostStep(boostK, on, dt);
        return boostK;
    }

    /** Families whose hits make heat (burn marks): rail, artillery, blaster, disintegrator, laser, missile, lance. */
    static boolean heat(int fam) {
        return fam >= 0 && fam < ModScars.NFAM && ModScars.HOT_MS[fam] > 0 && fam != ModScars.SPINES;
    }

    /** Share of the recorded damage from heat-producing families (0 when nothing is recorded). */
    static float heatShare(Element e) {
        ModScars.State s = ModScars.state(e);
        if (s == null) return 0;
        float h = 0, all = 0;
        for (int f = 0; f < ModScars.NFAM; f++) { all += s.share[f]; if (heat(f)) h += s.share[f]; }
        return all > 0 ? h / all : 0;
    }

    /** Burn decals (scorch) only when at least this share of the damage was heat. */
    static final float BURN_SHARE = 0.25f;

    static boolean burns(Element e) {
        return !on() || heatShare(e) >= BURN_SHARE;   // Low: decals as before
    }

    // ---------------- seams along the wreck break lines
    private static final java.util.HashMap<String, float[]> SEAMS = new java.util.HashMap<String, float[]>();
    static final int MAX_SEAMS = 6;

    /** Seam lines {u1, v1, u2, v2, ...} on the hull canvas: the overlaps of neighbouring wreck pieces. Empty if no data. */
    static float[] seams(String art) {
        String w = ModWreck.wreckArt(art);
        if (w == null) return new float[0];
        float[] r = SEAMS.get(w);
        if (r != null) return r;
        ModWreckData.Hull h = ModWreckData.HULLS.get(w);
        r = h == null ? new float[0] : seamsOf(h.variants);
        SEAMS.put(w, r);
        return r;
    }

    /** Pure (tested): for each pair of pieces in a variant whose boxes overlap, a line through the overlap along its long side. */
    static float[] seamsOf(ModWreckData.Piece[][] variants) {
        float[] out = new float[MAX_SEAMS * 4];
        int n = 0;
        for (ModWreckData.Piece[] ps : variants) {
            for (int i = 0; i < ps.length && n < MAX_SEAMS; i++) for (int j = i + 1; j < ps.length && n < MAX_SEAMS; j++) {
                float[] a = ps[i].canvas, b = ps[j].canvas;
                float u0 = Math.max(a[0], b[0]), v0 = Math.max(a[1], b[1]), u1 = Math.min(a[2], b[2]), v1 = Math.min(a[3], b[3]);
                if (u1 <= u0 || v1 <= v0) continue;
                float cu = (u0 + u1) / 2, cv = (v0 + v1) / 2;
                float[] s = (u1 - u0) >= (v1 - v0) ? new float[]{u0, cv, u1, cv} : new float[]{cu, v0, cu, v1};
                boolean dup = false;
                for (int k = 0; k < n && !dup; k++) {
                    float mu = (out[4 * k] + out[4 * k + 2]) / 2, mv = (out[4 * k + 1] + out[4 * k + 3]) / 2;
                    dup = Math.abs(mu - cu) < 0.06f && Math.abs(mv - cv) < 0.06f;
                }
                if (dup) continue;
                System.arraycopy(s, 0, out, 4 * n, 4);
                n++;
            }
        }
        return java.util.Arrays.copyOf(out, n * 4);
    }

    // per element: 0 hit u (EMA), 1 hit v, 2 last family, 3 hits seen
    private static final Map<Element, float[]> HIT = Collections.synchronizedMap(new WeakHashMap<Element, float[]>());

    /** ModScars.damage: where on the hull canvas the damage lands (u, v) and which family; a running average keeps the side. */
    static void hitAt(Element e, Vector2 at, int fam) {
        Drawable d = e.getDrawableObject();
        if (d == null || at == null) return;
        float W = ModScars.dimW(d), H = ModScars.dimH(d);
        if (W <= 0 || H <= 0) return;
        tv.set(at.x - e.position.x, at.y - e.position.y).applyRotatation(-Math.toRadians(e.spin));
        float u = Math.max(0, Math.min(1, tv.x / W + 0.5f)), v = Math.max(0, Math.min(1, tv.y / H + 0.5f));
        float[] s = HIT.get(e);
        if (s == null) { s = new float[]{u, v, fam, 0}; HIT.put(e, s); }
        s[0] = s[0] * 0.7f + u * 0.3f;
        s[1] = s[1] * 0.7f + v * 0.3f;
        s[2] = fam;
        s[3]++;
    }

    /** Seam strength for a seam centred at (cu, cv): grows as the hull drops below 60%, brighter near the hits. Pure (tested). */
    static float seamK(float hp, float cu, float cv, float hu, float hv) {
        if (hp >= 0.6f) return 0;
        float base = Math.min(1.0f, (0.6f - hp) / 0.45f);
        float du = cu - hu, dv = cv - hv;
        float d = (float) Math.sqrt(du * du + dv * dv);
        return base * (0.3f + 0.7f * Math.max(0, 1 - d / 0.55f));
    }

    /** Seam colour per family: heat families glow hot orange, arc cyan, acid green, kinetic (autocannon, flak) dull red. */
    private static final float[] RGB_REAVER = {1.0f, 0.12f, 0.06f};
    private static final float[] RGB_ARC = {0.5f, 0.8f, 1.0f}, RGB_ACID = {0.55f, 1.0f, 0.35f}, RGB_KIN = {0.9f, 0.3f, 0.15f};

    static float[] seamRgb(int fam) {
        if (fam == ModScars.ARC) return RGB_ARC;
        if (fam == ModScars.SPINES) return RGB_ACID;
        if (heat(fam)) return ModScars.HOT_RGB[fam];
        return RGB_KIN;
    }

    /** ModScars.draw (Medium and High): seams over the hull. W, H = hull canvas size. */
    static void drawSeams(Element e, Drawable d, float W, float H, float hp, float alpha) {
        if (hp >= 0.6f) return;
        float[] sm = seams(ModArt.artOf(d.myTexture));
        if (sm.length == 0) return;
        float[] h = HIT.get(e);
        float hu = h == null ? 0.5f : h[0], hv = h == null ? 0.5f : h[1];
        int fam = h == null ? -1 : (int) h[2];
        float[] c = ModFactionFx.reaverHot(e) ? RGB_REAVER : seamRgb(fam);   // batch 2 #6 C: Reaver s5 red-hot seams
        long t = System.currentTimeMillis();
        float width = Math.max(4, Math.max(W, H) * 0.022f);
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;
        try {
            for (int i = 0; i + 3 < sm.length; i += 4) {
                float cu = (sm[i] + sm[i + 2]) / 2, cv = (sm[i + 1] + sm[i + 3]) / 2;
                float k = seamK(hp, cu, cv, hu, hv);
                if (k <= 0.02f) continue;
                float fl = 0.75f + 0.25f * (float) Math.sin(t / 170.0d + i);
                ModFx.local(e.position, e.spin, (sm[i] - 0.5f) * W, (sm[i + 1] - 0.5f) * H, tv);
                ModFx.local(e.position, e.spin, (sm[i + 2] - 0.5f) * W, (sm[i + 3] - 0.5f) * H, tv2);
                ModFx.strip("fx_beam", tv.x, tv.y, tv2.x, tv2.y, width, c[0], c[1], c[2], 0.55f * k * fl * alpha, true);
            }
        } finally {
            ModFx.cosmetic = was;
        }
    }

    // ---------------- barrel heat
    /** Shots closer than this (ms) on one mount count as a continuous fire cycle. 1-2 s guns never qualify. */
    static final long CONT_MS = 450;
    static final float HEAT_STEP = 0.12f, HEAT_TAU = 1200, HEAT_SHOW = 0.28f;
    static final int MOUNTS = 4;
    // nanoTime has an arbitrary origin, so negative timestamps are valid too.
    static final class Heat {
        final float[] x = new float[MOUNTS], y = new float[MOUNTS], value = new float[MOUNTS];
        final long[] at = new long[MOUNTS];
        int used;

        float visible(int i, long now) {
            return value[i] * (float) Math.exp(-Math.max(0L, now - at[i]) / HEAT_TAU);
        }

        void record(float lx, float ly, long now) {
            int best = -1, oldest = 0;
            float distance = 30 * 30;   // same muzzle within 30 world units
            for (int i = 0; i < used; i++) {
                float dx = x[i] - lx, dy = y[i] - ly, dd = dx * dx + dy * dy;
                if (dd < distance) { distance = dd; best = i; }
                if (at[i] < at[oldest]) oldest = i;
            }
            int i = best >= 0 ? best : used < MOUNTS ? used++ : oldest;
            value[i] = best >= 0 ? heatAfter(value[i], now - at[i]) : 0;
            x[i] = lx;
            y[i] = ly;
            at[i] = now;
        }
    }

    private static final Map<Element, Heat> HEAT = Collections.synchronizedMap(new WeakHashMap<Element, Heat>());

    /** Heat after a shot dt ms after the previous one on the same mount. Pure (tested). */
    static float heatAfter(float heat, float dt) {
        float h = heat * (float) Math.exp(-Math.max(0, dt) / HEAT_TAU);
        if (dt < CONT_MS) h += HEAT_STEP;
        return Math.min(1.0f, h);
    }

    /** ModVfx.spawned: a new shot from sender at (x, y). */
    static void shot(Element sender, float x, float y) {
        if (sender == null || sender.position == null) return;
        Heat m = HEAT.get(sender);
        if (m == null) { m = new Heat(); HEAT.put(sender, m); }
        tv.set(x - sender.position.x, y - sender.position.y).applyRotatation(-Math.toRadians(sender.spin));
        m.record(tv.x, tv.y, System.nanoTime() / 1000000L);
    }

    /** ModLive.living (every hull): fault light and hot barrels. */
    static void over(Element e, float w, long t, float ph) {
        if (!on() || e == null || w <= 0) return;
        float hp = e.maxLife > 0 ? Math.max(0, Math.min(1, e.life / e.maxLife)) : 1;
        boolean was = ModFx.cosmetic;
        ModFx.cosmetic = true;
        try {
            if (hp < FAULT && hp > 0) {   // blinking fault light at a fixed spot near the bridge
                int seed = System.identityHashCode(e);
                float lx = ((seed & 255) / 255.0f - 0.5f) * w * 0.18f;
                ModFx.local(e.position, e.spin, lx, -w * 0.12f, tv);
                boolean blink = (t / 260) % 2 == 0;
                if (blink) ModFx.spr("fx_glow", tv.x, tv.y, w * 0.12f, w * 0.12f, 0, 1.0f, 0.35f, 0.1f, 0.85f, true);
            }
            Heat m = HEAT.get(e);
            if (m == null) return;
            long now = System.nanoTime() / 1000000L;
            for (int i = 0; i < m.used; i++) {
                float h = m.visible(i, now);
                if (h < HEAT_SHOW) continue;
                float k = (h - HEAT_SHOW) / (1 - HEAT_SHOW);
                ModFx.local(e.position, e.spin, m.x[i], m.y[i], tv);
                float s = Math.max(14, w * 0.05f) * (0.8f + 0.5f * k);
                ModFx.spr("fx_glow", tv.x, tv.y, s, s, 0, 1.0f, 0.3f + 0.5f * k, 0.1f + 0.5f * k * k, 0.35f + 0.5f * k, true);
            }
        } catch (Throwable th) {
            // cosmetic
        } finally {
            ModFx.cosmetic = was;
        }
    }
}
