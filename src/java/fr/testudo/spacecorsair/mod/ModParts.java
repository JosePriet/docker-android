package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * FX plan item 4: moving parts (owner picks on the "Moving parts review per hull" page, 2026-12-15). Visual only.
 * Parts are drawn from the hull's own texture (no new art): a sub-rectangle of the hull copied over itself and moved.
 *   RECOIL  turret mount kicks astern on each shot (staggered across the mounts) with a muzzle glint.
 *   GIMBAL  engine nozzle swings a few degrees about its forward edge while the hull turns.
 *   HATCH   two halves slide apart over a dark opening with an inner glow (fire / boost / skill / drone launch).
 *   COVER   a metal shutter slides over the bridge canopy at high speed (EVE style).
 *   PLATE   wing plate, blade or louvre hinges open about its inner edge (boost, skill, shield recharge).
 *   FLEX    claw / prong / tip rotates outward (fire, doomsday charge) or flutters at idle.
 *   DILATE  a glowing maw swells on each shot.
 * Only the 10 hulls with saved picks, only the art the page showed (form I; Citadel form I and s2, placed by hand because
 * the page art differs from the shipped art). Police copies (pol_*) share the geometry. Refit stages: none (their art
 * differs). Owner notes that add gameplay (extra drones, missiles out of hatches, missile-rod reload) are not built here.
 * Low quality: none. Large-only layer: skipped while ModVfx.largeOk() is false.
 */
public final class ModParts {
    private ModParts() {}

    static final int RECOIL = 0, GIMBAL = 1, HATCH = 2, COVER = 3, PLATE = 4, FLEX = 5, DILATE = 6;
    static final int T_FIRE = 1, T_BOOST = 2, T_SKILL = 4, T_IDLE = 8, T_DOOM = 16, T_SHIELD = 32, T_LAUNCH = 64,
        T_SPEED = 128, T_TURN = 256;
    /** Row: type, trigger mask, u, v (centre on the 1024 canvas, 0..1), hw, hh (half size), pu, pv (pivot). */
    static final int ROW = 8;

    static final long RECOIL_MS = 170, STAGGER_MS = 45, FIRE_HOLD_MS = 650, SKILL_HOLD_MS = 1600, LAUNCH_HOLD_MS = 1800,
        SHIELD_HOLD_MS = 600, DILATE_MS = 420;
    static final float OPEN_MS = 180, CLOSE_MS = 500;
    static final float PLATE_DEG = 7, FLEX_DEG = 9, FLUTTER_DEG = 3, GIMBAL_MAX = 8, GIMBAL_GAIN = 0.08f;

    static final HashMap<String, float[]> T = new HashMap<String, float[]>();
    /** Inner glow of hatches per hull. */
    static final HashMap<String, float[]> GLOW = new HashMap<String, float[]>();

