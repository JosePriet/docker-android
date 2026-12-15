package fr.testudo.spacecorsair.mod;

/** FX item 4 JVM checks (moving parts, owner picks 2026-12-15): part table, recoil, open/shut, gimbal. Ends with VPARTS VALUES-OK. */
public class VParts {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VParts " : "FAIL VParts ") + n); }

    public static void main(String[] a) {
        String[] hulls = {"monolith", "tempest", "imperator", "wraith", "bastille", "secret_reaver", "leviathan", "moth",
            "cap_spartan", "spartan_capital_1", "spartan_capital_1_stage2", "crimson_throne", "crimson_throne_stage1",
            "crimson_throne_stage4", "crimson_throne_stage5", "cap_reaver", "secret_ironclad", "cap_ironclad", "cap_kretari",
            "kretari_battleship_1", "cap_varn", "cap_helion", "cap_warden", "helion_titan_1", "warden_titan_1"};
        boolean all = true, inside = true, rows = true;
        for (String h : hulls) {
            float[] p = ModParts.parts(h);
            if (p == null) { all = false; continue; }
            if (p.length % ModParts.ROW != 0) rows = false;
            for (int o = 0; o + ModParts.ROW <= p.length; o += ModParts.ROW) {
                int ty = (int) p[o];
                if (ty < ModParts.RECOIL || ty > ModParts.STATIC || (int) p[o + 1] == 0) rows = false;
                for (int k = 2; k < (ty == ModParts.SPIN ? 6 : 8); k++) if (p[o + k] < 0 || p[o + k] > 1) inside = false;   // SPIN: pu = mode
                if (p[o + 2] - p[o + 4] < 0 || p[o + 2] + p[o + 4] > 1 || p[o + 3] - p[o + 5] < 0 || p[o + 3] + p[o + 5] > 1) inside = false;
            }
        }
        is("all 23 reviewed hulls have parts", all);
        is("rows well formed", rows);
        is("part rectangles inside the canvas", inside);
        is("police copy shares the parts", ModParts.parts("pol_monolith") == ModParts.parts("monolith"));
        is("other refit stages have none", ModParts.parts("monolith_stage2") == null && ModParts.parts("crimson_throne_stage2") == null
            && ModParts.parts(null) == null);
        is("one cutout name per SPIN row", ModParts.CUT.get("cap_ironclad").length == 4 && ModParts.CUT.get("cap_helion").length == 2
            && ModParts.CUT.get("warden_titan_1").length == 2 && "cap_helion_part1".equals(ModParts.CUT.get("cap_helion")[1])
            && ModParts.CUT.get("monolith") == null);
        is("towers sweep within the limit", Math.abs(ModParts.spinAngle(1, 12345, 2, 0)) <= ModParts.SWIVEL_DEG);
        is("discs turn slowly (12 degrees/s) and counter-rotate", Math.abs(ModParts.spinAngle(0, 1000, 0, 0) - 12) < 1e-3f
            && Math.abs(ModParts.spinAngle(0, 1000, 1, 0) + 12) < 1e-3f);
        is("rings spin up with speed", ModParts.ringRate(1) > ModParts.ringRate(0.2f) && ModParts.ringRate(5) == ModParts.ringRate(1)
            && ModParts.ringRate(0) == ModParts.RING_IDLE);
        // no gameplay: moving parts never touch the hull's numbers (table holds only canvas geometry and triggers)
        is("recoil zero at rest", ModParts.recoil(-1) == 0 && ModParts.recoil(ModParts.RECOIL_MS) == 0);
        is("recoil peaks early then returns", ModParts.recoil(34) > 0.95f && ModParts.recoil(120) < ModParts.recoil(60));
        float o = 0;
        for (int i = 0; i < 12; i++) o = ModParts.step(o, 16, true);
        is("opens in about 0.2 s", o == 1);
        float c = ModParts.step(1, 16, false);
        is("shuts slower than it opens", 1 - c < ModParts.step(0, 16, true));
        is("long frame does not snap", ModParts.step(0, 5000, true) < 0.6f);
        is("gimbal capped", ModParts.gimbal(1000) == -ModParts.GIMBAL_MAX && ModParts.gimbal(-1000) == ModParts.GIMBAL_MAX);
        is("gimbal still when flying straight", ModParts.gimbal(0) == 0);
        is("wrap", Math.abs(ModParts.wrap(350) + 10) < 1e-4f && Math.abs(ModParts.wrap(-350) - 10) < 1e-4f);
        is("dilate pulse fades", ModParts.pulse(0) == 1 && ModParts.pulse(ModParts.DILATE_MS) == 0);
        System.out.println(bad == 0 ? "VPARTS VALUES-OK" : "VPARTS FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
