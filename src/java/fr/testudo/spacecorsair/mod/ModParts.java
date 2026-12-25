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
 *   DILATE  a mouth / maw / crystal swells and glows on each shot, or breathes slowly (heart, sacs, core sun).
 *   SWAY    tentacle-like legs sway about their root, wider and quicker while boosting.
 *   SPIN    a round cutout (scripts/gen_parts78.py, APK art) turns: solar discs slowly with a slight tilt, Ironclad towers
 *           sweep, Warden titan rings spin up with speed. Police copies skip it (cutouts carry the base colours).
 *   SLIDE   a part slides out (Reaver flagship centre nose spike). STATIC redraws a hull piece over a spinning part.
 * All 23 hulls of the review (owner picks 2026-12-15, PARTS-PLAN.md), on the art the page showed: form I hulls and
 * flagships, Crimson Throne base / s1 / s4-s5, the three new roster titans, Citadel form I and s2 (placed by hand: the page
 * art differs from the shipped art). Police copies (pol_*) share the geometry. Other refit stages: turret recoil only, at
 * the pads of that stage (v50 stageRecoil); their other parts sit elsewhere on each stage's art. Kre'tari flagship tentacles keep their existing 8-frame appendage loop. Owner notes that add gameplay (extra
 * drones, Warden titan overcharge, missiles out of hatches, missile-rod reload) and the Varn tractor arm are not built.
 * Low quality: none. Large-only layer: skipped while ModVfx.largeOk() is false.
 */
public final class ModParts {
    private ModParts() {}

    static final int RECOIL = 0, GIMBAL = 1, HATCH = 2, COVER = 3, PLATE = 4, FLEX = 5, DILATE = 6, SWAY = 7, SPIN = 8,
        SLIDE = 9, STATIC = 10;
    static final int T_FIRE = 1, T_BOOST = 2, T_SKILL = 4, T_IDLE = 8, T_DOOM = 16, T_SHIELD = 32, T_LAUNCH = 64,
        T_SPEED = 128, T_TURN = 256, T_HARVEST = 512;
    /** Row: type, trigger mask, u, v (centre on the 1024 canvas, 0..1), hw, hh (half size), pu, pv (pivot). */
    static final int ROW = 8;

    static final long RECOIL_MS = 170, STAGGER_MS = 45, FIRE_HOLD_MS = 650, SKILL_HOLD_MS = 1600, LAUNCH_HOLD_MS = 1800,
        SHIELD_HOLD_MS = 600, DILATE_MS = 420;
    static final float OPEN_MS = 180, CLOSE_MS = 500;
    static final float PLATE_DEG = 7, FLEX_DEG = 9, FLUTTER_DEG = 3, GIMBAL_MAX = 8, GIMBAL_GAIN = 0.08f;
    static final float SWAY_DEG = 3, SWAY_BOOST_DEG = 4, SWIVEL_DEG = 15, RING_IDLE = 25, RING_FULL = 300, TILT = 0.06f,
        BREATHE = 0.05f, DILATE_K = 0.18f;