    static {
        T.put("monolith", new float[] {
            RECOIL, T_FIRE, 0.4948f, 0.2593f, 0.0292f, 0.0292f, 0.4948f, 0.2593f,
            RECOIL, T_FIRE, 0.3592f, 0.5555f, 0.0292f, 0.0292f, 0.3592f, 0.5555f,
            RECOIL, T_FIRE, 0.6356f, 0.5555f, 0.0292f, 0.0292f, 0.6356f, 0.5555f,
            HATCH, T_BOOST|T_SKILL, 0.3905f, 0.4074f, 0.025f, 0.045f, 0.3905f, 0.4074f,
            HATCH, T_BOOST|T_SKILL, 0.6095f, 0.4074f, 0.025f, 0.045f, 0.6095f, 0.4074f,
            GIMBAL, T_TURN, 0.367f, 0.935f, 0.026f, 0.0312f, 0.367f, 0.9038f,
            GIMBAL, T_TURN, 0.431f, 0.935f, 0.026f, 0.0312f, 0.431f, 0.9038f,
            GIMBAL, T_TURN, 0.5f, 0.935f, 0.026f, 0.0312f, 0.5f, 0.9038f,
            GIMBAL, T_TURN, 0.57f, 0.935f, 0.026f, 0.0312f, 0.57f, 0.9038f,
            GIMBAL, T_TURN, 0.634f, 0.935f, 0.026f, 0.0312f, 0.634f, 0.9038f,
        });
        T.put("tempest", new float[] {
            RECOIL, T_FIRE, 0.4895f, 0.3649f, 0.0336f, 0.0336f, 0.4895f, 0.3649f,
            RECOIL, T_FIRE, 0.3529f, 0.6261f, 0.0336f, 0.0336f, 0.3529f, 0.6261f,
            RECOIL, T_FIRE, 0.6313f, 0.6261f, 0.0336f, 0.0336f, 0.6313f, 0.6261f,
            HATCH, T_BOOST|T_FIRE, 0.5f, 0.563f, 0.025f, 0.05f, 0.5f, 0.563f,
            GIMBAL, T_TURN, 0.355f, 0.93f, 0.024f, 0.0288f, 0.355f, 0.9012f,
            GIMBAL, T_TURN, 0.415f, 0.93f, 0.024f, 0.0288f, 0.415f, 0.9012f,
            GIMBAL, T_TURN, 0.471f, 0.93f, 0.024f, 0.0288f, 0.471f, 0.9012f,
            GIMBAL, T_TURN, 0.529f, 0.93f, 0.024f, 0.0288f, 0.529f, 0.9012f,
            GIMBAL, T_TURN, 0.585f, 0.93f, 0.024f, 0.0288f, 0.585f, 0.9012f,
            GIMBAL, T_TURN, 0.645f, 0.93f, 0.024f, 0.0288f, 0.645f, 0.9012f,
        });
        T.put("imperator", new float[] {
            RECOIL, T_FIRE, 0.5051f, 0.2925f, 0.0316f, 0.0316f, 0.5051f, 0.2925f,
            RECOIL, T_FIRE, 0.3981f, 0.4579f, 0.0316f, 0.0316f, 0.3981f, 0.4579f,
            RECOIL, T_FIRE, 0.6122f, 0.4579f, 0.0316f, 0.0316f, 0.6122f, 0.4579f,
            PLATE, T_BOOST, 0.2572f, 0.4395f, 0.035f, 0.06f, 0.2872f, 0.3995f,
            PLATE, T_BOOST, 0.7428f, 0.4395f, 0.035f, 0.06f, 0.7128f, 0.3995f,
            HATCH, T_FIRE, 0.4037f, 0.173f, 0.02f, 0.026f, 0.4037f, 0.173f,
            HATCH, T_FIRE, 0.5963f, 0.173f, 0.02f, 0.026f, 0.5963f, 0.173f,
            GIMBAL, T_TURN, 0.412f, 0.93f, 0.026f, 0.0312f, 0.412f, 0.8988f,
            GIMBAL, T_TURN, 0.471f, 0.93f, 0.026f, 0.0312f, 0.471f, 0.8988f,
            GIMBAL, T_TURN, 0.528f, 0.93f, 0.026f, 0.0312f, 0.528f, 0.8988f,
            GIMBAL, T_TURN, 0.587f, 0.93f, 0.026f, 0.0312f, 0.587f, 0.8988f,
        });
        T.put("wraith", new float[] {
            RECOIL, T_FIRE, 0.4941f, 0.3559f, 0.0375f, 0.0375f, 0.4941f, 0.3559f,
            RECOIL, T_FIRE, 0.3301f, 0.554f, 0.0375f, 0.0375f, 0.3301f, 0.554f,
            RECOIL, T_FIRE, 0.6699f, 0.554f, 0.0375f, 0.0375f, 0.6699f, 0.554f,
            COVER, T_SPEED, 0.5f, 0.482f, 0.024f, 0.05f, 0.5f, 0.482f,
            PLATE, T_BOOST, 0.2539f, 0.572f, 0.03f, 0.06f, 0.2739f, 0.517f,
            PLATE, T_BOOST, 0.7461f, 0.572f, 0.03f, 0.06f, 0.7261f, 0.517f,
            GIMBAL, T_TURN, 0.362f, 0.917f, 0.024f, 0.0288f, 0.362f, 0.8882f,
            GIMBAL, T_TURN, 0.41f, 0.917f, 0.024f, 0.0288f, 0.41f, 0.8882f,
            GIMBAL, T_TURN, 0.459f, 0.917f, 0.024f, 0.0288f, 0.459f, 0.8882f,
            GIMBAL, T_TURN, 0.541f, 0.917f, 0.024f, 0.0288f, 0.541f, 0.8882f,
            GIMBAL, T_TURN, 0.59f, 0.917f, 0.024f, 0.0288f, 0.59f, 0.8882f,
            GIMBAL, T_TURN, 0.638f, 0.917f, 0.024f, 0.0288f, 0.638f, 0.8882f,
        });
        T.put("bastille", new float[] {
            RECOIL, T_FIRE, 0.4995f, 0.2929f, 0.0319f, 0.0319f, 0.4995f, 0.2929f,
            RECOIL, T_FIRE, 0.3287f, 0.581f, 0.0364f, 0.0364f, 0.3287f, 0.581f,
            RECOIL, T_FIRE, 0.6703f, 0.581f, 0.0364f, 0.0364f, 0.6703f, 0.581f,
            COVER, T_SPEED, 0.5f, 0.419f, 0.025f, 0.05f, 0.5f, 0.419f,
            HATCH, T_FIRE, 0.397f, 0.437f, 0.022f, 0.022f, 0.397f, 0.437f,
            HATCH, T_FIRE, 0.603f, 0.437f, 0.022f, 0.022f, 0.603f, 0.437f,
            GIMBAL, T_TURN, 0.317f, 0.905f, 0.024f, 0.0288f, 0.317f, 0.8762f,
            GIMBAL, T_TURN, 0.37f, 0.905f, 0.024f, 0.0288f, 0.37f, 0.8762f,
            GIMBAL, T_TURN, 0.427f, 0.905f, 0.024f, 0.0288f, 0.427f, 0.8762f,
            GIMBAL, T_TURN, 0.573f, 0.905f, 0.024f, 0.0288f, 0.573f, 0.8762f,
            GIMBAL, T_TURN, 0.63f, 0.905f, 0.024f, 0.0288f, 0.63f, 0.8762f,
            GIMBAL, T_TURN, 0.683f, 0.905f, 0.024f, 0.0288f, 0.683f, 0.8762f,
        });
        T.put("secret_reaver", new float[] {
            RECOIL, T_FIRE, 0.393f, 0.3556f, 0.0195f, 0.0195f, 0.393f, 0.3556f,
            RECOIL, T_FIRE, 0.6021f, 0.3556f, 0.0195f, 0.0195f, 0.6021f, 0.3556f,
            RECOIL, T_FIRE, 0.393f, 0.4905f, 0.0195f, 0.0195f, 0.393f, 0.4905f,
            RECOIL, T_FIRE, 0.6021f, 0.4905f, 0.0195f, 0.0195f, 0.6021f, 0.4905f,
            RECOIL, T_FIRE, 0.393f, 0.6524f, 0.0195f, 0.0195f, 0.393f, 0.6524f,
            RECOIL, T_FIRE, 0.6021f, 0.6524f, 0.0195f, 0.0195f, 0.6021f, 0.6524f,
            FLEX, T_FIRE, 0.432f, 0.14f, 0.035f, 0.085f, 0.46f, 0.225f,
            FLEX, T_FIRE, 0.568f, 0.14f, 0.035f, 0.085f, 0.54f, 0.225f,
            DILATE, T_FIRE, 0.5f, 0.2f, 0.03f, 0.03f, 0.5f, 0.2f,
            GIMBAL, T_TURN, 0.378f, 0.929f, 0.022f, 0.0264f, 0.378f, 0.9026f,
            GIMBAL, T_TURN, 0.427f, 0.929f, 0.022f, 0.0264f, 0.427f, 0.9026f,
            GIMBAL, T_TURN, 0.476f, 0.929f, 0.022f, 0.0264f, 0.476f, 0.9026f,
            GIMBAL, T_TURN, 0.524f, 0.929f, 0.022f, 0.0264f, 0.524f, 0.9026f,
            GIMBAL, T_TURN, 0.573f, 0.929f, 0.022f, 0.0264f, 0.573f, 0.9026f,
            GIMBAL, T_TURN, 0.622f, 0.929f, 0.022f, 0.0264f, 0.622f, 0.9026f,
        });
        T.put("leviathan", new float[] {
            FLEX, T_DOOM, 0.456f, 0.057f, 0.015f, 0.045f, 0.468f, 0.1f,
            FLEX, T_DOOM, 0.544f, 0.057f, 0.015f, 0.045f, 0.532f, 0.1f,
            RECOIL, T_FIRE, 0.377f, 0.427f, 0.0147f, 0.0147f, 0.377f, 0.427f,
            RECOIL, T_FIRE, 0.62f, 0.427f, 0.0147f, 0.0147f, 0.62f, 0.427f,
            RECOIL, T_FIRE, 0.377f, 0.5729f, 0.0147f, 0.0147f, 0.377f, 0.5729f,
            RECOIL, T_FIRE, 0.62f, 0.5729f, 0.0147f, 0.0147f, 0.62f, 0.5729f,
            RECOIL, T_FIRE, 0.377f, 0.6702f, 0.0147f, 0.0147f, 0.377f, 0.6702f,
            RECOIL, T_FIRE, 0.62f, 0.6702f, 0.0147f, 0.0147f, 0.62f, 0.6702f,
            HATCH, T_DOOM, 0.5f, 0.7383f, 0.022f, 0.026f, 0.5f, 0.7383f,
        });
        T.put("moth", new float[] {
            PLATE, T_BOOST, 0.189f, 0.2749f, 0.1f, 0.05f, 0.3f, 0.2749f,
            PLATE, T_BOOST, 0.811f, 0.2749f, 0.1f, 0.05f, 0.7f, 0.2749f,
            PLATE, T_BOOST, 0.189f, 0.419f, 0.1f, 0.05f, 0.3f, 0.419f,
            PLATE, T_BOOST, 0.811f, 0.419f, 0.1f, 0.05f, 0.7f, 0.419f,
            PLATE, T_BOOST, 0.189f, 0.572f, 0.1f, 0.05f, 0.3f, 0.572f,
            PLATE, T_BOOST, 0.811f, 0.572f, 0.1f, 0.05f, 0.7f, 0.572f,
            FLEX, T_IDLE, 0.155f, 0.815f, 0.04f, 0.075f, 0.185f, 0.745f,
            FLEX, T_IDLE, 0.845f, 0.815f, 0.04f, 0.075f, 0.815f, 0.745f,
            RECOIL, T_FIRE, 0.4822f, 0.2749f, 0.0355f, 0.0355f, 0.4822f, 0.2749f,
            RECOIL, T_FIRE, 0.4822f, 0.437f, 0.0355f, 0.0355f, 0.4822f, 0.437f,
            RECOIL, T_FIRE, 0.4822f, 0.599f, 0.0355f, 0.0355f, 0.4822f, 0.599f,
            GIMBAL, T_TURN, 0.382f, 0.876f, 0.02f, 0.024f, 0.382f, 0.852f,
            GIMBAL, T_TURN, 0.427f, 0.897f, 0.02f, 0.024f, 0.427f, 0.873f,
            GIMBAL, T_TURN, 0.472f, 0.921f, 0.02f, 0.024f, 0.472f, 0.897f,
            GIMBAL, T_TURN, 0.524f, 0.921f, 0.02f, 0.024f, 0.524f, 0.897f,
            GIMBAL, T_TURN, 0.573f, 0.897f, 0.02f, 0.024f, 0.573f, 0.873f,
            GIMBAL, T_TURN, 0.614f, 0.876f, 0.02f, 0.024f, 0.614f, 0.852f,
        });
        T.put("cap_spartan", new float[] {
            RECOIL, T_FIRE, 0.3973f, 0.3649f, 0.0187f, 0.0187f, 0.3973f, 0.3649f,
            RECOIL, T_FIRE, 0.612f, 0.3649f, 0.0187f, 0.0187f, 0.612f, 0.3649f,
            RECOIL, T_FIRE, 0.3973f, 0.473f, 0.0187f, 0.0187f, 0.3973f, 0.473f,
            RECOIL, T_FIRE, 0.612f, 0.473f, 0.0187f, 0.0187f, 0.612f, 0.473f,
            RECOIL, T_FIRE, 0.3973f, 0.599f, 0.0187f, 0.0187f, 0.3973f, 0.599f,
            RECOIL, T_FIRE, 0.612f, 0.599f, 0.0187f, 0.0187f, 0.612f, 0.599f,
            RECOIL, T_FIRE, 0.3973f, 0.7521f, 0.0187f, 0.0187f, 0.3973f, 0.7521f,
            RECOIL, T_FIRE, 0.612f, 0.7521f, 0.0187f, 0.0187f, 0.612f, 0.7521f,
            COVER, T_SPEED, 0.5f, 0.6261f, 0.035f, 0.04f, 0.5f, 0.6261f,
            PLATE, T_SKILL|T_SHIELD, 0.3366f, 0.545f, 0.025f, 0.05f, 0.3616f, 0.545f,
            PLATE, T_SKILL|T_SHIELD, 0.6634f, 0.545f, 0.025f, 0.05f, 0.6384f, 0.545f,
            GIMBAL, T_TURN, 0.329f, 0.901f, 0.025f, 0.03f, 0.329f, 0.871f,
            GIMBAL, T_TURN, 0.386f, 0.901f, 0.025f, 0.03f, 0.386f, 0.871f,
            GIMBAL, T_TURN, 0.443f, 0.901f, 0.025f, 0.03f, 0.443f, 0.871f,
            GIMBAL, T_TURN, 0.557f, 0.901f, 0.025f, 0.03f, 0.557f, 0.871f,
            GIMBAL, T_TURN, 0.614f, 0.901f, 0.025f, 0.03f, 0.614f, 0.871f,
            GIMBAL, T_TURN, 0.671f, 0.901f, 0.025f, 0.03f, 0.671f, 0.871f,
        });
        T.put("spartan_capital_1", new float[] {
            RECOIL, T_FIRE, 0.498f, 0.25f, 0.03f, 0.03f, 0.498f, 0.25f,
            RECOIL, T_FIRE, 0.381f, 0.56f, 0.03f, 0.03f, 0.381f, 0.56f,
            RECOIL, T_FIRE, 0.615f, 0.56f, 0.03f, 0.03f, 0.615f, 0.56f,
            HATCH, T_LAUNCH, 0.295f, 0.459f, 0.028f, 0.05f, 0.295f, 0.459f,
            HATCH, T_LAUNCH, 0.705f, 0.459f, 0.028f, 0.05f, 0.705f, 0.459f,
            HATCH, T_LAUNCH, 0.295f, 0.645f, 0.028f, 0.05f, 0.295f, 0.645f,
            HATCH, T_LAUNCH, 0.705f, 0.645f, 0.028f, 0.05f, 0.705f, 0.645f,
            GIMBAL, T_TURN, 0.337f, 0.865f, 0.06f, 0.072f, 0.337f, 0.793f,
            GIMBAL, T_TURN, 0.663f, 0.865f, 0.06f, 0.072f, 0.663f, 0.793f,
        });
        T.put("spartan_capital_1_stage2", new float[] {
            RECOIL, T_FIRE, 0.5f, 0.26f, 0.03f, 0.03f, 0.5f, 0.26f,
            RECOIL, T_FIRE, 0.377f, 0.572f, 0.03f, 0.03f, 0.377f, 0.572f,
            RECOIL, T_FIRE, 0.621f, 0.572f, 0.03f, 0.03f, 0.621f, 0.572f,
            HATCH, T_LAUNCH, 0.273f, 0.469f, 0.028f, 0.05f, 0.273f, 0.469f,
            HATCH, T_LAUNCH, 0.727f, 0.469f, 0.028f, 0.05f, 0.727f, 0.469f,
            HATCH, T_LAUNCH, 0.273f, 0.654f, 0.028f, 0.05f, 0.273f, 0.654f,
            HATCH, T_LAUNCH, 0.727f, 0.654f, 0.028f, 0.05f, 0.727f, 0.654f,
            GIMBAL, T_TURN, 0.334f, 0.875f, 0.06f, 0.072f, 0.334f, 0.803f,
            GIMBAL, T_TURN, 0.666f, 0.875f, 0.06f, 0.072f, 0.666f, 0.803f,
        });
        float[] cyan = {0.5f, 0.85f, 1.0f}, amber = {1.0f, 0.7f, 0.35f}, red = {1.0f, 0.45f, 0.15f};
        for (String k : T.keySet()) GLOW.put(k, amber);
        GLOW.put("monolith", cyan);
        GLOW.put("leviathan", cyan);
        GLOW.put("cap_spartan", cyan);
        GLOW.put("secret_reaver", red);
    }

