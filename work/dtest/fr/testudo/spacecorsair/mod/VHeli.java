package fr.testudo.spacecorsair.mod;

/**
 * v66 Helion cloak JVM checks (owner picks 2026-12-02): veil arming after 1.5 s, the big 8 s / 6 s cycle, the flight
 * shield, the 500-unit spotting rule, stage numbers, and what the other player sees (co-op 50%, PvP hidden / spotted).
 * Ends with VHELI VALUES-OK.
 */
public class VHeli {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VHeli " : "FAIL VHeli ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-4f; }

    public static void main(String[] a) {
        is("not armed at 1.4 s", !ModHelion.armed(1400, 0, 1500));
        is("armed at 1.5 s", ModHelion.armed(1500, 0, 1500));
        is("a new shot resets", !ModHelion.armed(3000, 2000, 1500));

        int[] ph = new int[1];
        long[] left = new long[1];
        is("out of combat visible", ModHelion.cycle(ph, left, false, 16, 8000, 6000) == 0);
        is("combat starts cloaked", ModHelion.cycle(ph, left, true, 16, 8000, 6000) == 1 && left[0] == 8000);
        is("cloaked at 7.9 s", ModHelion.cycle(ph, left, true, 7900, 8000, 6000) == 1);
        is("visible at 8 s", ModHelion.cycle(ph, left, true, 100, 8000, 6000) == 2 && left[0] == 6000);
        is("visible at 13.9 s", ModHelion.cycle(ph, left, true, 5900, 8000, 6000) == 2);
        is("cloaked again at 14 s", ModHelion.cycle(ph, left, true, 100, 8000, 6000) == 1 && left[0] == 8000);
        is("a long frame keeps the rhythm", ModHelion.cycle(ph, left, true, 8000 + 6000 + 1000, 8000, 6000) == 1 && left[0] == 7000);
        is("leaving combat resets", ModHelion.cycle(ph, left, false, 16, 8000, 6000) == 0 && ModHelion.cycle(ph, left, true, 16, 8000, 6000) == 1 && left[0] == 8000);

        float[] o = new float[1];
        is("flight shield takes all", near(ModHelion.absorb(30, 100, o), 0) && near(o[0], 70));
        is("flight shield breaks", near(ModHelion.absorb(130, 100, o), 30) && near(o[0], 0));
        is("empty flight shield", near(ModHelion.absorb(50, 0, o), 50) && near(o[0], 0));

        is("spotted at 500", ModHelion.spotted(500, 500));
        is("not spotted at 501", !ModHelion.spotted(501, 500));

        is("speed s1..s5", near(ModHelion.speedBonus(1), 0.05f) && near(ModHelion.speedBonus(3), 0.15f) && near(ModHelion.speedBonus(5), 0.25f));
        is("flight s1..s5", near(ModHelion.flightPct(1), 0.10f) && near(ModHelion.flightPct(5), 0.30f));
        is("damage s1..s5", near(ModHelion.dmgBonus(1), 0.20f) && near(ModHelion.dmgBonus(2), 0.24f) && near(ModHelion.dmgBonus(4), 0.32f) && near(ModHelion.dmgBonus(5), 0.35f));
        is("stage 0 counts as s1", near(ModHelion.speedBonus(0), 0.05f) && near(ModHelion.dmgBonus(9), 0.35f));
        is("defaults", ModHelion.armMs() == 1500 && ModHelion.searchMs() == 4000 && ModHelion.refillMs() == 3000
            && ModHelion.cloakMs() == 8000 && ModHelion.shownMs() == 6000 && near(ModHelion.spot(), 500) && near(ModHelion.bigDr(), 0.10f));

        is("visible: partner sees it all", near(ModHelion.partnerFactor(ModHelion.SMALL, false, false, 0, 0.35f, 0.5f, 500), 1f));
        is("co-op partner at 50%", near(0.35f * ModHelion.partnerFactor(ModHelion.SMALL, true, false, 9999, 0.35f, 0.5f, 500), 0.5f));
        is("co-op big at 50%", near(0.35f * ModHelion.partnerFactor(ModHelion.BIG, true, false, 9999, 0.35f, 0.5f, 500), 0.5f));
        is("PvP small hidden", near(ModHelion.partnerFactor(ModHelion.SMALL, true, true, 10, 0.35f, 0.5f, 500), 0f));
        is("PvP big hidden far", near(ModHelion.partnerFactor(ModHelion.BIG, true, true, 800, 0.35f, 0.5f, 500), 0f));
        is("PvP big spotted close", near(0.35f * ModHelion.partnerFactor(ModHelion.BIG, true, true, 400, 0.35f, 0.5f, 500), 1f));
        is("not Helion", near(ModHelion.partnerFactor(ModHelion.NONE, true, true, 0, 0.35f, 0.5f, 500), 1f));
        System.out.println(bad == 0 ? "VHELI VALUES-OK" : "VHELI FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