    static final HashMap<String, float[]> T = new HashMap<String, float[]>();
    /** Inner glow of hatches per hull. */
    static final HashMap<String, float[]> GLOW = new HashMap<String, float[]>();
    /** Round cutout textures of the SPIN rows per art, in table order. */
    static final HashMap<String, String[]> CUT = new HashMap<String, String[]>();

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
        T.put("crimson_throne", new float[] {
            HATCH, T_FIRE|T_DOOM, 0.5005f, 0.122f, 0.035f, 0.02f, 0.5005f, 0.122f,
            RECOIL, T_FIRE, 0.3785f, 0.3288f, 0.0195f, 0.0195f, 0.3785f, 0.3288f,
            RECOIL, T_FIRE, 0.6225f, 0.3288f, 0.0195f, 0.0195f, 0.6225f, 0.3288f,
            RECOIL, T_FIRE, 0.368f, 0.4666f, 0.0195f, 0.0195f, 0.368f, 0.4666f,
            RECOIL, T_FIRE, 0.633f, 0.4666f, 0.0195f, 0.0195f, 0.633f, 0.4666f,
            RECOIL, T_FIRE, 0.368f, 0.7127f, 0.0195f, 0.0195f, 0.368f, 0.7127f,
            RECOIL, T_FIRE, 0.633f, 0.7127f, 0.0195f, 0.0195f, 0.633f, 0.7127f,
            HATCH, T_FIRE|T_DOOM, 0.5005f, 0.565f, 0.05f, 0.04f, 0.5005f, 0.565f,
        });
        T.put("crimson_throne_stage1", new float[] {
            HATCH, T_FIRE|T_DOOM, 0.5f, 0.1321f, 0.035f, 0.02f, 0.5f, 0.1321f,
            RECOIL, T_FIRE, 0.5f, 0.2523f, 0.0168f, 0.0168f, 0.5f, 0.2523f,
            RECOIL, T_FIRE, 0.3776f, 0.3448f, 0.0196f, 0.0196f, 0.3776f, 0.3448f,
            RECOIL, T_FIRE, 0.6189f, 0.3448f, 0.0196f, 0.0196f, 0.6189f, 0.3448f,
            RECOIL, T_FIRE, 0.3776f, 0.465f, 0.0196f, 0.0196f, 0.3776f, 0.465f,
            RECOIL, T_FIRE, 0.6189f, 0.465f, 0.0196f, 0.0196f, 0.6189f, 0.465f,
            HATCH, T_FIRE|T_DOOM, 0.5f, 0.576f, 0.05f, 0.04f, 0.5f, 0.576f,
        });
        T.put("crimson_throne_stage5", new float[] {
            HATCH, T_FIRE|T_DOOM, 0.5f, 0.1439f, 0.035f, 0.025f, 0.5f, 0.1439f,
            RECOIL, T_FIRE, 0.3698f, 0.3375f, 0.026f, 0.026f, 0.3698f, 0.3375f,
            RECOIL, T_FIRE, 0.6302f, 0.3375f, 0.026f, 0.026f, 0.6302f, 0.3375f,
            RECOIL, T_FIRE, 0.3698f, 0.4574f, 0.026f, 0.026f, 0.3698f, 0.4574f,
            RECOIL, T_FIRE, 0.6302f, 0.4574f, 0.026f, 0.026f, 0.6302f, 0.4574f,
            RECOIL, T_FIRE, 0.3698f, 0.7063f, 0.026f, 0.026f, 0.3698f, 0.7063f,
            RECOIL, T_FIRE, 0.6302f, 0.7063f, 0.026f, 0.026f, 0.6302f, 0.7063f,
            HATCH, T_FIRE|T_DOOM, 0.5f, 0.5772f, 0.07f, 0.05f, 0.5f, 0.5772f,
        });
        T.put("cap_reaver", new float[] {
            FLEX, T_FIRE, 0.4165f, 0.1038f, 0.03f, 0.06f, 0.4365f, 0.1638f,
            FLEX, T_FIRE, 0.5835f, 0.1038f, 0.03f, 0.06f, 0.5635f, 0.1638f,
            SLIDE, T_FIRE, 0.5f, 0.0968f, 0.02f, 0.05f, 0.5f, 0.0768f,
            HATCH, T_FIRE, 0.5111f, 0.455f, 0.04f, 0.06f, 0.5111f, 0.455f,
            RECOIL, T_FIRE, 0.3942f, 0.3559f, 0.0223f, 0.0223f, 0.3942f, 0.3559f,
            RECOIL, T_FIRE, 0.6113f, 0.3559f, 0.0223f, 0.0223f, 0.6113f, 0.3559f,
            RECOIL, T_FIRE, 0.3942f, 0.518f, 0.0223f, 0.0223f, 0.3942f, 0.518f,
            RECOIL, T_FIRE, 0.6113f, 0.518f, 0.0223f, 0.0223f, 0.6113f, 0.518f,
            RECOIL, T_FIRE, 0.3942f, 0.7071f, 0.0223f, 0.0223f, 0.3942f, 0.7071f,
            RECOIL, T_FIRE, 0.6113f, 0.7071f, 0.0223f, 0.0223f, 0.6113f, 0.7071f,
        });
        T.put("secret_ironclad", new float[] {
            RECOIL, T_FIRE, 0.2961f, 0.4006f, 0.0325f, 0.0325f, 0.2961f, 0.4006f,
            RECOIL, T_FIRE, 0.7087f, 0.4006f, 0.0325f, 0.0325f, 0.7087f, 0.4006f,
            RECOIL, T_FIRE, 0.2961f, 0.5625f, 0.0325f, 0.0325f, 0.2961f, 0.5625f,
            RECOIL, T_FIRE, 0.7087f, 0.5625f, 0.0325f, 0.0325f, 0.7087f, 0.5625f,
            RECOIL, T_FIRE, 0.2961f, 0.7244f, 0.0325f, 0.0325f, 0.2961f, 0.7244f,
            RECOIL, T_FIRE, 0.7087f, 0.7244f, 0.0325f, 0.0325f, 0.7087f, 0.7244f,
            HATCH, T_FIRE, 0.4646f, 0.4635f, 0.012f, 0.025f, 0.4646f, 0.4635f,
            HATCH, T_FIRE, 0.5518f, 0.4635f, 0.012f, 0.025f, 0.5518f, 0.4635f,
        });
        T.put("cap_ironclad", new float[] {
            SPIN, T_IDLE, 0.184f, 0.199f, 0.067f, 0.067f, 1.0f, 0.0f,
            SPIN, T_IDLE, 0.816f, 0.199f, 0.067f, 0.067f, 1.0f, 0.0f,
            SPIN, T_IDLE, 0.17f, 0.77f, 0.067f, 0.067f, 1.0f, 0.0f,
            SPIN, T_IDLE, 0.83f, 0.77f, 0.067f, 0.067f, 1.0f, 0.0f,
            RECOIL, T_FIRE, 0.21f, 0.419f, 0.0331f, 0.0331f, 0.21f, 0.419f,
            RECOIL, T_FIRE, 0.789f, 0.419f, 0.0331f, 0.0331f, 0.789f, 0.419f,
            RECOIL, T_FIRE, 0.21f, 0.59f, 0.0331f, 0.0331f, 0.21f, 0.59f,
            RECOIL, T_FIRE, 0.789f, 0.59f, 0.0331f, 0.0331f, 0.789f, 0.59f,
            RECOIL, T_FIRE, 0.21f, 0.7701f, 0.0331f, 0.0331f, 0.21f, 0.7701f,
            RECOIL, T_FIRE, 0.789f, 0.7701f, 0.0331f, 0.0331f, 0.789f, 0.7701f,
        });
        T.put("cap_kretari", new float[] {
            DILATE, T_FIRE, 0.3904f, 0.3649f, 0.0239f, 0.0239f, 0.3904f, 0.3649f,
            DILATE, T_FIRE, 0.6195f, 0.3649f, 0.0239f, 0.0239f, 0.6195f, 0.3649f,
            DILATE, T_FIRE, 0.3655f, 0.509f, 0.0239f, 0.0239f, 0.3655f, 0.509f,
            DILATE, T_FIRE, 0.6245f, 0.509f, 0.0239f, 0.0239f, 0.6245f, 0.509f,
            DILATE, T_FIRE, 0.3854f, 0.608f, 0.0239f, 0.0239f, 0.3854f, 0.608f,
            DILATE, T_FIRE, 0.6195f, 0.608f, 0.0239f, 0.0239f, 0.6195f, 0.608f,
            DILATE, T_IDLE, 0.5f, 0.437f, 0.0448f, 0.0448f, 0.5f, 0.437f,
            FLEX, T_IDLE, 0.3008f, 0.3109f, 0.03f, 0.05f, 0.3308f, 0.3509f,
            FLEX, T_IDLE, 0.6992f, 0.3109f, 0.03f, 0.05f, 0.6692f, 0.3509f,
        });
        T.put("kretari_battleship_1", new float[] {
            DILATE, T_FIRE, 0.4265f, 0.3691f, 0.0321f, 0.0321f, 0.4265f, 0.3691f,
            DILATE, T_FIRE, 0.5601f, 0.3691f, 0.0321f, 0.0321f, 0.5601f, 0.3691f,
            DILATE, T_FIRE, 0.4265f, 0.5779f, 0.0321f, 0.0321f, 0.4265f, 0.5779f,
            DILATE, T_FIRE, 0.5601f, 0.5779f, 0.0321f, 0.0321f, 0.5601f, 0.5779f,
            SWAY, T_IDLE|T_BOOST, 0.3263f, 0.8342f, 0.06f, 0.07f, 0.3663f, 0.7642f,
            SWAY, T_IDLE|T_BOOST, 0.6737f, 0.8342f, 0.06f, 0.07f, 0.6337f, 0.7642f,
            DILATE, T_IDLE, 0.4599f, 0.7867f, 0.0267f, 0.0267f, 0.4599f, 0.7867f,
            DILATE, T_IDLE, 0.52f, 0.7867f, 0.0267f, 0.0267f, 0.52f, 0.7867f,
        });
        T.put("cap_varn", new float[] {
            HATCH, T_HARVEST, 0.3f, 0.455f, 0.06f, 0.025f, 0.3f, 0.455f,
            HATCH, T_HARVEST, 0.7f, 0.455f, 0.06f, 0.025f, 0.7f, 0.455f,
            HATCH, T_HARVEST, 0.3f, 0.572f, 0.06f, 0.025f, 0.3f, 0.572f,
            HATCH, T_HARVEST, 0.7f, 0.572f, 0.06f, 0.025f, 0.7f, 0.572f,
            HATCH, T_HARVEST, 0.3f, 0.6711f, 0.06f, 0.025f, 0.3f, 0.6711f,
            HATCH, T_HARVEST, 0.7f, 0.6711f, 0.06f, 0.025f, 0.7f, 0.6711f,
            COVER, T_SPEED, 0.5f, 0.3829f, 0.02f, 0.05f, 0.5f, 0.3829f,
            RECOIL, T_FIRE, 0.3938f, 0.3469f, 0.025f, 0.025f, 0.3938f, 0.3469f,
            RECOIL, T_FIRE, 0.6062f, 0.3469f, 0.025f, 0.025f, 0.6062f, 0.3469f,
            RECOIL, T_FIRE, 0.4f, 0.491f, 0.025f, 0.025f, 0.4f, 0.491f,
            RECOIL, T_FIRE, 0.6062f, 0.491f, 0.025f, 0.025f, 0.6062f, 0.491f,
            RECOIL, T_FIRE, 0.4f, 0.6711f, 0.025f, 0.025f, 0.4f, 0.6711f,
            RECOIL, T_FIRE, 0.6062f, 0.6711f, 0.025f, 0.025f, 0.6062f, 0.6711f,
        });
        T.put("cap_helion", new float[] {
            SPIN, T_IDLE, 0.2171f, 0.527f, 0.1586f, 0.1586f, 0.0f, 0.0f,
            SPIN, T_IDLE, 0.7545f, 0.527f, 0.1586f, 0.1586f, 0.0f, 0.0f,
            STATIC, T_IDLE, 0.2964f, 0.527f, 0.0793f, 0.022f, 0.2964f, 0.527f,
            STATIC, T_IDLE, 0.6752f, 0.527f, 0.0793f, 0.022f, 0.6752f, 0.527f,
            DILATE, T_IDLE, 0.4902f, 0.518f, 0.0493f, 0.0493f, 0.4902f, 0.518f,
            PLATE, T_BOOST, 0.2964f, 0.8151f, 0.03f, 0.05f, 0.3264f, 0.7751f,
            PLATE, T_BOOST, 0.7036f, 0.8151f, 0.03f, 0.05f, 0.6736f, 0.7751f,
            RECOIL, T_FIRE, 0.4385f, 0.3495f, 0.0254f, 0.0254f, 0.4385f, 0.3495f,
            RECOIL, T_FIRE, 0.5539f, 0.3495f, 0.0254f, 0.0254f, 0.5539f, 0.3495f,
            RECOIL, T_FIRE, 0.4385f, 0.4128f, 0.0254f, 0.0254f, 0.4385f, 0.4128f,
            RECOIL, T_FIRE, 0.5539f, 0.4128f, 0.0254f, 0.0254f, 0.5539f, 0.4128f,
            RECOIL, T_FIRE, 0.4385f, 0.6787f, 0.0254f, 0.0254f, 0.4385f, 0.6787f,
            RECOIL, T_FIRE, 0.5539f, 0.6787f, 0.0254f, 0.0254f, 0.5539f, 0.6787f,
            RECOIL, T_FIRE, 0.4385f, 0.7462f, 0.0254f, 0.0254f, 0.4385f, 0.7462f,
            RECOIL, T_FIRE, 0.5539f, 0.7462f, 0.0254f, 0.0254f, 0.5539f, 0.7462f,
        });
        T.put("cap_warden", new float[] {
            RECOIL, T_FIRE, 0.4085f, 0.3559f, 0.0166f, 0.0166f, 0.4085f, 0.3559f,
            RECOIL, T_FIRE, 0.5915f, 0.3559f, 0.0166f, 0.0166f, 0.5915f, 0.3559f,
            RECOIL, T_FIRE, 0.4085f, 0.473f, 0.0166f, 0.0166f, 0.4085f, 0.473f,
            RECOIL, T_FIRE, 0.5915f, 0.473f, 0.0166f, 0.0166f, 0.5915f, 0.473f,
            RECOIL, T_FIRE, 0.4168f, 0.59f, 0.0166f, 0.0166f, 0.4168f, 0.59f,
            RECOIL, T_FIRE, 0.5832f, 0.59f, 0.0166f, 0.0166f, 0.5832f, 0.59f,
            RECOIL, T_FIRE, 0.4168f, 0.7071f, 0.0166f, 0.0166f, 0.4168f, 0.7071f,
            RECOIL, T_FIRE, 0.5832f, 0.7071f, 0.0166f, 0.0166f, 0.5832f, 0.7071f,
            RECOIL, T_FIRE, 0.4168f, 0.8151f, 0.0166f, 0.0166f, 0.4168f, 0.8151f,
            RECOIL, T_FIRE, 0.5832f, 0.8151f, 0.0166f, 0.0166f, 0.5832f, 0.8151f,
            HATCH, T_LAUNCH|T_SKILL, 0.5042f, 0.545f, 0.025f, 0.05f, 0.5042f, 0.545f,
            GIMBAL, T_TURN, 0.362f, 0.93f, 0.02f, 0.024f, 0.362f, 0.906f,
            GIMBAL, T_TURN, 0.41f, 0.93f, 0.02f, 0.024f, 0.41f, 0.906f,
            GIMBAL, T_TURN, 0.456f, 0.93f, 0.02f, 0.024f, 0.456f, 0.906f,
            GIMBAL, T_TURN, 0.5f, 0.93f, 0.02f, 0.024f, 0.5f, 0.906f,
            GIMBAL, T_TURN, 0.544f, 0.93f, 0.02f, 0.024f, 0.544f, 0.906f,
            GIMBAL, T_TURN, 0.591f, 0.93f, 0.02f, 0.024f, 0.591f, 0.906f,
            GIMBAL, T_TURN, 0.638f, 0.93f, 0.02f, 0.024f, 0.638f, 0.906f,
        });
        T.put("helion_titan_1", new float[] {
            PLATE, T_BOOST, 0.2412f, 0.42f, 0.07f, 0.09f, 0.3212f, 0.42f,
            PLATE, T_BOOST, 0.7588f, 0.42f, 0.07f, 0.09f, 0.6788f, 0.42f,
            DILATE, T_IDLE, 0.51f, 0.21f, 0.0478f, 0.0478f, 0.51f, 0.21f,
            RECOIL, T_FIRE, 0.4204f, 0.31f, 0.0398f, 0.0398f, 0.4204f, 0.31f,
            RECOIL, T_FIRE, 0.5896f, 0.31f, 0.0398f, 0.0398f, 0.5896f, 0.31f,
            RECOIL, T_FIRE, 0.4204f, 0.43f, 0.0398f, 0.0398f, 0.4204f, 0.43f,
            RECOIL, T_FIRE, 0.5896f, 0.43f, 0.0398f, 0.0398f, 0.5896f, 0.43f,
            RECOIL, T_FIRE, 0.4204f, 0.55f, 0.0398f, 0.0398f, 0.4204f, 0.55f,
            RECOIL, T_FIRE, 0.5896f, 0.55f, 0.0398f, 0.0398f, 0.5896f, 0.55f,
        });
        T.put("warden_titan_1", new float[] {
            FLEX, T_DOOM, 0.385f, 0.13f, 0.02f, 0.07f, 0.39f, 0.2f,
            FLEX, T_DOOM, 0.615f, 0.13f, 0.02f, 0.07f, 0.61f, 0.2f,
            SPIN, T_IDLE, 0.3435f, 0.855f, 0.061f, 0.061f, 2.0f, 0.0f,
            SPIN, T_IDLE, 0.6565f, 0.855f, 0.061f, 0.061f, 2.0f, 0.0f,
            HATCH, T_SKILL|T_BOOST, 0.375f, 0.559f, 0.03f, 0.06f, 0.375f, 0.559f,
            HATCH, T_SKILL|T_BOOST, 0.625f, 0.559f, 0.03f, 0.06f, 0.625f, 0.559f,
            RECOIL, T_FIRE, 0.42f, 0.6671f, 0.032f, 0.032f, 0.42f, 0.6671f,
            RECOIL, T_FIRE, 0.58f, 0.6671f, 0.032f, 0.032f, 0.58f, 0.6671f,
            RECOIL, T_FIRE, 0.4f, 0.4312f, 0.032f, 0.032f, 0.4f, 0.4312f,
            RECOIL, T_FIRE, 0.6f, 0.4312f, 0.032f, 0.032f, 0.6f, 0.4312f,
        });
        T.put("crimson_throne_stage4", T.get("crimson_throne_stage5"));   // s4 is a fainter s5: same layout
        float[] cyan = {0.5f, 0.85f, 1.0f}, amber = {1.0f, 0.7f, 0.35f}, red = {1.0f, 0.45f, 0.15f};
        for (String k : T.keySet()) GLOW.put(k, amber);
        GLOW.put("monolith", cyan);
        GLOW.put("leviathan", cyan);
        GLOW.put("cap_spartan", cyan);
        GLOW.put("secret_reaver", red);
        float[] violet = {0.75f, 0.4f, 1.0f}, gold = {1.0f, 0.82f, 0.4f}, blood = {1.0f, 0.2f, 0.12f};
        GLOW.put("cap_kretari", violet);
        GLOW.put("kretari_battleship_1", violet);
        GLOW.put("cap_helion", gold);
        GLOW.put("helion_titan_1", gold);
        GLOW.put("cap_reaver", red);
        GLOW.put("crimson_throne", red);
        GLOW.put("crimson_throne_stage1", red);
        GLOW.put("crimson_throne_stage5", blood);
        GLOW.put("crimson_throne_stage4", blood);
        GLOW.put("cap_warden", cyan);
        GLOW.put("warden_titan_1", cyan);
        // round cutouts (scripts/gen_parts78.py) for SPIN rows, in table order: <art>_part<k>
        for (Map.Entry<String, float[]> en : T.entrySet()) {
            float[] p = en.getValue();
            int k = 0;
            for (int o = 0; o + ROW <= p.length; o += ROW) if ((int) p[o] == SPIN) k++;
            if (k == 0) continue;
            String[] n = new String[k];
            for (int i = 0; i < k; i++) n[i] = en.getKey() + "_part" + i;
            CUT.put(en.getKey(), n);
        }
    }

    /** Ironclad armour look (ModIronclad.plates draws <art>_armoured / _stripped over the hull): parts copy from it. */
    private static final HashMap<String, String[]> PLATE_ART = new HashMap<String, String[]>();
    static {
        PLATE_ART.put("secret_ironclad", new String[] {"secret_ironclad_armoured", "secret_ironclad_stripped"});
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
            if (p == null) p = stageRecoil(k);
            if (p == null) p = NONE;
            RES.put(art, p);
        }
        return p.length == 0 ? null : p;
    }

    /** v50 (FX plan item 4 leftover): refit-stage art the review did not place by hand ("<base>_stage<N>") gets turret recoil
     *  at the turret pads that stage really uses (ModV38 stage pads, else the hull's default mounts), sized like the base
     *  hull's recoil rows. Hatches, nozzles and plates stay base-only: their positions differ on each stage's art. */
    static float[] stageRecoil(String art) {
        int i = art == null ? -1 : art.lastIndexOf("_stage");
        if (i <= 0 || art.length() != i + 7) return null;
        int stage = art.charAt(i + 6) - '0';
        if (stage < 1 || stage > 5) return null;
        String base = art.substring(0, i);
        float[] b = T.get(base);
        if (b == null) return null;
        float hw = -1, hh = -1;
        for (int o = 0; o + ROW <= b.length; o += ROW) if ((int) b[o] == RECOIL) { hw = b[o + 4]; hh = b[o + 5]; break; }
        if (hw <= 0) return null;
        float[] uv = mountsUv(base, stage);
        if (uv == null || uv.length == 0) return null;
        float[] out = new float[uv.length / 2 * ROW];
        for (int m = 0; m < uv.length / 2; m++) {
            float u = uv[2 * m], v = uv[2 * m + 1];
            if (u - hw < 0 || u + hw > 1 || v - hh < 0 || v + hh > 1) return null;   // a pad outside the canvas: wrong table
            int o = m * ROW;
            out[o] = RECOIL; out[o + 1] = T_FIRE; out[o + 2] = u; out[o + 3] = v;
            out[o + 4] = hw; out[o + 5] = hh; out[o + 6] = u; out[o + 7] = v;
        }
        return out;
    }

    /** Turret pad centres (u, v on the 1024 canvas) of a hull art at a stage, or null. */
    static float[] mountsUv(String base, int stage) {
        try {
            for (ModShips.Hull h : ModShips.HULLS) {
                if (h == null || !base.equals(h.art)) continue;
                Vector2[] pads = ModV38.pads(h, stage);
                float size = h.size;
                int count;
                if (pads != null) count = pads.length;
                else {
                    if (h.spec == null || h.spec.canonPos == null) return null;
                    pads = h.spec.canonPos;
                    count = Math.min(h.spec.canonCount, pads.length);
                    size = h.spec.drawableSize;
                }
                if (size <= 0 || count <= 0) return null;
                float[] uv = new float[count * 2];
                for (int k = 0; k < count; k++) {
                    if (pads[k] == null) return null;
                    uv[2 * k] = 0.5f + pads[k].x / size;
                    uv[2 * k + 1] = 0.5f + pads[k].y / size;
                }
                return uv;
            }
        } catch (Throwable t) {
            // no hull table yet: no parts
        }
        return null;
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

    /** Swivel / spin angle (degrees) for a SPIN part: mode 0 slow turn, 1 slow sweep (towers), 2 accumulated (speed). */
    static float spinAngle(int mode, long t, int k, float acc) {
        if (mode == 1) return SWIVEL_DEG * (float) Math.sin(t / 3000.0d + k * 1.9d);
        if (mode == 2) return acc % 360;
        return (t % 30000L) * (360f / 30000f) * (k % 2 == 0 ? 1 : -1);   // one turn per 30 s, the pair counter-rotates
    }

    /** Spin rate (degrees per second) of speed-driven rings for a speed share 0..1. */
    static float ringRate(float share) {
        share = share < 0 ? 0 : share > 1 ? 1 : share;
        return RING_IDLE + RING_FULL * share;
    }

    /** Dilate pulse 0..1 at age ms after a shot. */
    static float pulse(long age) {
        return age < 0 || age >= DILATE_MS ? 0 : 1 - age / (float) DILATE_MS;
    }

    // ------------------------------------------------------------------ state and events
    static final class S {
        long firedAt = -99999, launchAt = -99999, shieldUpAt = -99999, last;
        float spin = Float.NaN, turn, top, ema, shield = -1, ang, sway;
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
            String[] pl = PLATE_ART.get(art);
            if (pl != null) {   // copies must match the armour look drawn over the hull
                float af = ModIronclad.armourFrac(e);
                Texture ph = af < 0 ? null : ModArt.ready(af > 0.5f ? pl[0] : pl[1]);
                if (ph != null && ph.name > 0) h = ph;
            }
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
            if (ModFactionFx.pulling(e, t)) on |= T_HARVEST;
            s.ang = (s.ang + dt / 1000f * ringRate(s.top > 1 ? spd / s.top : 0)) % 360f;
            s.sway = (s.sway + dt / (boost ? 380f : 600f)) % (float) (2 * Math.PI * 100);   // phase, quicker while boosting
            int n = p.length / ROW;
            if (s.open == null || s.open.length != n) s.open = new float[n];
            ModFx.cosmetic = true;
            tx = h; bx = x; by = y; bw = w; bsp = sp;
            float[] gc = glowOf(art);
            int rec = 0, cut = 0;
            boolean pol = art.startsWith(ModPoliceData.PREFIX);   // cutouts are cut from the base colours
            for (int i = 0; i < n; i++) {
                int o = i * ROW, type = (int) p[o], trig = (int) p[o + 1];
                float u = p[o + 2], v = p[o + 3], hw = p[o + 4], hh = p[o + 5], pu = p[o + 6], pv = p[o + 7];
                boolean act = type == SWAY ? (on & T_BOOST) != 0 : (trig & on) != 0;
                s.open[i] = step(s.open[i], dt, act);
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
                        boolean idle = (trig & T_IDLE) != 0;
                        float kk = idle ? 0.5f + 0.5f * (float) Math.sin(t / 900.0d + i * 1.1d) : pulse(t - s.firedAt);
                        if (kk <= 0.01f) break;
                        float sc = 1 + (idle ? BREATHE : DILATE_K) * kk;
                        copy(u, v, hw, hh, u, v, 0, 0, 0, sc, 1);
                        at(u, v);
                        float r = hw * w * 2.4f * sc;
                        ModFx.spr("fx_glow", tv.x, tv.y, r, r, 0, gc[0], gc[1], gc[2], (idle ? 0.3f : 0.7f) * kk, true);
                        break;
                    }
                    case SWAY: {   // idle sway about the root, wider and quicker while boosting
                        double f = s.sway + i * 1.7d;
                        float a = (SWAY_DEG + SWAY_BOOST_DEG * k) * (float) Math.sin(f) * -side;
                        copy(u, v, hw, hh, pu, pv, a, 0, 0, 1, 1);
                        break;
                    }
                    case SPIN: {
                        int ck = cut++;
                        String[] cn = pol ? null : CUT.get(art);
                        Texture ct = cn == null || ck >= cn.length ? null : ModArt.ready(cn[ck]);
                        if (ct == null || ct.name <= 0) break;
                        int mode = (int) pu;
                        float a = spinAngle(mode, t, ck, s.ang);
                        float sx = mode == 0 ? 1 - TILT * (0.5f + 0.5f * (float) Math.sin(t / 2500.0d + ck)) : 1;   // slight tilt
                        at(u, v);
                        ModFx.sprTex(ct, tv.x, tv.y, 2 * hw * w * sx, 2 * hh * w, sp + a, 1, 1, 1, 1, false, 0, 0, 1, 1);
                        break;
                    }
                    case SLIDE: {   // slides toward (pu, pv)
                        if (k <= 0.01f) break;
                        copy(u, v, hw, hh, u, v, 0, (pu - u) * w * k, (pv - v) * w * k, 1, 1);
                        break;
                    }
                    case STATIC:   // hull piece redrawn over a spinning part (the spar of a solar disc)
                        copy(u, v, hw, hh, u, v, 0, 0, 0, 1, 1);
                        break;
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
