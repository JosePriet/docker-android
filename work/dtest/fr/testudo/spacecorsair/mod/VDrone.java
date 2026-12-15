package fr.testudo.spacecorsair.mod;

/**
 * v65 Spartan drone boats JVM checks (owner spec 2026-12-02, specs/spartan-drones.md): drone counts by stage, refit
 * scaling (+50% hull, -15% time at level 10), per-drone hull, Verdant blast and big-target cap, repair progress, the co-op
 * report check (declared hull, damage clamp, bad numbers). Ends with VDRONE VALUES-OK.
 */
public class VDrone {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VDrone " : "FAIL VDrone ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-3f * Math.max(1f, Math.abs(b)); }

    public static void main(String[] a) throws Exception {
        int M = ModDrones.MANTIS, V = ModDrones.VERDANT;
        is("mantis s1-s2 none", ModDrones.count(M, 1) == 0 && ModDrones.count(M, 2) == 0 && ModDrones.count(M, 0) == 0);
        is("mantis s3/s4 one pair, s5 two pairs", ModDrones.count(M, 3) == 2 && ModDrones.count(M, 4) == 2 && ModDrones.count(M, 5) == 4);
        is("verdant s0 none, s1-s3 one wing, s4-s5 two", ModDrones.count(V, 0) == 0 && ModDrones.count(V, 1) == 1 && ModDrones.count(V, 3) == 1
            && ModDrones.count(V, 4) == 2 && ModDrones.count(V, 5) == 2);
        is("other hulls none", ModDrones.count(ModDrones.NONE, 5) == 0 && ModDrones.kindOf("bastion") == ModDrones.NONE);
        is("kinds", ModDrones.kindOf("mantis") == M && ModDrones.kindOf("verdant") == V);
        is("feather shares 40/55/45", near(ModDrones.M_SHARE_S3, 0.40f) && near(ModDrones.M_SHARE_S4, 0.55f) && near(ModDrones.M_SHARE_S5, 0.45f));
        is("refit 0 no bonus", near(ModDrones.hullMul(0, 0.5f), 1f) && near(ModDrones.timeMul(0, 0.15f), 1f));
        is("refit 10: +50% hull, -15% time", near(ModDrones.hullMul(10, 0.5f), 1.5f) && near(ModDrones.timeMul(10, 0.15f), 0.85f));
        is("refit 4 even steps", near(ModDrones.hullMul(4, 0.5f), 1.2f) && near(ModDrones.timeMul(4, 0.15f), 0.94f));
        is("refit clamps above 10", near(ModDrones.hullMul(14, 0.5f), 1.5f));
        is("feather hull 9% each", near(ModDrones.droneHull(M, 10000, 0, 0.09f, 0.15f, 0.5f), 900));
        is("wing hull 15% each", near(ModDrones.droneHull(V, 10000, 0, 0.09f, 0.15f, 0.5f), 1500));
        is("feather hull at refit 10", near(ModDrones.droneHull(M, 10000, 10, 0.09f, 0.15f, 0.5f), 1350));
        is("repair 6 s at refit 10 = 5.1 s", Math.round(6000 * ModDrones.timeMul(10, 0.15f)) == 5100);
        is("regrow 11 s / 7 s at refit 10", Math.round(11000 * ModDrones.timeMul(10, 0.15f)) == 9350 && Math.round(7000 * ModDrones.timeMul(10, 0.15f)) == 5950);
        is("blast = 4 s of dps x stage", near(ModDrones.blast(1000, 4, 0.40f), 1600) && near(ModDrones.blast(1000, 4, 1f), 4000));
        is("stage scale 40..100", near(ModDrones.V_STAGE[0], 0.4f) && near(ModDrones.V_STAGE[2], 0.7f) && near(ModDrones.V_STAGE[4], 1f));
        is("big target 1.5% cap", near(ModDrones.blastOn(4000, true, 100000, 0.015f), 1500) && near(ModDrones.blastOn(1000, true, 100000, 0.015f), 1000));
        is("small target uncapped", near(ModDrones.blastOn(4000, false, 1000, 0.015f), 4000));
        is("progress", near(ModDrones.progress(6000, 6000), 0f) && near(ModDrones.progress(3000, 6000), 0.5f) && near(ModDrones.progress(-5, 6000), 1f));
        is("parts", ModDrones.part(M, 5, 0).equals("mantis_stage5_wingL") && ModDrones.part(M, 5, 3).equals("mantis_stage5_d3")
            && ModDrones.part(V, 2, 0).equals("verdant_stage2_d0") && ModDrones.part(V, 5, 1).equals("verdant_stage5_wingR"));
        is("centres per slot", ModDrones.CENTRE[M][5].length == 4 && ModDrones.CENTRE[M][3].length == 2 && ModDrones.CENTRE[V][1].length == 1
            && ModDrones.CENTRE[V][4].length == 2 && ModDrones.CENTRE[V][5].length == 2);

        byte[] g = ModDrones.encodeInfo(M, 5, 10, 420, 900, 300, 20, 2, 9000, 0.5f, 0.9f, 1f, 0).toByteArray();
        float[] v = ModDrones.checkInfo(g, M, 5, 10, 1000, 10000);
        is("co-op report read", v != null && (int) v[0] == M && (int) v[1] == 5 && near(v[4], 900) && near(v[8], 9000) && (int) v[12] == 0);
        v = ModDrones.checkInfo(g, M, 5, 10, 500, 4000);
        is("co-op shot and dps clamped", v != null && near(v[4], 500) && near(v[8], 4000));
        is("co-op undeclared hull refused", ModDrones.checkInfo(g, V, 5, 10, 1000, 10000) == null);
        is("co-op other refit refused", ModDrones.checkInfo(g, M, 5, 9, 1000, 10000) == null);
        byte[] nan = ModDrones.encodeInfo(M, 5, 10, 420, Float.NaN, 300, 20, 2, 9000, 0.5f, 0.9f, 1f, 0).toByteArray();
        is("co-op NaN refused", ModDrones.checkInfo(nan, M, 5, 10, 1000, 10000) == null);
        byte[] none = ModDrones.encodeInfo(ModDrones.NONE, 0, 0, 420, 1, 300, 20, 2, 1, 1, 1, 1, -1).toByteArray();
        is("co-op no drone boat", ModDrones.checkInfo(none, -1, 0, 0, 0, 0) == null);
        byte[] fast = ModDrones.encodeInfo(M, 3, 5, 99999, 10, 1, 999, 99, 10, 5, -1, 1, 77).toByteArray();
        float[] f = ModDrones.checkInfo(fast, -1, 0, 0, 0, 0);
        is("co-op ranges clamped", f != null && near(f[3], 3000) && near(f[5], 60) && near(f[6], 100) && near(f[7], 10) && near(f[9], 1) && near(f[10], 0) && (int) f[12] == -1);
        System.out.println(bad == 0 ? "VDRONE VALUES-OK" : "VDRONE FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
