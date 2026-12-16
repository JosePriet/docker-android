package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;

import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v69 (owner 2026-12-08, Hull Redo Review note "spartan-monolith"): the Monolith stage 5 burn aura. Hostile ships close to
 * the player's Monolith s5 burn:
 * - Damage per second = the equipped turret DPS x PCT_FAR (140%) at the edge of the aura, rising linearly to PCT_NEAR
 *   (255%) up close (owner: "base dmg is 140% of your dps at max range", "amplified up to that amount the closer a ship is").
 * - DoT that stacks: every STACK_MS (5 s) a target stays in the aura adds a stack (+STACK_ADD each, at most STACK_MAX);
 *   a target that leaves keeps burning for LINGER_MS at its last rate, then its stacks are gone.
 * - Titan-class targets (titans, faction flagships, mission bosses, police titans) take TITAN_MULT (15%). No doomsday-style
 *   % hull cap applies: the burn goes through the normal skill-hit path (ModV34.skillHit: pilot formula, no dodge).
 * Ranges (aura reach from the hull edge, Claude's pick; owner asked for short/medium range): full rate within NEAR_K x the
 * ship size of its centre, 140% at FAR_K x the ship size, nothing beyond.
 * Player only; the police Monolith keeps its plain aura (not part of the owner's note).
 */
public final class ModMonoBurn {
    private ModMonoBurn() {}

    static final float PCT_FAR = 1.40f, PCT_NEAR = 2.55f;
    static final float NEAR_K = 0.65f, FAR_K = 1.5f;
    static final long STACK_MS = 5000, LINGER_MS = 2000;
    static final float STACK_ADD = 0.25f;
    static final int STACK_MAX = 3;
    static final float TITAN_MULT = 0.15f;

    /** Per target: [0] ms in the aura (continuous), [1] ms since it left, [2] last rate (damage per second). */
    private static final Map<Element, float[]> burn = new WeakHashMap<Element, float[]>();
    private static float dpsCache;
    private static long dpsAt, fxAt;
    private static final Vector2 v = new Vector2();

    /** Rate at distance d (centre to centre minus the target's radius) for a ship of size sz: 0 outside the aura. */
    static float pct(float d, float sz) {
        float near = NEAR_K * sz, far = FAR_K * sz;
        if (d > far) return 0;
        if (d <= near) return PCT_NEAR;
        return PCT_FAR + (PCT_NEAR - PCT_FAR) * (far - d) / (far - near);
    }

    /** Stack multiplier after ms continuous milliseconds in the aura. */
    static float stackMult(float ms) {
        int s = Math.min(STACK_MAX, (int) (ms / STACK_MS));
        return 1 + STACK_ADD * s;
    }

    static boolean titanClass(Element e) {
        try {
            return ModTitan.isTitanClass(e) || ModPoliceTitan.isPoliceTitan(e);
        } catch (Throwable t) {
            return false;
        }
    }

    private static float turretDps(PlayerShip ps, long clock) {
        if (clock - dpsAt > 1000 || clock < dpsAt) {
            dpsAt = clock;
            float d = 0;
            try { d = ModFitting.fittedDps(ps); } catch (Throwable t) { d = 0; }
            if (!(d > 0)) d = ModSkill.laserDps(ps);
            dpsCache = Math.max(0, d);
        }
        return dpsCache;
    }

    private static float radiusOf(Element e) {
        try {
            Vector2 d = e.getPhysicDimension();
            return d == null ? 40 : Math.max(d.x, d.y) / 2;
        } catch (Throwable x) {
            return 40;
        }
    }

    /** Mod.tick: burn the hostiles around the player's Monolith s5. */
    static void tick(PlayerShip ps, long j) {
        try {
            if (ps == null || ps.removed || ps.life <= 0 || ps.isDocked || ModMonolith.earnedStage(ps) != 5) {
                burn.clear();
                return;
            }
            if (j <= 0) return;
            long clock = System.currentTimeMillis();
            float sz = ModSkill.size(ps), dps = turretDps(ps, clock);
            boolean fx = clock - fxAt > 140 || clock < fxAt;
            if (fx) fxAt = clock;
            // mark everyone as out of the aura this tick, then refresh the ones inside
            for (float[] s : burn.values()) s[1] += j;
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (e == null || e == ps || e.removed || e.life <= 0 || e.isPlayer || e instanceof Projectile) continue;
                if (ModV35.standing(e) != -1) continue;   // hostiles only
                float d = e.position.distance(ps.position) - radiusOf(e);
                float p = pct(d, sz);
                if (p <= 0) continue;
                float[] s = burn.get(e);
                if (s == null) burn.put(e, s = new float[3]);
                s[0] = s[1] > LINGER_MS ? 0 : s[0] + j;   // a target back after its burn ran out starts fresh
                s[1] = 0;
                s[2] = dps * p * stackMult(s[0]) * (titanClass(e) ? TITAN_MULT : 1);
            }
            for (Iterator<Map.Entry<Element, float[]>> it = burn.entrySet().iterator(); it.hasNext(); ) {
                Map.Entry<Element, float[]> en = it.next();
                Element e = en.getKey();
                float[] s = en.getValue();
                if (e == null || e.removed || e.life <= 0 || s[1] > LINGER_MS) { it.remove(); continue; }
                float dmg = s[2] * j / 1000f;
                if (dmg > 0) ModV34.skillHit(e, ps, dmg, true);
                if (fx) embers(e, s);
            }
        } catch (Throwable t) {
            // effects never break combat
        }
    }

    /** Flames licking the burning target: more and hotter with stacks, fainter once it has left the aura. */
    private static void embers(Element e, float[] s) {
        float r = radiusOf(e);
        int stacks = Math.min(STACK_MAX, (int) (s[0] / STACK_MS));
        float al = s[1] > 0 ? 0.45f : 0.85f;
        for (int k = 0; k <= stacks; k++) {
            double an = Math.random() * Math.PI * 2;
            float rr = r * (0.3f + 0.6f * (float) Math.random());
            float x = e.position.x + (float) Math.cos(an) * rr, y = e.position.y + (float) Math.sin(an) * rr;
            ModFx.part("fx_glow", x, y, 0, 0, 420, r * 0.35f, r * 0.9f, 1.0f, 0.45f + 0.1f * stacks, 0.12f, al, true, true);
            ModFx.part("fx_core", x, y, (float) Math.cos(an) * 60, (float) Math.sin(an) * 60, 300, r * 0.15f, r * 0.4f, 1.0f, 0.85f, 0.4f, al, true, true);
        }
    }
}
