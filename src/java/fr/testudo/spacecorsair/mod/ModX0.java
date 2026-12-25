package fr.testudo.spacecorsair.mod;

import android.content.SharedPreferences;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.player.PlayerCanon;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;

/**
 * v91 (owner 2026-12-16): DEV Prototype X-0 "Project Thanatos" forms I-V (Astra 6.3 High design D, approved 19:21 UTC).
 * - Free switching: any form to any form, docked or flying, no credits / parts / cores / cooldown. X-0 only; every other hull keeps
 *   the paid refit. Pref dev_x0_form 1..5 stands in for the refit level (0, 4, 6, 8, 10), so stage(level) = 0, 2, 3, 4, 5
 *   and the stage art dev_prototype_stage2..5 (stages pack) follow everywhere the game reads ModV35.level.
 * - Per-form stat profiles replace the generic refit picks (values do not stack; each is relative to form I).
 * - Owner 2026-12-16 19:36: the art stays as approved (nose up, skull at the stern). On IV/V the helmet / skull is a separate
 *   part (Astra: dev_prototype_stage4/5_hull socket + _skull) that swivels 180 degrees in a quick motion to face forward when
 *   the doomsday charges, fires from the jaw cannon muzzle, and swings back after the shot. Forms I-III (and IV/V when the part
 *   art is missing) fire from the nose.
 * - IV/V FX: eyes, spine light, looping green sparks (owner 19:38: "overflowing with power"); IV at 50% of V.
 *   Quality tiers: LOW static eyes, few sparks; MEDIUM pulse + spine; HIGH + bloom, more sparks.
 */
public final class ModX0 {
    private ModX0() {}

    static final String PREF = "dev_x0_form";
    static final int FORMS = 5;
    /** Refit level standing in for each form 1..5 (stage 0, 2, 3, 4, 5). */
    static final int[] LEVEL = {0, 0, 4, 6, 8, 10};
    static final String[] NAME = {"", "Genesis", "Awakening", "Revenant", "Executioner", "Thanatos"};
    static final String[] ROMAN = {"", "I", "II", "III", "IV", "V"};
    /** Nose muzzle (forms I-III, or IV/V without part art): fraction of the drawable size ahead of the centre, the top of the
     *  hull on the centre line of the 1024 art. */
    static final float[] NOSE = {0, 0.146f, 0.198f, 0.217f, 0.227f, 0.349f};
    /** IV/V skull part, 1024 px at rest: pivot x, y and jaw cannon muzzle tip x, y (Astra's notes, 29-x0-skull-parts). */
    static final float[][] PART = {null, null, null, null, {512, 560, 512, 689}, {512, 555, 512, 784}};
    /** Eyes on the skull part at rest (x, y pairs, 1024 px): they turn with the skull. */
    static final float[][] EYES = {null, null, null, null, {451, 563, 573, 563}, {440, 502, 583, 503}};
    /** Hull spine light, fractions of the drawable size (y from, y to; -y = forward). */
    static final float[][] SPINE = {null, null, null, null, {-0.054f, -0.175f}, {-0.118f, -0.348f}};
    /** Swivel speed, degrees per second (180 degrees in about 0.3 s). */
    static final float TURN_DPS = 600f;

    static boolean isDev(ModShips.Hull h) {
        return h != null && h.dev;
    }

    static boolean isDev(SpaceObjectType t) {
        try {
            return t != null && isDev(ModShips.hull(t));
        } catch (Throwable e) {
            return false;
        }
    }

    /** Current form 1..5 (1 for a missing or bad pref). */
    public static int form() {
        SharedPreferences p = ModQol.prefs();
        int f = p == null ? 1 : ModQol.saved(p, PREF, 1);
        return clamp(f);
    }

    static int clamp(int f) {
        return f < 1 || f > FORMS ? 1 : f;
    }

    /** Pure: the refit level a form stands for. */
    static int levelOf(int f) {
        return LEVEL[clamp(f)];
    }

    /** Pure: the visual stage of a form (form I = the base art). */
    static int stageOf(int f) {
        return ModV35.stage(levelOf(f));
    }

    /** Pure: per-form multipliers in ModV35 stat order (S_DMG ... S_AGILITY), relative to form I. */
    static float[] profile(int f) {
        float[] m = new float[10];
        java.util.Arrays.fill(m, 1.0f);
        switch (clamp(f)) {
            case 2:   // Awakening: +12% thrust, +15% turning
                m[ModV35.S_SPEED] = 1.12f;
                m[ModV35.S_AGILITY] = 1.15f;
                break;
            case 3:   // Revenant: shield x4.8 and regen x5 against the base x4 / x4
                m[ModV35.S_SHCAP] = 4.8f / 4.0f;
                m[ModV35.S_SHREGEN] = 5.0f / 4.0f;
                break;
            case 4:   // Executioner: shield x4.4, turret damage x0.9 (7 turrets: 105% DPS)
                m[ModV35.S_SHCAP] = 4.4f / 4.0f;
                m[ModV35.S_DMG] = 0.9f;
                break;
            case 5:   // Thanatos: turret damage x0.9 on 8 turrets (120% DPS), turning 88%
                m[ModV35.S_DMG] = 0.9f;
                m[ModV35.S_AGILITY] = 0.88f;
                break;
            default:
                break;
        }
        return m;
    }