    private static final float[] NONE = new float[0];
    private static final HashMap<String, float[]> RES = new HashMap<String, float[]>();

    /** Part rows for a hull art (police copies share them); null = no moving parts. */
    static float[] parts(String art) {
        if (art == null) return null;
        float[] p = RES.get(art);
        if (p == null) {
            String k = art.startsWith(ModPoliceData.PREFIX) ? art.substring(ModPoliceData.PREFIX.length()) : art;
            p = T.get(k);
            if (p == null) p = NONE;
            RES.put(art, p);
        }
        return p.length == 0 ? null : p;
    }

    private static float[] glowOf(String art) {
        String k = art.startsWith(ModPoliceData.PREFIX) ? art.substring(ModPoliceData.PREFIX.length()) : art;
        float[] g = GLOW.get(k);
        return g == null ? GLOW.get("tempest") : g;
    }

    // ------------------------------------------------------------------ pure helpers (tested in VParts)
    /** Recoil offset 0..1 at age ms after the kick: fast out (20%), slower return; 0 outside. */
    static float recoil(long age) {
        if (age < 0 || age >= RECOIL_MS) return 0;
        float k = age / (float) RECOIL_MS;
        return k < 0.2f ? k / 0.2f : (1 - k) / 0.8f;
    }

    /** Openness after dt ms toward open or shut; a long frame does not snap it. */
    static float step(float o, float dtMs, boolean open) {
        if (dtMs <= 0) return o;
        if (dtMs > 100) dtMs = 100;
        o += open ? dtMs / OPEN_MS : -dtMs / CLOSE_MS;
        return o < 0 ? 0 : o > 1 ? 1 : o;
    }

