package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.business.player.PlayerShip;

/**
 * v91 X-0 forms JVM checks (owner 2026-12-16): form to refit-level map, per-form stat profiles (Astra's table), turret pads
 * 6/6/6/7/8, the skull swivel step and turn math, spark rate (IV = half of V). Ends with VX0 VALUES-OK.
 */
public class VX0 {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VX0 " : "FAIL VX0 ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-3f; }

    public static void main(String[] a) throws Exception {
        java.lang.reflect.Field u = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        PlayerShip ps = (PlayerShip) ((sun.misc.Unsafe) u.get(null)).allocateInstance(PlayerShip.class);
        ps.life = 10;
        java.lang.reflect.Field state = ModTitan.class.getDeclaredField("state");
        state.setAccessible(true);
        int saved = state.getInt(null);
        boolean prologue = ModPrologue.active;
        try {
            ModPrologue.active = false;
            state.setInt(null, ModTitan.READY);
            is("in flight", !ps.isDocked && ModX0.switchBlock(ps) == null);
            state.setInt(null, ModTitan.CHARGE);
            is("charging blocks", ModX0.switchBlock(ps) != null);
            state.setInt(null, ModTitan.FIRE);
            is("firing blocks", ModX0.switchBlock(ps) != null);
            state.setInt(null, ModTitan.COOL);
            is("in flight during cooldown", ModX0.switchBlock(ps) == null);
            ModPrologue.active = true;
            is("prologue blocks", ModX0.switchBlock(ps) != null);
            ModPrologue.active = false;
            ps.isDocked = true;
            is("docked", ModX0.switchBlock(ps) == null);
        } finally {
            state.setInt(null, saved);
            ModPrologue.active = prologue;
        }
        ModShips.Hull dev = ModShips.HULLS[39];
        int[] counts = {0, 6, 6, 6, 7, 8};
        for (int f : new int[]{5, 2, 4, 3, 1}) {
            ModV38.setStage(dev, ModX0.stageOf(f));
            is("resync form " + f, dev.spec.canonCount == counts[f] && dev.spec.canonPos.length == counts[f]
                && dev.spec.laserCount == counts[f] && !ModV38.setStage(dev, ModX0.stageOf(f)));
        }
        // v50 (Astra v49 #7): every form's stage maps back to that form; stage 0 is Genesis
        for (int f = 1; f <= ModX0.FORMS; f++) is("stage of form " + f + " maps back", ModX0.formOfStage(ModX0.stageOf(f)) == f);
        is("stage 0 = Genesis", ModX0.formOfStage(0) == 1 && ModX0.label(1).startsWith("I "));
        // v50 (Astra v49 #4): a doomsday overkill credits only the hull left; other shots keep the stock credit
        java.lang.reflect.Field ds = ModTitan.class.getDeclaredField("doomShot");
        ds.setAccessible(true);
        Object savedShot = ds.get(null);
        try {
            fr.testudo.spacecorsair.business.projectiles.LaserBeam doom = (fr.testudo.spacecorsair.business.projectiles.LaserBeam)
                ((sun.misc.Unsafe) u.get(null)).allocateInstance(fr.testudo.spacecorsair.business.projectiles.LaserBeam.class);
            fr.testudo.spacecorsair.business.projectiles.LaserBeam other = (fr.testudo.spacecorsair.business.projectiles.LaserBeam)
                ((sun.misc.Unsafe) u.get(null)).allocateInstance(fr.testudo.spacecorsair.business.projectiles.LaserBeam.class);
            ds.set(null, doom);
            ps.life = 2500;
            is("doom overkill capped at hull", ModTitan.achDamage(ps, 5.0e7f, doom) == 2500);
            is("doom small hit unchanged", ModTitan.achDamage(ps, 400f, doom) == 400);
            is("other shot unchanged", ModTitan.achDamage(ps, 5.0e7f, other) == 50000000);
            ps.life = -3;
            is("dead target credits nothing", ModTitan.achDamage(ps, 1.0e5f, doom) == 0);
        } finally {
            ds.set(null, savedShot);
            ps.life = 10;
        }
        if (bad == 0) System.out.println("VX0 FLIGHT-OK");

        is("form I = refit 0, stage 0", ModX0.levelOf(1) == 0 && ModX0.stageOf(1) == 0);
        is("form II = stage 2", ModX0.stageOf(2) == 2);
        is("form III = stage 3", ModX0.stageOf(3) == 3);
        is("form IV = stage 4", ModX0.stageOf(4) == 4);
        is("form V = refit 10, stage 5", ModX0.levelOf(5) == 10 && ModX0.stageOf(5) == 5);
        is("bad form falls back to I", ModX0.clamp(0) == 1 && ModX0.clamp(6) == 1 && ModX0.clamp(-3) == 1);

        float[] p1 = ModX0.profile(1), p2 = ModX0.profile(2), p3 = ModX0.profile(3), p4 = ModX0.profile(4), p5 = ModX0.profile(5);
        boolean flat = true;
        for (float v : p1) flat &= v == 1.0f;
        is("form I keeps the base profile", flat);
        is("II thrust +12%, turning +15%", near(p2[ModV35.S_SPEED], 1.12f) && near(p2[ModV35.S_AGILITY], 1.15f));
        is("III shield x4.8 and regen x5 over the base x4", near(4 * p3[ModV35.S_SHCAP], 4.8f) && near(4 * p3[ModV35.S_SHREGEN], 5.0f));
        is("IV shield x4.4, turret damage x0.9", near(4 * p4[ModV35.S_SHCAP], 4.4f) && near(p4[ModV35.S_DMG], 0.9f));
        is("V turret damage x0.9, turning 88%", near(p5[ModV35.S_DMG], 0.9f) && near(p5[ModV35.S_AGILITY], 0.88f));

        int di = -1;
        for (int i = 0; i < ModV38.ARTS.length; i++) if ("dev_prototype".equals(ModV38.ARTS[i])) di = i;
        is("X-0 has form pads", di >= 0);
        int[][] pads = ModV38.PADS[di];
        is("I keeps the default 6 (no pads row)", pads[0] == null && pads[1] == null);
        is("II 6 turrets", pads[2].length == 12);
        is("III 6 turrets", pads[3].length == 12);
        is("IV 7 turrets", pads[4].length == 14);
        is("V 8 turrets", pads[5].length == 16);
        is("V DPS 120% of I (8 x 0.9 / 6)", near(8 * p5[ModV35.S_DMG] / 6f, 1.2f));
        boolean inside = true;
        for (int s = 2; s <= 5; s++) for (int v : pads[s]) inside &= v > 0 && v < 1024;
        is("pads on the canvas", inside);

        is("swivel: 180 degrees in about 0.3 s", near(ModX0.step(0, true, 0.1f), 60f) && ModX0.step(170, true, 0.1f) == 180f);
        is("swivel back to rest", ModX0.step(180, false, 0.1f) == 120f && ModX0.step(10, false, 0.1f) == 0f);
        is("swivel ignores a long frame gap", ModX0.step(0, true, 5f) == 60f);
        for (int f = 4; f <= 5; f++) {
            float[] pt = ModX0.PART[f];
            Vector2 piv = ModX0.turned(f, pt[0], pt[1], 137, new Vector2());
            Vector2 m0 = ModX0.turned(f, pt[2], pt[3], 0, new Vector2());
            Vector2 m180 = ModX0.turned(f, pt[2], pt[3], 180, new Vector2());
            is("form " + f + ": the pivot does not move", near(piv.x, (pt[0] + 0.5f) / 1024f - 0.5f) && near(piv.y, (pt[1] + 0.5f) / 1024f - 0.5f));
            is("form " + f + ": muzzle at rest points to the stern", m0.y > 0);
            is("form " + f + ": turned muzzle mirrors through the pivot", near(m180.x + m0.x, 2 * piv.x) && near(m180.y + m0.y, 2 * piv.y));
        }

        is("sparks: IV half of V", near(ModX0.sparkRate(0.5f, ModVfx.HIGH, 0), ModX0.sparkRate(1.0f, ModVfx.HIGH, 0) / 2));
        is("sparks: fewer on LOW", ModX0.sparkRate(1, ModVfx.LOW, 0) < ModX0.sparkRate(1, ModVfx.MEDIUM, 0)
            && ModX0.sparkRate(1, ModVfx.MEDIUM, 0) < ModX0.sparkRate(1, ModVfx.HIGH, 0));
        is("sparks: more while the doomsday is hot", ModX0.sparkRate(1, ModVfx.HIGH, 1) > ModX0.sparkRate(1, ModVfx.HIGH, 0));

        if (bad == 0) System.out.println("VX0 VALUES-OK");
        else { System.out.println("VX0 FAILED " + bad); System.exit(1); }
    }
}