    /** English profile line for the bay and the fitting screen (translate the parts with ModLang.tr). */
    static String profileText(int f) {
        switch (clamp(f)) {
            case 2: return ModLang.tr("Thrust +12%, turning +15%");
            case 3: return ModLang.tr("Shield capacity +20%, shield regeneration +25%");
            case 4: return ModLang.tr("7 turrets, turret damage -10%, shield capacity +10%");
            case 5: return ModLang.tr("8 turrets, turret damage -10%, turning -12%");
            default: return ModLang.tr("Base X-0 profile");
        }
    }

    /** Pure: the X-0 form (1..5) shown by a visual stage; stage 0 is Genesis (form I), not "stage 0" (Astra v49 #7). */
    static int formOfStage(int stage) {
        for (int f = FORMS; f >= 1; f--) if (stageOf(f) <= stage) return f;
        return 1;
    }

    static String label(int f) {
        int c = clamp(f);
        return ROMAN[c] + " " + ModLang.tr(NAME[c]);
    }

    /** Bound to the shown form: switches on the game thread. Reply gets the message, null on failure. */
    static void choose(final SpaceObjectType ship, final int f, ModGameQueue.Reply reply) {
        ModGameQueue.submit(new java.util.concurrent.Callable<String>() {
            public String call() {
                if (ModV35.currentShip() != ship) return null;
                return chooseNow(f);
            }
        }, reply);
    }

    /** Check at execution time. Heat is still zero on the first frame of CHARGE. */
    static String switchBlock(PlayerShip ps) {
        if (ModPrologue.active) return ModLang.tr("Forms are unavailable during the prologue.");
        if (ModTitan.busy()) return ModLang.tr("Wait for the doomsday to finish firing.");
        if (!ps.isDocked && (ps.removed || ps.life <= 0)) return ModLang.tr("Refit failed.");
        return null;
    }

