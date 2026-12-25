package fr.testudo.spacecorsair.mod;

/**
 * FX batch 1 JVM checks (owner picks 2026-12-14, FINAL-PLAN.md): shield break order and dent, once-per-sector speed ring,
 * seams from wreck pieces, heat-only burns, barrel heat only for continuous fire. Ends with VFX1 VALUES-OK.
 */
public class VFx1 {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VFx1 " : "FAIL VFx1 ") + n); }

    public static void main(String[] a) {
        // 1 shield: break starts at the impact point, ends at the opposite side, symmetric both ways
        is("break at impact point first", ModShipFx.breakAt(40, 40) == 0);
        is("opposite side last", Math.abs(ModShipFx.breakAt(220, 40) - ModShipFx.BREAK_MS) < 1);
        is("both sides together", Math.abs(ModShipFx.breakAt(100, 40) - ModShipFx.breakAt(-20, 40)) < 0.01f);
        is("break order grows with distance", ModShipFx.breakAt(70, 40) < ModShipFx.breakAt(130, 40));
        long now = 10000;
        float[] ang = {90, 0, 0, 0}, k = {1, 0, 0, 0};
        long[] at = {now - 50, -999999, -999999, -999999};
        float near = ModShield.dent(90, now, ang, at, k), far = ModShield.dent(270, now, ang, at, k), side = ModShield.dent(0, now, ang, at, k);
        is("dent at impact", near < 0.95f);
        is("bulge opposite", far > 1.0f && far < 1.03f);
        is("flat at 90 deg", Math.abs(side - 1) < 0.002f);
        at[0] = now - ModShield.HIT_MS;
        is("dent gone after the ripple", ModShield.dent(90, now, ang, at, k) == 1.0f);
        float[] ks = {0.25f, 0, 0, 0};
        at[0] = now - 50;
        is("light hit dents less", ModShield.dent(90, now, ang, at, ks) > near);

        fr.testudo.spacecorsair.business.ennemis.Albatros ship = new fr.testudo.spacecorsair.business.ennemis.Albatros();
        ModV34.bigShield.put(ship, new ModV34.Sh());
        ModShipFx.Shell shell = ModShipFx.shell(ship, true);
        shell.update(1, 10, 999900);
        shell.hitAt = 999950;
        shell.hitDeg = 45;
        shell.update(0, 10, 999980);
        is("live ripple and break cross old wrap", shell.ripple(1000050) && shell.breaking(1000050) && shell.breakDeg == 45);
        is("ripple expires on boundary", !shell.ripple(shell.hitAt + ModShipFx.RIPPLE_MS));
        is("break expires on boundary", !shell.breaking(shell.breakAt + ModShipFx.BREAK_MS + 200));
        is("old timestamps never replay after one full wrap", !shell.ripple(shell.hitAt + 1000100) && !shell.breaking(shell.breakAt + 1000100));
        is("long idle beyond int range", !shell.ripple(5001000050L) && !shell.breaking(5001000050L));
        ModV34.bigShield.remove(ship);
        is("no effects after despawn", ModShipFx.shell(ship, false) == null);
        ModV34.bigShield.put(ship, new ModV34.Sh());
        ModShipFx.Shell fresh = ModShipFx.shell(ship, true);
        fresh.update(0, 90, 1000050);
        is("pooled hull with new shield inherits neither cue", fresh != shell && !fresh.ripple(1000050) && !fresh.breaking(1000050));
        ModV34.bigShield.remove(ship);

        // 2 engine: learn the cap, pop once per sector, never on a plain boost below the cap
        ModShipFx.resetEngine();
        for (int i = 0; i < 30; i++) ModShipFx.speedStep(10, false, 100);
        is("no pop at cruise", !ModShipFx.speedStep(10.5f, true, 16));
        is("pop past the cap", ModShipFx.speedStep(11.5f, true, 16));
        is("steady effect while over", ModShipFx.overCap());
        is("only once", !ModShipFx.speedStep(12f, true, 16));
        ModShipFx.speedStep(9, true, 16);
        is("steady off below the cap", !ModShipFx.overCap());
        is("still once after dropping", !ModShipFx.speedStep(12f, true, 16));
        ModShipFx.onLevel();
        is("again next sector", ModShipFx.speedStep(12f, true, 16));
        ModShipFx.resetEngine();
        for (int i = 0; i < 30; i++) ModShipFx.speedStep(10, false, 100);
        ModShipFx.speedStep(14, true, 16);                       // pop
        for (int i = 0; i < 10; i++) ModShipFx.speedStep(13, false, 100);   // coasting down after the boost
        ModShipFx.onLevel();
        is("coasting does not raise the cap", ModShipFx.speedStep(11.5f, true, 16));
        ModShipFx.resetEngine();
        ModShipFx.speedStep(10, false, 100);
        is("no pop before the cap is learnt", !ModShipFx.speedStep(15, true, 16));

        // 3 seams from wreck pieces; heat-only burns; barrel heat
        ModWreckData.Piece p1 = new ModWreckData.Piece(new float[]{0.3f, 0.1f, 0.7f, 0.7f}, new float[4], new long[4]);
        ModWreckData.Piece p2 = new ModWreckData.Piece(new float[]{0.3f, 0.62f, 0.7f, 0.9f}, new float[4], new long[4]);
        ModWreckData.Piece p3 = new ModWreckData.Piece(new float[]{0.0f, 0.95f, 0.1f, 1.0f}, new float[4], new long[4]);
        float[] s = ModShipFx.seamsOf(new ModWreckData.Piece[][]{{p1, p2, p3}, {p1, p2}});
        is("one seam, deduped", s.length == 4);
        is("seam is horizontal across the overlap", s.length == 4 && Math.abs(s[1] - 0.66f) < 1e-4f && Math.abs(s[3] - 0.66f) < 1e-4f && s[0] == 0.3f && s[2] == 0.7f);
        is("single-piece wreck has none", ModShipFx.seamsOf(new ModWreckData.Piece[][]{{p1}}).length == 0);
        is("real hull data gives seams", ModShipFx.seams("albatros_stage3").length >= 4);
        is("no seams healthy", ModShipFx.seamK(0.8f, 0.5f, 0.5f, 0.5f, 0.5f) == 0);
        is("near hits brighter", ModShipFx.seamK(0.3f, 0.5f, 0.2f, 0.5f, 0.2f) > ModShipFx.seamK(0.3f, 0.5f, 0.9f, 0.5f, 0.2f));
        is("far side still faint", ModShipFx.seamK(0.3f, 0.5f, 0.9f, 0.5f, 0.0f) > 0);
        is("heat families", ModShipFx.heat(ModScars.LASER) && ModShipFx.heat(ModScars.MISSILE) && ModShipFx.heat(ModScars.BLAST));
        is("cold families", !ModShipFx.heat(ModScars.AUTO) && !ModShipFx.heat(ModScars.FLAK) && !ModShipFx.heat(ModScars.ARC) && !ModShipFx.heat(ModScars.SPINES));
        float h = 0;
        for (int i = 0; i < 10; i++) h = ModShipFx.heatAfter(h, 1200);   // 1-2 s guns
        is("slow guns never heat", h < ModShipFx.HEAT_SHOW);
        h = 0;
        for (int i = 0; i < 10; i++) h = ModShipFx.heatAfter(h, 200);    // continuous fire
        is("continuous fire heats", h > ModShipFx.HEAT_SHOW);
        is("heat capped", ModShipFx.heatAfter(1, 10) <= 1);
        ModShipFx.Heat barrel = new ModShipFx.Heat();
        long edge = 9000000000000L;
        for (int i = 0; i < 10; i++) barrel.record(10, 20, edge - 1900 + i * 200);
        is("barrel visible across former wrap", barrel.visible(0, edge + 50) > ModShipFx.HEAT_SHOW);
        barrel.record(10, 20, edge + 100);
        is("continuous across boundary", barrel.value[0] > ModShipFx.HEAT_SHOW);
        is("idle one full cycle", barrel.visible(0, edge + 1000100) == 0);
        barrel.record(10, 20, edge + 5000100);
        is("idle burst starts cold", barrel.value[0] == 0);
        for (int i = 1; i <= ModShipFx.MOUNTS; i++) barrel.record(10 + 60 * i, 20, edge + 5000100 + i);
        is("oldest mount recycled", barrel.used == ModShipFx.MOUNTS && barrel.x[0] == 250 && barrel.value[0] == 0);
        ModShipFx.Heat prior = new ModShipFx.Heat();
        prior.record(1, 2, -500);
        prior.record(1, 2, -300);
        is("negative monotonic origin", prior.value[0] == ModShipFx.HEAT_STEP);
        is("emergency light only under 25%", ModShipFx.emergency(0.3f, 0, 0) == null && ModShipFx.emergency(0.2f, 0, 0) != null);
        // v50 boost tint: eases in over 300 ms, out the same, a long frame never snaps it
        float bk = 0;
        for (int i = 0; i < 3; i++) bk = ModShipFx.boostStep(bk, true, 50);
        is("boost tint half way at 150 ms", Math.abs(bk - 0.5f) < 1e-4f);
        is("boost tint full and capped", ModShipFx.boostStep(ModShipFx.boostStep(bk, true, 100), true, 100) == 1f);
        is("long frame clamped", Math.abs(ModShipFx.boostStep(0, true, 5000) - 100f / 300f) < 1e-4f);
        is("boost tint fades out", ModShipFx.boostStep(ModShipFx.boostStep(0.2f, false, 100), false, 100) == 0f);

        System.out.println(bad == 0 ? "VFX1 VALUES-OK" : "VFX1 FAILED " + bad);
        if (bad != 0) throw new AssertionError(bad);
        if (bad != 0) System.exit(1);
    }
}
