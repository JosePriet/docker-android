package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.WeakHashMap;

/**
 * v73 Ironclad capital (Crucible, ironclad_capital_1) stern-vent animation. Owner note 2026-12-08 (Hull Redo Review,
 * ironclad_capital_1): "a short animation that shows those vents opening to allow the fuel inside to burn and visually show
 * the effect of the engine's fire".
 * When the hull thrusts, the three stern louvres fold open (6 frames, about 0.35 s), the fuel burning behind them shows
 * through the gaps and flickers, an ignition puff bursts from each vent as they open, and flame tongues trail the stern
 * while they stay open. Idle, the louvres fold shut again (about 0.7 s). Frames come from scripts/gen_vent_anim.py (APK
 * art, work/modart); the police copy (pol_*) gets them recoloured by ModPoliceGen (steel louvres, police-blue fire).
 * Called from ModLive.layers, over the hull and under the engine glow; missing art draws nothing.
 */
public final class ModVents {
    private ModVents() {}

    static final String ART = "ironclad_capital_1";
    static final int FRAMES = 6;
    /** Seconds to fold fully open / shut. */
    static final float OPEN_S = 0.35f, CLOSE_S = 0.7f;
    /** Thrust (0..1) at which the vents open; NPCs report 1 under thrust, 0.15 idle. */
    static final float THRUST_ON = 0.5f;
    /** Vent stern edges on the 1024 hull canvas (left, centre, right). */
    static final float[][] VENT = {{414, 858}, {512, 889}, {610, 858}};
    static final float VENT_HALF = 26;   // half width of a vent, canvas px

    private static String[] names(boolean pol) {
        String b = (pol ? ModPoliceData.PREFIX : "") + ART;
        String[] n = new String[FRAMES * 2 + 1];
        for (int i = 0; i < FRAMES; i++) {
            n[i] = b + "_vent_0" + (i + 1);
            n[FRAMES + i] = b + "_ventfire_0" + (i + 1);
        }
        n[FRAMES * 2] = b + "_ventglow";
        return n;
    }

    private static final String[] BASE = names(false), POL = names(true);

    /** True for the hull art that carries the vent animation. */
    static boolean has(String art) {
        return ART.equals(art) || (ModPoliceData.PREFIX + ART).equals(art);
    }

    // per element: 0 openness 0..1, 1 last draw ms (low bits), 2 1 = ignition burst already played for this opening
    private static final java.util.Map<Element, float[]> state = java.util.Collections.synchronizedMap(new WeakHashMap<Element, float[]>());

    /** Openness after dt seconds toward open (thrusting) or shut. */
    static float step(float o, float dt, boolean open) {
        if (dt <= 0) return o;
        if (dt > 0.1f) dt = 0.1f;   // a skipped frame does not snap the louvres
        o += open ? dt / OPEN_S : -dt / CLOSE_S;
        return o < 0 ? 0 : o > 1 ? 1 : o;
    }

    /** Ease so the fold starts and ends softly. */
    static float ease(float o) {
        return o * o * (3 - 2 * o);
    }

    private static final Vector2 at = new Vector2();

    static void draw(Element e, String art, float x, float y, float w, float sp, float thrust, boolean enemy, boolean rel, long t, float ph) {
        float[] s = state.get(e);
        if (s == null) {
            s = new float[]{0, (float) (t % 1000000L), 0};
            state.put(e, s);
        }
        float now = (float) (t % 1000000L);
        float dt = (now - s[1]) / 1000.0f;
        s[1] = now;
        boolean open = thrust >= THRUST_ON && e.life > 0;
        s[0] = step(s[0], dt, open);
        float o = ease(s[0]);
        if (o <= 0.01f) {
            s[2] = 0;
            return;
        }
        String[] n = art.startsWith(ModPoliceData.PREFIX) ? POL : BASE;
        // louvre frames, crossfaded between the two nearest
        float k = o * FRAMES;
        int f0 = (int) k;
        float fr = k - f0;
        if (f0 >= FRAMES) { f0 = FRAMES; fr = 0; }
        if (f0 >= 1) ModFx.sprR(n[f0 - 1], x, y, w, w, sp, 1, 1, 1, 1, false);
        if (fr > 0.02f && f0 < FRAMES) ModFx.sprR(n[f0], x, y, w, w, sp, 1, 1, 1, fr, false);
        // fire through the gaps of the drawn frame, flickering; enemies burn a little redder like their engines
        float fl = 0.78f + 0.14f * (float) Math.sin(t / 55.0d + ph * 3) + 0.08f * (float) Math.random();
        float fg = enemy ? 0.8f : 1.0f, fb = enemy ? 0.75f : 1.0f;
        int ff = Math.max(1, Math.min(FRAMES, Math.round(k)));
        ModFx.sprR(n[FRAMES + ff - 1], x, y, w, w, sp, 1, fg, fb, fl, true);
        ModFx.sprR(n[FRAMES * 2], x, y, w, w, sp, 1, fg, fb, o * (0.45f + 0.25f * fl), true);
        if (rel || ModVfx.quality() == ModVfx.LOW) return;
        boolean police = n == POL;
        float pr = police ? 0.55f : 1.0f, pg = police ? 0.78f : 0.62f * fg, pb = police ? 1.0f : 0.28f * fb;
        // ignition: one puff per vent as the louvres pass half open
        if (s[2] == 0 && open && s[0] >= 0.5f) {
            s[2] = 1;
            for (float[] v : VENT) {
                local(e, sp, w, v[0], v[1] + 6);
                ModLive.fx("fx_fire_sheet", 4, 16, at.x, at.y, w * 0.11f, 520, pr, pg, pb, true);
                ModLive.fx("fx_sparks_sheet", 4, 16, at.x, at.y, w * 0.08f, 380, 1.0f, 0.85f, 0.55f, true);
            }
        }
        // flame tongues off the stern while open
        if (s[0] > 0.6f && Math.random() < 0.55) {
            float[] v = VENT[(int) (Math.random() * VENT.length)];
            local(e, sp, w, v[0] + (float) (Math.random() * 2 - 1) * VENT_HALF * 0.6f, v[1] + 4);
            float sp0 = 180 + (float) Math.random() * 140;
            ModFx.local(ZERO, sp, 0, sp0, tmp);   // ship-local +y (astern) in world space
            ModFx.part("fx_flame", at.x, at.y, tmp.x, tmp.y, 260 + (float) Math.random() * 160, w * 0.045f, w * 0.1f,
                pr, pg, pb, 0.75f * o, true, false);
        }
    }

    private static final Vector2 tmp = new Vector2(), ZERO = new Vector2();

    /** Canvas point (1024 px) of the hull to world, into 'at'. */
    private static void local(Element e, float sp, float w, float cx, float cy) {
        ModFx.local(e.position, sp, (cx - 512) / 1024.0f * w, (cy - 512) / 1024.0f * w, at);
    }
}