    private static String chooseNow(int f) {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            SpaceObjectType t = ModV35.currentShip();
            if (t == null || ps == null || !isDev(t) || ps.shipSpec != ModShips.hull(t).spec) return null;
            String block = switchBlock(ps);
            if (block != null) return block;
            int want = clamp(f), was = form();
            if (want == was) return label(want);
            SharedPreferences p = ModQol.prefs();
            if (p == null) return null;
            // the hull and shield keep their fill fraction across the switch
            float lifeFrac = ps.maxLife > 0 ? ps.life / ps.maxLife : 1;
            float shFrac = ps.shield != null && ps.shield.capacity > 0 ? ps.shield.currentValue / ps.shield.capacity : 1;
            PlayerCanon[] old = ps.playerCannons;
            if (!p.edit().putInt(PREF, want).commit()) {
                p.edit().putInt(PREF, was).commit();   // a failed commit may still change the in-memory value
                return null;
            }
            try {
                // Install pads first so syncTurrets need not recursively rebuild the cannons.
                ModV38.setStage(ModShips.hull(t), stageOf(want));
                ps.applyGear();
                // Swapping must not grant another volley while the previous one reloads.
                if (old != null && old.length > 0 && ps.playerCannons != null) {
                    for (int i = 0; i < ps.playerCannons.length; i++) {
                        PlayerCanon prev = old[i % old.length], next = ps.playerCannons[i];
                        next.nextShootAllowed = prev.nextShootAllowed;
                        next.alreadyFireForThisFinger = prev.alreadyFireForThisFinger;
                    }
                }
                ModLan.formChanged();
            } catch (Throwable refresh) {
                ModFault.log("ModX0.choose", refresh);
                p.edit().putInt(PREF, was).commit();
                ModV38.setStage(ModShips.hull(t), stageOf(was));
                ps.applyGear();
                ps.playerCannons = old;
                return null;
            } finally {
                if (ps.maxLife > 0) ps.life = Math.min(ps.maxLife, lifeFrac * ps.maxLife);
                if (ps.shield != null) ps.shield.currentValue = Math.min(ps.shield.capacity, shFrac * ps.shield.capacity);
            }
            ModDev.ev("x0form", "form " + was + " -> " + want + " turrets " + (ps.playerCannons == null ? 0 : ps.playerCannons.length));
            return ModLang.tr("Form set: ") + label(want);
        } catch (Throwable th) {
            return null;
        }
    }

    // ------------------------------------------------------------------ IV/V swivelling skull
    private static float ang;        // skull turn, degrees: 0 = at rest (jaw to the stern), 180 = facing forward
    private static long lastMs;

    /** True when form f (IV/V) has its socket hull and skull part in the stages pack. */
    static boolean parts(int f) {
        return f >= 4 && f <= FORMS && ModV35.art("dev_prototype_stage" + f + "_hull") && ModV35.art("dev_prototype_stage" + f + "_skull");
    }

    /** ModV35.flightArt: the socket hull replaces the full sprite in flight when the part art ships. */
    static boolean useParts(String base, int s) {
        return "dev_prototype".equals(base) && parts(s);
    }

    /** Pure: point (px, py) of the skull part at rest, after a turn of deg degrees about the pivot; ship-local, fraction of size. */
    static Vector2 turned(int f, float px, float py, float deg, Vector2 out) {
        float[] p = PART[f];
        out.set(px - p[0], py - p[1]).applyRotatation(Math.toRadians(deg));
        out.set(((p[0] + out.x + 0.5f) / 1024f) - 0.5f, ((p[1] + out.y + 0.5f) / 1024f) - 0.5f);
        return out;
    }

    private static final Vector2 m = new Vector2();

    /** Doomsday muzzle distance ahead of the centre for the flown form, as a fraction of the drawable size: the jaw cannon of a
     *  turned skull (IV/V with part art), else the nose. */
    static float muzzle() {
        int f = form();
        if (!parts(f)) return NOSE[f];
        float[] p = PART[f];
        return -turned(f, p[2], p[3], ang, m).y;
    }

    /** Pure: next swivel angle toward 180 (doomsday hot) or 0, at TURN_DPS. */
    static float step(float now, boolean hot, float dtS) {
        float target = hot ? 180f : 0f, d = TURN_DPS * Math.max(0, Math.min(0.1f, dtS));
        return now < target ? Math.min(target, now + d) : Math.max(target, now - d);
    }

    // ------------------------------------------------------------------ drawing (ModCaps.drawOver)
    private static final Vector2 a = new Vector2(), b = new Vector2();

    /** Right after the hull (camera-relative, like the hull): the skull part at its swivel angle. heat: ModTitan.heat. */
    static void over(PlayerShip ps, float heat) {
        try {
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            int f = isDev(h) ? form() : 0;
            long now = System.currentTimeMillis();
            float dt = lastMs == 0 ? 0 : (now - lastMs) / 1000f;
            lastMs = now;
            ang = step(ang, heat > 0, dt);
            if (!parts(f)) return;
            fr.testudo.spacecorsair.display.Drawable hd = ps.getDrawableObject();
            if (hd == null || hd.dimensions == null) return;
            float D = hd.dimensions.x;
            Vector2 sc = fr.testudo.spacecorsair.engine.GameRenderer.screenCenter;
            turned(f, 511.5f, 511.5f, ang, a);   // canvas centre of the part
            b.set(a.x * D, a.y * D).applyRotatation(Math.toRadians(ps.spin));
            ModFx.relative = true;
            try {
                ModFx.sprR("dev_prototype_stage" + f + "_skull", sc.x + b.x, sc.y + b.y, D, D, ps.spin + ang, 1, 1, 1, 1, false);
                eyes(f, ps.spin, D, sc, heat, now);
            } finally {
                ModFx.relative = false;
            }
        } catch (Throwable t) {
            ModFx.relative = false;
        }
    }

    private static void eyes(int f, float spin, float D, Vector2 sc, float heat, long now) {
        float k = f == 5 ? 1.0f : 0.5f;   // IV = V at 50%
        int q = ModVfx.quality();
        float pulse = q == ModVfx.LOW ? 1.0f : 0.75f + 0.25f * (float) Math.sin(now / 320.0d);
        float hot = Math.max(0, Math.min(1, heat));
        float[] e = EYES[f];
        float es = D * (0.045f + 0.03f * hot);
        for (int i = 0; i < 4; i += 2) {
            turned(f, e[i], e[i + 1], ang, a);
            b.set(a.x * D, a.y * D).applyRotatation(Math.toRadians(spin));
            ModFx.spr("fx_glow", sc.x + b.x, sc.y + b.y, es, es, 0, 0.3f, 1.0f, 0.4f, k * (0.55f + 0.45f * hot) * pulse, true);
            if (q == ModVfx.HIGH) ModFx.spr("fx_glow", sc.x + b.x, sc.y + b.y, es * 2.2f, es * 2.2f, 0, 0.2f, 1.0f, 0.35f, k * (0.18f + 0.3f * hot) * pulse, true);
        }
    }

    /** After the turrets (world space): the hull spine light and the looping power sparks of IV/V. */
    static void drawOver(PlayerShip ps, float heat) {
        try {
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            if (!isDev(h)) return;
            int f = form();
            if (f < 4) return;
            float k = f == 5 ? 1.0f : 0.5f;
            int q = ModVfx.quality();
            float sz = ps.shipSpec.drawableSize;
            long now = System.currentTimeMillis();
            float hot = Math.max(0, Math.min(1, heat));
            if (!parts(f)) {   // eyes stay on the full sprite when the part art is missing
                float[] e = EYES[f];
                float es = sz * (0.045f + 0.03f * hot);
                for (int i = 0; i < 4; i += 2) {
                    ModFx.local(ps.position, ps.spin, ((e[i] + 0.5f) / 1024f - 0.5f) * sz, ((e[i + 1] + 0.5f) / 1024f - 0.5f) * sz, a);
                    ModFx.spr("fx_glow", a.x, a.y, es, es, 0, 0.3f, 1.0f, 0.4f, k * (0.55f + 0.45f * hot), true);
                }
            }
            sparks(ps, f, k, q, sz, hot);
            if (q == ModVfx.LOW) return;
            float[] s = SPINE[f];
            int dots = q == ModVfx.HIGH ? 4 : 2;
            float run = (now % 1400L) / 1400f;
            for (int i = 0; i < dots; i++) {
                float u = (run + i / (float) dots) % 1.0f;
                float y = s[0] + (s[1] - s[0]) * u;   // light runs forward along the spine
                ModFx.local(ps.position, ps.spin, 0, y * sz, a);
                float ds = sz * 0.05f;
                ModFx.spr("fx_glow", a.x, a.y, ds, ds * 1.6f, ps.spin, 0.3f, 1.0f, 0.45f, k * (0.35f + 0.5f * hot) * (float) Math.sin(Math.PI * u), true);
            }
        } catch (Throwable t) {
            // no overlay
        }
    }

    /** Pure: sparks to draw this frame for a form strength k (V 1, IV 0.5) and a quality tier, before the random rounding. */
    static float sparkRate(float k, int q, float hot) {
        float base = q == ModVfx.HIGH ? 2.4f : q == ModVfx.MEDIUM ? 1.4f : 0.6f;
        return base * k * (1 + 1.5f * hot);
    }

    /** Owner 19:38: small green electric sparks crackling round the hull (looping), more while the doomsday is hot. */
    private static void sparks(PlayerShip ps, int f, float k, int q, float sz, float hot) {
        float rate = sparkRate(k, q, hot);
        int n = (int) rate + (Math.random() < rate - (int) rate ? 1 : 0);
        ModCaps.Profile p = ModCaps.profile(ps);
        float[] l = p != null && p.data >= 0 ? ModFxData.LIGHTS[p.data] : null;
        for (int i = 0; i < n; i++) {
            float lx, ly;
            if (l != null && l.length >= 5 && Math.random() < 0.6) {
                int o = 5 * (int) (Math.random() * (l.length / 5));
                lx = l[o]; ly = l[o + 1];
            } else {   // a point on the hull's rough outline
                double t = Math.random() * Math.PI * 2;
                lx = (float) Math.cos(t) * 0.44f;
                ly = (float) Math.sin(t) * (f == 5 ? 0.34f : 0.24f);
            }
            ModFx.local(ps.position, ps.spin, lx * sz, ly * sz, a);
            double d = Math.random() * Math.PI * 2;
            float len = sz * ModFx.rnd(0.05f, 0.13f);
            float ex = a.x + (float) Math.cos(d) * len, ey = a.y + (float) Math.sin(d) * len;
            float px = a.x, py = a.y, jit = len * 0.28f;
            for (int s = 1; s <= 4; s++) {
                float t = s / 4f;
                float nx = a.x + (ex - a.x) * t + (s < 4 ? ModFx.rnd(-jit, jit) : 0);
                float ny = a.y + (ey - a.y) * t + (s < 4 ? ModFx.rnd(-jit, jit) : 0);
                ModFx.line(px, py, nx, ny, 0.55f, 1.0f, 0.6f, 0.95f);
                px = nx;
                py = ny;
            }
            ModFx.spr("fx_glow", a.x, a.y, sz * 0.05f, sz * 0.05f, 0, 0.3f, 1.0f, 0.4f, 0.7f, true);
            if (q != ModVfx.LOW) ModFx.part("fx_spark", ex, ey, (ex - a.x) * 3, (ey - a.y) * 3, 260, 14, 4, 0.4f, 1.0f, 0.5f, 1.0f, true, true);
        }
    }
}