    static float ease(float o) {
        return o * o * (3 - 2 * o);
    }

    /** Nozzle angle (degrees) for a turn rate (degrees per second): swings against the turn, capped. */
    static float gimbal(float turn) {
        float a = -turn * GIMBAL_GAIN;
        return a > GIMBAL_MAX ? GIMBAL_MAX : a < -GIMBAL_MAX ? -GIMBAL_MAX : a;
    }

    static float wrap(float d) {
        d %= 360;
        if (d > 180) d -= 360;
        if (d < -180) d += 360;
        return d;
    }

    /** Dilate pulse 0..1 at age ms after a shot. */
    static float pulse(long age) {
        return age < 0 || age >= DILATE_MS ? 0 : 1 - age / (float) DILATE_MS;
    }

    // ------------------------------------------------------------------ state and events
    static final class S {
        long firedAt = -99999, launchAt = -99999, shieldUpAt = -99999, last;
        float spin = Float.NaN, turn, top, ema, shield = -1;
        float[] open;
    }

    private static final Map<Element, S> ST = Collections.synchronizedMap(new WeakHashMap<Element, S>());
    static volatile long skillAt = -99999;

    /** ModLive.fired: the ship just fired. */
    static void fired(Element e) {
        try {
            if (e == null) return;
            S s = ST.get(e);
            if (s == null) return;   // only ships drawn at least once (and only hulls with parts get state)
            s.firedAt = System.currentTimeMillis();
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModAegisDrones refill: a carrier (police Citadel included) launched its drone wing. Doors only, no launch animation. */
    static void launch(Element g) {
        try {
            S s = g == null ? null : ST.get(g);
            if (s != null) s.launchAt = System.currentTimeMillis();
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModSkill.cast: the player used a skill. */
    static void skill() {
        skillAt = System.currentTimeMillis();
    }

    private static boolean doom() {
        try {
            return ModTitan.busy() || ModTitan.overcharged();
        } catch (Throwable t) {
            return false;
        }
    }

    // ------------------------------------------------------------------ drawing
    private static final Vector2 c0 = new Vector2(), tv = new Vector2(), tv2 = new Vector2();
    private static Texture tx;
    private static float bx, by, bw, bsp;

    /**
     * ModLive.layers, over the hull and under its light layer: x, y = hull centre (screen centre for the player), w = hull
     * canvas size, sp = spin. ModFx.relative is already set for the player.
     */
    static void draw(Element e, String art, float x, float y, float w, float sp, long t) {
        float[] p = parts(art);
        if (p == null || e == null) return;
        boolean was = ModFx.cosmetic;
        try {
            if (ModVfx.quality() == ModVfx.LOW || !ModVfx.largeOk() || e.life <= 0 || ModFx.budget < 250) return;   // parts yield to lights and damage
            Texture h = ModArt.ready(art);
            if (h == null || h.name <= 0) return;
            S s = ST.get(e);
            if (s == null) { s = new S(); s.last = t; ST.put(e, s); }
            if (t - s.last > 250) { s.spin = Float.NaN; s.turn = 0; }   // back on screen: no stale turn spike
            float dt = Math.max(0, Math.min(100, t - s.last));
            s.last = t;
            // motion inputs
            float spd = e.speed == null ? 0 : e.speed.length();
            s.top = Math.max(spd, s.top * (float) Math.exp(-dt / 30000.0));
            s.ema += (spd - s.ema) * Math.min(1, dt / 4000f);
            if (!Float.isNaN(s.spin) && dt > 0) s.turn += (wrap(sp - s.spin) * 1000f / dt - s.turn) * Math.min(1, dt / 150f);
            s.spin = sp;
            float sf = ModV34.shieldFrac(e);
            if (sf >= 0 && s.shield >= 0 && sf > s.shield + 1e-4f && sf < 1) s.shieldUpAt = t;
            s.shield = sf;
            boolean boost = e instanceof PlayerShip ? ((PlayerShip) e).isBoosterEnabled
                : s.top > 1 && spd > 1.12f * s.ema && spd > 0.9f * s.top;   // NPCs: a surge above their cruise
            // high speed: the player near its learnt top; NPCs (which cruise at their top) only while speeding up past cruise
            boolean fast = boost || (e.isPlayer && (ModShipFx.overCap() || (s.top > 1 && spd > 0.85f * s.top)))
                || (!e.isPlayer && s.top > 1 && spd > 0.85f * s.top && spd > 1.05f * s.ema);
            int on = T_IDLE | T_TURN;
            if (t - s.firedAt < FIRE_HOLD_MS) on |= T_FIRE;
            if (boost) on |= T_BOOST;
            if (fast) on |= T_SPEED;
            if (e.isPlayer && t - skillAt < SKILL_HOLD_MS) on |= T_SKILL;
            if (e.isPlayer && doom()) on |= T_DOOM;
            if (t - s.shieldUpAt < SHIELD_HOLD_MS) on |= T_SHIELD;
            if (t - s.launchAt < LAUNCH_HOLD_MS) on |= T_LAUNCH;
            int n = p.length / ROW;
            if (s.open == null || s.open.length != n) s.open = new float[n];
            ModFx.cosmetic = true;
            tx = h; bx = x; by = y; bw = w; bsp = sp;
            float[] gc = glowOf(art);
            int rec = 0;
            for (int i = 0; i < n; i++) {
                int o = i * ROW, type = (int) p[o], trig = (int) p[o + 1];
                float u = p[o + 2], v = p[o + 3], hw = p[o + 4], hh = p[o + 5], pu = p[o + 6], pv = p[o + 7];
                s.open[i] = step(s.open[i], dt, (trig & on) != 0);
                float k = ease(s.open[i]);
                float side = u < 0.5f ? -1 : 1;
                switch (type) {
                    case RECOIL: {
                        float kk = recoil(t - s.firedAt - (rec++ % 4) * STAGGER_MS);
                        if (kk <= 0.01f) break;
                        copy(u, v, hw, hh, u, v, 0, 0, kk * 0.3f * hh * w, 1 - 0.04f * kk, 1);
                        at(u, v - hh);
                        ModFx.spr("fx_glow", tv.x, tv.y, hh * w * 1.6f, hh * w * 1.6f, 0, 1.0f, 0.8f, 0.5f, 0.45f * kk, true);
                        break;
                    }
                    case GIMBAL: {
                        float a = gimbal(s.turn);
                        if (Math.abs(a) < 0.4f) break;
                        copy(u, v, hw, hh, pu, pv, a, 0, 0, 1, 1);
                        break;
                    }
                    case HATCH: {
                        if (k <= 0.01f) break;
                        dark(u, v, hw, hh, 0.03f, 0.03f, 0.04f, 0.92f);
                        at(u, v);
                        ModFx.spr("fx_glow", tv.x, tv.y, 2 * hw * w * (0.4f + k), 2 * hh * w * 1.2f, sp, gc[0], gc[1], gc[2], 0.55f * k, true);
                        float d = k * hw * 0.9f * w;   // each half slides out by up to 90% of its width
                        half(u - hw / 2, v, hw / 2, hh, -d);
                        half(u + hw / 2, v, hw / 2, hh, d);
                        break;
                    }
                    case COVER: {
                        if (k <= 0.01f) break;
                        float v0 = v - hh, v1 = v - hh + 2 * hh * k;   // closes from the forward edge
                        ModFx.flatNext = true;
                        at(u, (v0 + v1) / 2);
                        ModFx.sprTex(tx, tv.x, tv.y, 2 * hw * w, (v1 - v0) * w, sp, 0.2f, 0.21f, 0.24f, 0.95f, false, u - hw, v0, u + hw, v1);
                        at(u - hw, v1);
                        tv2.set(tv);
                        at(u + hw, v1);
                        ModFx.strip("fx_beam", tv2.x, tv2.y, tv.x, tv.y, Math.max(2, hh * w * 0.12f), 0.75f, 0.8f, 0.85f, 0.5f * k, true);
                        break;
                    }
                    case PLATE: case FLEX: {
                        float a;
                        if ((trig & T_IDLE) != 0) a = FLUTTER_DEG * (float) Math.sin(t / 700.0d + i * 1.3d) * -side;
                        else {
                            if (k <= 0.01f) break;
                            a = (type == PLATE ? PLATE_DEG : FLEX_DEG) * k * -side;
                        }
                        if (type == PLATE) dark(u, v, hw, hh, 0.04f, 0.04f, 0.05f, 0.7f * Math.min(1, Math.abs(a) / 2));
                        copy(u, v, hw, hh, pu, pv, a, 0, 0, 1, 1);
                        break;
                    }
                    case DILATE: {
                        float kk = pulse(t - s.firedAt);
                        if (kk <= 0.01f) break;
                        at(u, v);
                        float r = hw * w * (1.2f + 1.3f * (1 - kk));
                        ModFx.spr("fx_glow", tv.x, tv.y, r * 2, r * 2, 0, 1.0f, 0.55f, 0.15f, 0.8f * kk, true);
                        ModFx.spr("fx_glow", tv.x, tv.y, r, r, 0, 1.0f, 0.85f, 0.5f, 0.6f * kk, true);
                        break;
                    }
                    default: break;
                }
            }
        } catch (Throwable th) {
            // cosmetic
        } finally {
            ModFx.cosmetic = was;
            ModFx.flatNext = false;
            tx = null;
        }
    }

    /** Canvas point (u, v) to world (screen for the player) into tv. */
    private static void at(float u, float v) {
        c0.set(bx, by);
        ModFx.local(c0, bsp, (u - 0.5f) * bw, (v - 0.5f) * bw, tv);
    }

    /** Copy of the hull rectangle (u, v, hw, hh), rotated by a degrees about the pivot, moved by (dx, dy) ship-local, scaled. */
    private static void copy(float u, float v, float hw, float hh, float pu, float pv, float a, float dx, float dy, float sc, float alpha) {
        c0.set(bx, by);
        ModFx.local(c0, bsp, (pu - 0.5f) * bw + dx, (pv - 0.5f) * bw + dy, tv2);
        ModFx.local(tv2, bsp + a, (u - pu) * bw * sc, (v - pv) * bw * sc, tv);
        ModFx.sprTex(tx, tv.x, tv.y, 2 * hw * bw * sc, 2 * hh * bw * sc, bsp + a, 1, 1, 1, alpha, false, u - hw, v - hh, u + hw, v + hh);
    }

    /** One half of a hatch, slid sideways (ship-local x) by d. */
    private static void half(float u, float v, float hw, float hh, float d) {
        copy(u, v, hw, hh, u, v, 0, d, 0, 1, 1);
    }

    /** Flat dark silhouette of the hull rectangle (the opening under a moved part). */
    private static void dark(float u, float v, float hw, float hh, float r, float g, float b, float a) {
        if (a <= 0.01f) return;
        at(u, v);
        ModFx.flatNext = true;
        ModFx.sprTex(tx, tv.x, tv.y, 2 * hw * bw, 2 * hh * bw, bsp, r, g, b, a, false, u - hw, v - hh, u + hw, v + hh);
    }
}
