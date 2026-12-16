package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.engine.Vector2;

/**
 * v38 (owner 2026-11-03): Spartan refit stages in game.
 * Per-stage turret hardpoints and turret counts (owner-approved pads, 1024 px sprite coordinates):
 * - Mantis: new base pads for every stage. Verdant: s3 front pad higher, s4/s5 own pads. Leviathan: s3, s4, s5 own pads.
 * - Bastion: 1 turret to stage 3, 2 turrets from stage 4. Monolith: 2 side turrets to stage 3, the front turret from stage 4.
 * A stage change (refit, ship switch, load) re-runs applyGear so the turret count and positions follow the stage.
 */
public final class ModV38 {
    private ModV38() {}

    static final String[] ARTS = {"mantis", "verdant", "leviathan", "bastion", "monolith", "hornet", "dev_prototype"};
    /** [art][stage 0..5] = pads x,y in 1024 px; null = the ModHardpoints default of the hull. */
    static final int[][][] PADS = {
        // v44 (owner 2026-11-04 14:18): the last two forms each unlock a turret. 3-turret hulls: 2 side turrets to form III,
        // the front one from form IV. Leviathan: 4 to form III, 5 at form IV (rear centre pad), 6 at form V.
        {   // mantis (new base 2026-10-24, pads fixed across stages)
            {373, 546, 650, 546}, {373, 546, 650, 546}, {373, 546, 650, 546},
            {373, 546, 650, 546}, {511, 359, 373, 546, 650, 546}, {511, 359, 373, 546, 650, 546}},
        {   // verdant
            {318, 529, 704, 529}, {318, 529, 704, 529}, {318, 529, 704, 529},
            {318, 529, 704, 529}, {512, 305, 362, 496, 661, 496}, {512, 305, 362, 496, 661, 496}},
        {   // leviathan
            {405, 379, 617, 379, 404, 527, 618, 527}, {405, 379, 617, 379, 404, 527, 618, 527}, {405, 379, 617, 379, 404, 527, 618, 527},
            {409, 386, 613, 386, 396, 530, 626, 530},
            {401, 335, 620, 335, 402, 505, 621, 505, 402, 644},   // 5th on the rear-left ring; the right one opens at form V
            {375, 448, 647, 448, 375, 576, 647, 576, 375, 702, 647, 702}},
        {   // bastion: 1 turret to stage 3, 2 from stage 4
            null, {560, 263}, {560, 263}, {560, 263},
            {433, 422, 584, 423},
            {433, 422, 590, 422}},
        {   // monolith: side pads only to stage 3, front pad turret from stage 4
            {373, 574, 650, 574}, {373, 574, 650, 574}, {373, 574, 650, 574}, {373, 574, 650, 574},
            {512, 294, 324, 299, 700, 299}, {512, 294, 324, 299, 700, 299}},
        {   // hornet (v43a-16, owner 2026-11-15): base pads to form IV; form V = side pads + stern pad. The bow pad holds
            // the fixed passive Stinger (ModHornet), not an equipped turret.
            // v43a-16c (owner 11-15): base = form I (no stage1 art); II-IV from the owner-picked GPT images, pads measured
            null, null,
            {396, 528, 628, 528},
            {403, 507, 620, 507},
            {354, 554, 669, 554, 512, 772},   // form IV: side + stern pads; the bow socket stays closed until form V
            {361, 487, 666, 489, 513, 728}},
        {   // dev_prototype (v91, owner 2026-12-16): X-0 forms; I = ModHardpoints default (6), no stage 1 art. Pads measured on
            // Astra's 1024 stage art (nose up, skull at the stern): II 6, III 6, IV 7 (the right rear wing pad stays plated), V 8.
            null, null,
            {390, 466, 632, 466, 253, 515, 770, 515, 162, 551, 861, 551},
            {383, 455, 639, 455, 244, 503, 778, 502, 158, 539, 865, 539},
            {381, 455, 642, 455, 242, 504, 780, 504, 156, 541, 866, 541, 242, 569},
            {362, 394, 660, 393, 227, 438, 796, 438, 138, 485, 885, 485, 229, 507, 794, 507}},
    };

    private static int artIndex(String art) {
        for (int i = 0; i < ARTS.length; i++) if (ARTS[i].equals(art)) return i;
        return -1;
    }

    /** World turret positions of a hull at a refit stage, or null to keep the hull's default. */
    static Vector2[] pads(ModShips.Hull h, int stage) {
        int a = h == null ? -1 : artIndex(h.art);
        if (a < 0) return null;
        int[] p = PADS[a][Math.max(0, Math.min(5, stage))];
        if (p == null) return null;
        Vector2[] v = new Vector2[p.length / 2];
        for (int i = 0; i < v.length; i++) {
            v[i] = new Vector2(((p[2 * i] + 0.5f) / 1024f - 0.5f) * h.size, ((p[2 * i + 1] + 0.5f) / 1024f - 0.5f) * h.size);
        }
        return v;
    }

