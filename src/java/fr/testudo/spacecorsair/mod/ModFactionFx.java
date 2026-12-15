package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.loot.LootElement;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * FX batch 2: faction signatures (owner picks 2026-12-14, FINAL-PLAN.md items 5-11; notes win). Visual only.
 * 5 Spartan  A shield transfer: blue arcs sweep from the bow round the shell into the aura while a Large Spartan's shield
 *              recharges (the Monolith aura's hit reaction already exists since v38 and is kept).
 *            B running lights: a slow blue-white band runs along the hull's own light layer (_glow_l), only on hulls that
 *              have one (identifiable light segments), no flicker; plating flashes briefly on hits.
 * 6 Reaver   A blood pressure: a deep-red pulse travels along the red-lined light layer, faster as the drain ramps up.
 *            B drain return: a thin dark-red tether with packets runs from the drained target back to the ship, flaring
 *              at the intake. C embers and blood mist leak from the stern, wounds weep red light, s5 seams glow red-hot.
 * 7 Kre'tari A bone knit: where the hull was last hit, a pale seam closes while it regrows, then a violet vein pulse.
 *            B phase shed: a violet hull silhouette peels sideways and vanishes as the ship shifts.
 *            C breathing: the light layer swells and fades slowly, veins lighting in waves. D held (owner).
 * 8 Helion   A crystal response: one facet lights, a second answers after a short pause. B veil break: a thin gold arc
 *              passes over the hull as the veil drops and the lights snap back.
 * 9 Ironclad A plate spall: an edge flash and dark chips thrown toward the impact side; exposed hull glows hot once the
 *              armour is half gone. B battery sequence: amber deck ports flash in order when a Large Ironclad fires.
 *            C slipstream aura (exists for the player since v68): NPC Large Ironclads get it too, growing with speed and
 *              armour lost.
 * 10 Warden  A pursuit ribbons: twin narrow thrust ribbons stretch and shorten with thrust; a white tick flashes on the
 *              struck flank. Police B pinlights: regular red / blue alternating, CCEF paired cyan pulses; the near-side
 *              light double-pulses when hit.
 * 11 Varn    C harvest pull: gold motes stream from nearby wrecks and loot into a Large Varn ship's maw (loot itself
 *              does not move).
 * Small-or-Large items (B running lights, Reaver A, Kre'tari C, Helion A, Ironclad A, Warden A, pinlights) run on every
 * size; Large items (Battleship / Titan / Capital) also need the batch 0 Large gate. Low quality: none of it.
 */
public final class ModFactionFx {
    private ModFactionFx() {}

    static final int NONE = 0, SPARTAN = 1, REAVER = 2, KRETARI = 3, HELION = 4, IRONCLAD = 5, WARDEN = 6, VARN = 7, POLICE = 8, CCEF = 9;
    private static final String[] KEYS = {"", "spartan", "reaver", "kretari", "helion", "ironclad", "warden", "varn"};

    /** Faction id from a faction key ("" or unknown = NONE). Pure (tested). */
    static int idOf(String key) {
        if (key == null) return NONE;
        for (int i = 1; i < KEYS.length; i++) if (KEYS[i].equals(key)) return i;
        return NONE;
    }

    // per element state
    static final class S {
        int fac = -1;
        long facAt;
        long hitAt = -99999, firedAt = -99999, healAt = -99999, shiftAt = -99999, unveilAt = -99999, drainAt = -99999;
        long sweepAt = -99999, nextEmber, nextPull, nextFacet, spallAt = -99999, pullAt = -99999;
        float hx, hy;          // last hit, ship-local
        float dx, dy;          // drain source, world
        float life = -1, shield = -1, thrust;
        boolean shifted, veiled, seen;   // seen: edges were read once (a ship first seen shifted does not shed)
        int facetA, facetB;
        long facetAt = -99999;
    }

    private static final Map<Element, S> ST = Collections.synchronizedMap(new WeakHashMap<Element, S>());
    private static final Vector2 tv = new Vector2(), tv2 = new Vector2();

    private static S st(Element e) {
        S s = ST.get(e);
        if (s == null) { s = new S(); ST.put(e, s); }
        return s;
    }

    private static long now() {
        return ModLive.nowMs != 0 ? ModLive.nowMs : System.currentTimeMillis();
    }

    private static int faction(Element e, S s, long now) {
        if (s.fac >= 0 && now - s.facAt < 3000) return s.fac;   // pooled ships change faction: looked at again every 3 s
        int f = NONE;
        try {
            if (Mod.isDrone(e) || ModAegisDrones.isDrone(e)) f = NONE;
            else if (ModCcef.isCcef(e)) f = CCEF;
            else if (!e.isPlayer && (ModPolice.isPolice(e) || ModPoliceTitan.isPoliceTitan(e))) f = POLICE;
            else f = idOf(ModV34.factionOf(e));
        } catch (Throwable t) {
            f = NONE;
        }
        s.fac = f;
        s.facAt = now;
        return f;
    }

    static boolean large(Element e) {
        return (ModScars.cls(e) >= 3 || ModCapitals.cap(e) != null) && ModVfx.largeOk();
    }

    // ================================================================== events
    /** ModLive.hit (any ship hit by a projectile). */
    private static final Vector2 hv = new Vector2();   // hit() only (game thread), apart from the draw temporaries

    static void hit(Element t, Projectile p) {
        try {
            if (t == null || p == null || p.position == null || t.position == null) return;
            S s = ST.get(t);
            if (s == null) return;   // only ships drawn at least once
            s.hitAt = now();
            hv.set(p.position.x - t.position.x, p.position.y - t.position.y).applyRotatation(-Math.toRadians(t.spin));
            s.hx = hv.x;
            s.hy = hv.y;
        } catch (Throwable th) {
            // cosmetic: combat goes on
        }
    }

    /** ModLive.fired: the ship just fired. */
    static void fired(Element e) {
        try {
            S s = e == null ? null : ST.get(e);
            if (s != null) s.firedAt = now();
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModReaver.steal (visual path): r drained a target at (hx, hy). */
    static void drain(Element r, float hx, float hy) {
        try {
            S s = r == null ? null : ST.get(r);
            if (s == null) return;
            s.drainAt = now();
            s.dx = hx;
            s.dy = hy;
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** FX item 4 (read only): a Large Varn ship is pulling wrecks or loot (its cargo bays open). */
    static boolean pulling(Element e, long t) {
        S s = e == null ? null : ST.get(e);
        return s != null && t - s.pullAt < 600;
    }

    // ================================================================== drawing
    /** ModLive.living, after the hull layers (every hull, player included): the faction signature. */
    static void over(Element e, Drawable d, String art, float w, float thrust) {
        if (e == null || d == null || w <= 0) return;
        boolean was = ModFx.cosmetic;
        try {
            if (ModVfx.quality() == ModVfx.LOW || ObjectRegistry.INSTANCE.game.mapMode) return;
            ModFx.cosmetic = true;
            long t = now();
            S s = st(e);
            int old = s.fac;
            int f = faction(e, s, t);
            if (old >= 0 && f != old) { S n = new S(); n.fac = f; n.facAt = s.facAt; ST.put(e, n); s = n; }   // pooled respawn: fresh state
            float hp = e.maxLife > 0 ? Math.max(0, Math.min(1, e.life / e.maxLife)) : 1;
            // a wound that regrows: life rising within 20 s of a hit (not passive regen at full health); one knit per 4 s
            if (s.life >= 0 && e.life > s.life && hp < 0.98f && t - s.hitAt < 20000 && t - s.healAt > 4000) s.healAt = t;
            s.life = e.life;
            s.thrust = s.thrust * 0.9f + thrust * 0.1f;
            String gl = art == null || f == NONE || f == POLICE || f == CCEF || f == WARDEN || f == IRONCLAD || f == VARN ? null : glow(art);
            switch (f) {
                case SPARTAN: spartan(e, d, s, w, gl, t); break;
                case REAVER: reaver(e, s, w, gl, t, hp); break;
                case KRETARI: kretari(e, d, s, w, gl, t); break;
                case HELION: helion(e, d, s, w, gl, t); break;
                case IRONCLAD: ironclad(e, d, s, w, t); break;
                case WARDEN: warden(e, s, w, t); break;
                case POLICE: case CCEF: pinlights(e, s, w, t, f == CCEF); break;
                case VARN: varn(e, s, w, t); break;
                default: break;
            }
            if (f == KRETARI || f == HELION) s.seen = true;
        } catch (Throwable th) {
            // cosmetic
        } finally {
            ModFx.cosmetic = was;
        }
    }

    private static final java.util.HashMap<String, String> GLOW = new java.util.HashMap<String, String>();

    private static String glow(String art) {
        String g = GLOW.get(art);
        if (g == null) { g = art + "_glow_l"; GLOW.put(art, g); }
        return g;
    }

    /** A horizontal band [c - hb/2, c + hb/2] (0 = nose, 1 = stern) of a hull-sized layer, additive. */
    static void band(Element e, Texture tx, float w, float c, float hb, float r, float g, float b, float a) {
        float v0 = Math.max(0, c - hb / 2), v1 = Math.min(1, c + hb / 2);
        if (tx == null || v1 - v0 < 0.01f || a <= 0.01f) return;
        ModFx.local(e.position, e.spin, 0, ((v0 + v1) / 2 - 0.5f) * w, tv);
        ModFx.sprTex(tx, tv.x, tv.y, w, w * (v1 - v0), e.spin, r, g, b, a, true, 0, v0, 1, v1);
    }

    /** Band centre for a chase that runs nose to stern in `travel` of each period, resting the rest. -1 = resting. Pure (tested). */
    static float chase(long t, long period, float travel, float phase) {
        float k = ((t % period) / (float) period + phase) % 1.0f;
        if (k > travel) return -1;
        return -0.1f + 1.2f * (k / travel);
    }

    private static void hullFlash(Element e, Drawable d, float r, float g, float b, float a) {
        Texture tx = d.myTexture;
        if (tx == null || tx.name <= 0 || a <= 0.01f) return;
        ModFx.flatNext = true;
        ModFx.sprTex(tx, e.position.x, e.position.y, ModScars.dimW(d), ModScars.dimH(d), e.spin, r, g, b, a, true, 0, 0, 1, 1);
    }

    // ---------------- 5 Spartan
    private static void spartan(Element e, Drawable d, S s, float w, String gl, long t) {
        Texture lt = gl == null ? null : ModArt.ready(gl);
        if (lt != null) {   // B: only hulls with a light layer; slow, no flicker
            float c = chase(t, 4200, 0.75f, (System.identityHashCode(e) & 255) / 255f);
            if (c > -1) band(e, lt, w, c, 0.14f, 0.75f, 0.9f, 1.0f, 0.55f);
        }
        long ha = t - s.hitAt;
        if (ha >= 0 && ha < 120) hullFlash(e, d, 0.7f, 0.85f, 1.0f, 0.22f * (1 - ha / 120f));   // B: plating flash on hit
        if (!large(e)) return;
        // A: shield transfer while the shield recharges
        float sh = e instanceof PlayerShip ? playerShield((PlayerShip) e) : ModV34.shieldFrac(e);
        if (sh >= 0 && s.shield >= 0 && sh > s.shield + 1e-4f && sh < 0.999f && t - s.sweepAt > 1100) s.sweepAt = t;
        s.shield = sh;
        long sa = t - s.sweepAt;
        if (sa >= 0 && sa < 700) {
            float k = sa / 700f, rad = w * 0.55f;
            for (int side = -1; side <= 1; side += 2) {
                float deg = e.spin + side * 100f * k;   // from the bow round each flank
                tv.set(0, -rad).applyRotatation(Math.toRadians(deg)).add(e.position);
                ModFx.spr("shield_pulse", tv.x, tv.y, w * 0.28f, w * 0.28f, deg, 0.45f, 0.75f, 1.0f, 0.7f * (1 - k), true);
            }
            if (k > 0.6f) ModFx.spr("fx_glow", e.position.x, e.position.y, w * 1.2f, w * 1.2f, 0, 0.4f, 0.7f, 1.0f, 0.18f * (1 - k) / 0.4f, true);
        }
    }

    private static float playerShield(PlayerShip ps) {
        return ps.shield == null || ps.shield.capacity <= 0 ? -1 : Math.max(0, ps.shield.currentValue) / ps.shield.capacity;
    }

    // ---------------- 6 Reaver
    private static void reaver(Element e, S s, float w, String gl, long t, float hp) {
        float ramp = 0;
        ModReaver.St rs = ModReaver.state.get(e);
        if (rs != null) ramp = ModReaver.rampOf(rs);
        Texture lt = gl == null ? null : ModArt.ready(gl);
        if (lt != null) {   // A: blood pressure along the red-lined segments, faster with the drain ramp
            long period = (long) (2600 - 1600 * Math.max(0, Math.min(1, ramp)));
            float c = chase(t, period, 0.6f, 0);
            if (c > -1) band(e, lt, w, c, 0.2f, 0.85f, 0.04f, 0.03f, 0.75f);
        }
        if (!large(e)) return;
        long da = t - s.drainAt;   // B: drain return tether
        if (da >= 0 && da < 450) {
            float k = da / 450f;
            ModFx.strip("fx_beam", s.dx, s.dy, e.position.x, e.position.y, Math.max(4, w * 0.012f), 0.6f, 0.02f, 0.02f, 0.45f * (1 - k), true);
            for (int i = 0; i < 3; i++) {
                float q = (k * 1.6f + i * 0.3f) % 1.0f;
                float px = s.dx + (e.position.x - s.dx) * q, py = s.dy + (e.position.y - s.dy) * q;
                ModFx.spr("fx_glow", px, py, w * 0.05f, w * 0.05f, 0, 0.9f, 0.05f, 0.05f, 0.8f * (1 - k), true);
            }
            ModFx.spr("fx_glow", e.position.x, e.position.y, w * 0.35f, w * 0.35f, 0, 1.0f, 0.1f, 0.08f, 0.35f * (1 - k), true);
        }
        if (t >= s.nextEmber) {   // C: embers and blood mist from the stern
            s.nextEmber = t + 180 + (long) (Math.random() * 160);
            ModFx.local(e.position, e.spin, (float) (Math.random() - 0.5) * w * 0.3f, w * 0.42f, tv);
            ModFx.part("fx_glow", tv.x, tv.y, (float) (Math.random() - 0.5) * 40, (float) (Math.random() - 0.5) * 40, 900,
                w * 0.03f, w * 0.08f, 0.8f, 0.05f, 0.03f, 0.55f, true, false);
        }
        if (hp < 0.75f && t - s.hitAt < 60000) {   // C: the wound weeps red light
            ModFx.local(e.position, e.spin, s.hx, s.hy, tv);
            float p = 0.55f + 0.45f * (float) Math.sin(t / 500.0d);
            ModFx.spr("fx_glow", tv.x, tv.y, w * 0.1f, w * 0.1f, 0, 0.9f, 0.05f, 0.04f, 0.4f * p, true);
        }
    }

    /** ModShipFx.drawSeams: Reaver s5 Large hulls burn red-hot along the seams (item 6 C). */
    static boolean reaverHot(Element e) {
        try {
            S s = ST.get(e);
            if (s == null || s.fac != REAVER || !large(e)) return false;
            int stage = e instanceof PlayerShip ? ModV35.stage(ModV35.level(ModV35.currentShip())) : ModCapitals.cap(e) != null ? 5 : ModV35.enemyStage(e);
            return stage >= 5;
        } catch (Throwable t) {
            return false;
        }
    }

    // ---------------- 7 Kre'tari
    private static void kretari(Element e, Drawable d, S s, float w, String gl, long t) {
        // C: breathing (all sizes)
        Texture lt = gl == null ? null : ModArt.ready(gl);
        float br = 0.5f + 0.5f * (float) Math.sin(t / 1100.0d + (System.identityHashCode(e) & 63));
        if (lt != null) {
            float sc = 1.0f + 0.02f * br;
            ModFx.sprTex(lt, e.position.x, e.position.y, w * sc, w * sc, e.spin, 0.55f, 1.0f, 0.5f, 0.12f + 0.18f * br, true, 0, 0, 1, 1);
            float c = chase(t, 3000, 0.8f, 0.3f);
            if (c > -1) band(e, lt, w, c, 0.25f, 0.7f, 0.45f, 1.0f, 0.4f);
        }
        if (!large(e)) return;
        // A: bone knit where it was hit, while it regrows
        long ha = t - s.healAt;
        if (ha >= 0 && ha < 1000) {
            ModFx.local(e.position, e.spin, s.hx - w * 0.06f, s.hy, tv);
            ModFx.local(e.position, e.spin, s.hx + w * 0.06f, s.hy, tv2);
            if (ha < 600) {
                float k = ha / 600f, cx = (tv.x + tv2.x) / 2, cy = (tv.y + tv2.y) / 2;
                float l = 1 - k;   // the seam closes toward its middle
                ModFx.strip("fx_beam", cx + (tv.x - cx) * l, cy + (tv.y - cy) * l, cx + (tv2.x - cx) * l, cy + (tv2.y - cy) * l,
                    Math.max(4, w * 0.02f), 0.95f, 0.9f, 0.8f, 0.7f, true);
            } else {
                float k = (ha - 600) / 400f;
                ModFx.local(e.position, e.spin, s.hx, s.hy, tv);
                ModFx.spr("fx_glow", tv.x, tv.y, w * 0.2f, w * 0.2f, 0, 0.7f, 0.3f, 1.0f, 0.55f * (1 - k), true);
            }
        }
        // B: phase shed as the ship shifts
        boolean sh = ModDimension.shifted(e);
        if (sh && !s.shifted && s.life >= 0 && s.seen) s.shiftAt = t;
        s.shifted = sh;
        long sa = t - s.shiftAt;
        Texture tx = d.myTexture;
        if (sa >= 0 && sa < 500 && tx != null && tx.name > 0) {
            float k = sa / 500f;
            ModFx.local(e.position, e.spin, w * 0.35f * k, 0, tv);
            ModFx.flatNext = true;
            ModFx.sprTex(tx, tv.x, tv.y, ModScars.dimW(d), ModScars.dimH(d), e.spin, 0.6f, 0.25f, 1.0f, 0.55f * (1 - k), true, 0, 0, 1, 1);
        }
    }

    // ---------------- 8 Helion
    private static void helion(Element e, Drawable d, S s, float w, String gl, long t) {
        float[] an = ModScars.anchors(d.myTexture);
        if (an != null && an.length >= 4) {   // A: crystal call and answer (all sizes)
            int n = an.length / 2;
            if (t >= s.nextFacet) {
                s.nextFacet = t + 2400 + (long) (Math.random() * 1200);
                s.facetAt = t;
                s.facetA = (int) (Math.random() * n);
                s.facetB = (s.facetA + 1 + (int) (Math.random() * (n - 1))) % n;
            }
            facet(e, d, an, s.facetA, t - s.facetAt, w);
            facet(e, d, an, s.facetB, t - s.facetAt - 380, w);   // the answer, after a short pause
        }
        if (!large(e)) return;
        boolean v = ModHelion.veiledAny(e);   // B: veil break
        if (!v && s.veiled && s.seen) s.unveilAt = t;
        s.veiled = v;
        long ua = t - s.unveilAt;
        if (ua >= 0 && ua < 450) {
            float k = ua / 450f, ly = (-0.55f + 1.1f * k) * w;
            ModFx.local(e.position, e.spin, -w * 0.5f, ly, tv);
            ModFx.local(e.position, e.spin, w * 0.5f, ly, tv2);
            ModFx.strip("fx_beam", tv.x, tv.y, tv2.x, tv2.y, Math.max(5, w * 0.025f), 1.0f, 0.85f, 0.4f, 0.85f * (1 - k * 0.5f), true);
            Texture lt = gl == null ? null : ModArt.ready(gl);
            if (lt != null) ModFx.sprTex(lt, e.position.x, e.position.y, w, w, e.spin, 1.0f, 0.95f, 0.7f, 0.9f * (1 - k), true, 0, 0, 1, 1);
        }
    }

    private static void facet(Element e, Drawable d, float[] an, int i, long age, float w) {
        if (age < 0 || age >= 300) return;
        float k = age / 300f, a = k < 0.3f ? k / 0.3f : (1 - k) / 0.7f;
        ModFx.local(e.position, e.spin, (an[2 * i] - 0.5f) * ModScars.dimW(d), (an[2 * i + 1] - 0.5f) * ModScars.dimH(d), tv);
        float sz = Math.max(18, w * 0.07f);
        ModFx.spr("fx_core", tv.x, tv.y, sz, sz, 45, 1.0f, 0.9f, 0.55f, 0.85f * a, true);
    }

    // ---------------- 9 Ironclad
    private static void ironclad(Element e, Drawable d, S s, float w, long t) {
        long ha = t - s.hitAt;
        if (s.hitAt > s.spallAt && ha >= 0 && ha < 200 && t - s.spallAt > 250) {   // A: plate spall (all sizes), at most every 250 ms
            s.spallAt = t;
            ModFx.local(e.position, e.spin, s.hx, s.hy, tv);
            ModFx.part("fx_glow", tv.x, tv.y, 0, 0, 120, w * 0.06f, w * 0.14f, 1.0f, 0.75f, 0.35f, 0.8f, true, true);
            float l = (float) Math.sqrt(s.hx * s.hx + s.hy * s.hy);
            tv2.set(l > 1 ? s.hx / l : 0, l > 1 ? s.hy / l : -1).applyRotatation(Math.toRadians(e.spin));
            for (int i = 0; i < 2; i++) {
                int c = 1 + (int) (Math.random() * 24);
                String ch = c < 10 ? "fx_armour_chip_0" + c : "fx_armour_chip_" + c;
                if (ModArt.ready(ch) == null) ch = "fx_spark";
                float sp = 160 + (float) Math.random() * 140;
                ModFx.part(ch, tv.x, tv.y, tv2.x * sp + (float) (Math.random() - 0.5) * 90, tv2.y * sp + (float) (Math.random() - 0.5) * 90,
                    600, w * 0.04f, w * 0.025f, 0.35f, 0.33f, 0.3f, 1.0f, false, true);
            }
            float arm = ModIronclad.armourFrac(e);
            if (arm >= 0 && arm < 0.5f) ModFx.part("fx_glow", tv.x, tv.y, 0, 0, 700, w * 0.08f, w * 0.05f, 1.0f, 0.45f, 0.12f, 0.6f, true, true);
        }
        if (!large(e)) return;
        float[] an = ModScars.anchors(d.myTexture);
        long fa = t - s.firedAt;   // B: battery sequence
        if (an != null && fa >= 0 && fa < 600) {
            int n = Math.min(5, an.length / 2);
            for (int k = 0; k < n; k++) {
                long pa = fa - k * 70;
                if (pa < 0 || pa >= 140) continue;
                ModFx.local(e.position, e.spin, (an[2 * k] - 0.5f) * ModScars.dimW(d), (an[2 * k + 1] - 0.5f) * ModScars.dimH(d), tv);
                ModFx.spr("fx_glow", tv.x, tv.y, w * 0.06f, w * 0.06f, 0, 1.0f, 0.7f, 0.25f, 0.85f * (1 - pa / 140f), true);
            }
        }
        if (!(e instanceof PlayerShip)) {   // C: NPC slipstream aura (the player's is ModIronclad.under)
            float arm = ModIronclad.armourFrac(e);
            float v = e.speed == null ? 0 : (float) Math.sqrt(e.speed.x * e.speed.x + e.speed.y * e.speed.y);
            float sp = Math.min(1, v / 600f);
            float al = (0.08f + 0.22f * sp) * (arm >= 0 ? 0.5f + 0.5f * (1 - arm) : 0.6f);
            if (ModArt.ready("fx_ironclad_speed_aura") != null && sp > 0.15f)
                ModFx.spr("fx_ironclad_speed_aura", e.position.x, e.position.y, w * 1.4f, w * 1.4f, e.spin, 1.0f, 0.82f, 0.45f, al, true);
        }
    }

    // ---------------- 10 Warden and police
    private static void warden(Element e, S s, float w, long t) {
        float th = Math.max(0, Math.min(1, s.thrust));   // A: pursuit ribbons stretch and shorten with thrust
        float len = w * (0.12f + 0.55f * th);
        for (int side = -1; side <= 1; side += 2) {
            ModFx.local(e.position, e.spin, side * w * 0.1f, w * 0.42f, tv);
            ModFx.local(e.position, e.spin, side * w * 0.1f, w * 0.42f + len, tv2);
            ModFx.strip("fx_beam", tv.x, tv.y, tv2.x, tv2.y, Math.max(3, w * 0.02f), 0.55f, 0.75f, 1.0f, 0.25f + 0.35f * th, true);
        }
        long ha = t - s.hitAt;
        if (ha >= 0 && ha < 160) {   // A: white tick on the struck flank
            float sx = s.hx >= 0 ? 1 : -1;
            ModFx.local(e.position, e.spin, sx * w * 0.36f, s.hy - w * 0.06f, tv);
            ModFx.local(e.position, e.spin, sx * w * 0.36f, s.hy + w * 0.06f, tv2);
            ModFx.strip("fx_beam", tv.x, tv.y, tv2.x, tv2.y, Math.max(3, w * 0.015f), 1, 1, 1, 0.9f * (1 - ha / 160f), true);
        }
    }

    /** Pinlight brightness (0..1) for the left (side -1) or right light. Pure (tested). */
    static float pin(long t, boolean ccef, int side, long hitAge, int hitSide) {
        float a;
        if (ccef) {   // paired cyan pulses: both together, a double pulse every 1.2 s
            long k = t % 1200;
            a = k < 90 || (k >= 200 && k < 290) ? 1 : 0.1f;
        } else {      // regular alternate red / blue, 0.4 s each, no strobe
            boolean left = (t % 800) < 400;
            a = (side < 0) == left ? 1 : 0.1f;
        }
        if (hitAge >= 0 && hitAge < 320 && side == hitSide) {   // near-side light double-pulses on hit
            long k = hitAge % 160;
            a = k < 80 ? 1 : 0.1f;
        }
        return a;
    }

    private static void pinlights(Element e, S s, float w, long t, boolean ccef) {
        int hs = s.hx >= 0 ? 1 : -1;
        float sz = Math.max(16, w * 0.06f);
        for (int side = -1; side <= 1; side += 2) {
            float a = pin(t, ccef, side, t - s.hitAt, hs);
            ModFx.local(e.position, e.spin, side * w * 0.36f, w * 0.12f, tv);
            if (ccef) ModFx.spr("fx_core", tv.x, tv.y, sz, sz, 0, 0.3f, 0.95f, 1.0f, 0.9f * a, true);
            else if (side < 0) ModFx.spr("fx_core", tv.x, tv.y, sz, sz, 0, 1.0f, 0.12f, 0.1f, 0.9f * a, true);
            else ModFx.spr("fx_core", tv.x, tv.y, sz, sz, 0, 0.15f, 0.35f, 1.0f, 0.9f * a, true);
        }
    }

    // ---------------- 11 Varn
    static final float PULL_RANGE = 4.0f;

    private static void varn(Element e, S s, float w, long t) {
        if (!large(e) || t < s.nextPull) return;
        s.nextPull = t + 160;
        if (ObjectRegistry.INSTANCE.game.currentLevel == null || ObjectRegistry.INSTANCE.game.currentLevel.elements == null) return;
        java.util.List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        float r2 = (w * PULL_RANGE) * (w * PULL_RANGE);
        ModFx.local(e.position, e.spin, 0, -w * 0.42f, tv2);   // the maw at the bow
        int n = 0;
        for (int i = 0; i < els.size() && n < 2; i++) {
            Element o = els.get(i);
            if (o == null || o.removed || !(o instanceof ModWreck || o instanceof LootElement)) continue;
            float dx = o.position.x - tv2.x, dy = o.position.y - tv2.y;
            if (dx * dx + dy * dy > r2) continue;
            n++;
            s.pullAt = t;
            float ft = 0.7f;
            ModFx.part("fx_core", o.position.x, o.position.y, -dx / ft, -dy / ft, ft * 1000, w * 0.035f, w * 0.015f, 1.0f, 0.8f, 0.3f, 0.85f, true, true);
            ModFx.lastStretch(1.5f);
        }
    }
}