    /** v44: turrets of a hull at each form 0..5 (null when the hull keeps one count). */
    public static int[] turretPlan(ModShips.Hull h) {
        int a = h == null ? -1 : artIndex(h.art);
        if (a < 0) return null;
        int[] n = new int[6];
        int def = h.spec == null ? 0 : (DEFAULTS.containsKey(h.spec) ? DEFAULTS.get(h.spec).length : h.spec.canonCount);
        for (int s = 0; s <= 5; s++) n[s] = PADS[a][s] == null ? def : PADS[a][s].length / 2;
        return n;
    }

    /** v44: "4 (5 at form IV, 6 at form V)" for the ship texts; the plain count for hulls without form turrets. */
    public static String turretText(ModShips.Hull h, int fallback) {
        int[] n = turretPlan(h);
        if (n == null) return String.valueOf(fallback);
        StringBuilder b = new StringBuilder().append(n[0]);
        String sep = " (";
        String[] rn = {"", "I", "II", "III", "IV", "V"};
        for (int s = 1; s <= 5; s++) {
            if (n[s] == n[s - 1]) continue;
            b.append(sep).append(n[s]).append(' ').append(ModLang.tr("at form")).append(' ').append(rn[s]);
            sep = ", ";
        }
        if (!" (".equals(sep)) b.append(')');
        return b.toString();
    }

    private static final java.util.HashMap<PlayerShipSpec, Vector2[]> DEFAULTS = new java.util.HashMap<PlayerShipSpec, Vector2[]>();

    /** Puts the turrets of stage s on the hull's spec. Returns true when the count or a position changed. */
    static boolean setStage(ModShips.Hull h, int s) {
        return setStage(h, s, false);
    }

    /** v43a-17: the Monolith's front pad alone while it mounts the Phoenix Lance (owner 2026-11-15: one turret). */
    static final int[] LANCE_PAD = {512, 294};

    static boolean setStage(ModShips.Hull h, int s, boolean lance) {
        PlayerShipSpec spec = h == null ? null : h.spec;
        if (spec == null || artIndex(h.art) < 0 || spec.canonPos == null) return false;
        if (!DEFAULTS.containsKey(spec)) {
            Vector2[] d = new Vector2[Math.min(spec.canonCount, spec.canonPos.length)];
            for (int i = 0; i < d.length; i++) d[i] = new Vector2(spec.canonPos[i].x, spec.canonPos[i].y);
            DEFAULTS.put(spec, d);
        }
        Vector2[] want = pads(h, s);
        if (lance && "monolith".equals(h.art)) {
            want = new Vector2[]{new Vector2(((LANCE_PAD[0] + 0.5f) / 1024f - 0.5f) * h.size, ((LANCE_PAD[1] + 0.5f) / 1024f - 0.5f) * h.size)};
        }
        if (want == null) want = DEFAULTS.get(spec);
        boolean same = spec.canonCount == want.length && spec.canonPos.length >= want.length;
        for (int i = 0; same && i < want.length; i++) {
            same = Math.abs(spec.canonPos[i].x - want[i].x) < 0.05f && Math.abs(spec.canonPos[i].y - want[i].y) < 0.05f;
        }
        if (same) return false;
        Vector2[] np = new Vector2[want.length];
        for (int i = 0; i < want.length; i++) np[i] = new Vector2(want[i].x, want[i].y);
        spec.canonPos = np;
        spec.canonCount = np.length;
        spec.laserCount = np.length;
        return true;
    }

    /** Init (after ModHardpoints): stock stage-0 turrets on the shop specs (Monolith shows 2 turrets). */
    static void initSpecs(ModShips.Hull[] hulls) {
        for (ModShips.Hull h : hulls) {
            try {
                if (h != null) setStage(h, 0);
            } catch (Throwable t) {
                // keep the stock spec
            }
        }
    }

    private static boolean inSync;

    /**
     * Hook (Mod.applyShipBonuses, first): when the flown hull's refit stage needs other turrets, set them on the spec and
     * re-run applyGear (which builds the turrets from the spec). Returns true when it did; the caller then stops.
     */
    public static boolean syncTurrets(PlayerShip ps) {
        if (inSync || ps == null) return false;
        try {
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            if (h == null || artIndex(h.art) < 0) return false;
            fr.testudo.spacecorsair.business.loot.SpaceObjectType cur = ModV35.currentShip();
            if (ModShips.hull(cur) != h) return false;   // mid ship switch: the next applyGear syncs
            int s = ModV35.stage(ModV35.level(cur));
            boolean lance = s >= 5 && ModLance.isLance(ps.laserSpec);   // v43a-17: one front turret with the Phoenix Lance
            if (!setStage(h, s, lance)) return false;
            inSync = true;
            try {
                ps.applyGear();
            } finally {
                inSync = false;
            }
            ModDev.ev("v38", h.art + " stage " + s + " turrets " + ps.shipSpec.canonCount + (lance ? " (Phoenix Lance)" : ""));
            return true;
        } catch (Throwable t) {
            inSync = false;
            return false;
        }
    }
}
