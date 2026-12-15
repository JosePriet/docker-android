package fr.testudo.spacecorsair.mod;

/**
 * v67 Kre'tari dimension shift JVM checks (owner picks 2026-12-02, r2dimension q2 A, q4 A + 15 s note, q5 B; Brood-Mother
 * 22:42): energy fill 40 s + 1% per hit, 5% hull lost = 1 s off, start rule, Brood-Mother at 50%. Ends with VDIM VALUES-OK.
 */
public class VDim {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VDim " : "FAIL VDim ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-4f; }
    static float acc(long[] r) { return Float.intBitsToFloat((int) r[1]); }

    public static void main(String[] a) {
        is("defaults", near(ModDimension.FILL_S, 40f) && near(ModDimension.HIT_ADD, 0.01f) && near(ModDimension.DUR_S, 15f)
            && near(ModDimension.CUT_PCT, 0.05f) && near(ModDimension.CUT_S, 1f));
        is("bonuses B", near(ModDimension.SPEED, 0.35f) && near(ModDimension.SHIELD, 0.75f) && near(ModDimension.DMG, 0.30f) && near(ModDimension.TAKEN, 0.35f));
        is("brood 50% half regen", near(ModDimension.BROOD_AT, 0.5f) && near(ModDimension.BROOD_REGEN, 0.5f));

        is("half after 20 s", near(ModDimension.fill(0f, 20000, 40f, 0, 0.01f), 0.5f));
        is("full after 40 s", near(ModDimension.fill(0f, 40000, 40f, 0, 0.01f), 1f));
        is("caps at 1", near(ModDimension.fill(0.9f, 40000, 40f, 30, 0.01f), 1f));
        is("hit adds 1%", near(ModDimension.fill(0.2f, 0, 40f, 1, 0.01f), 0.21f));
        is("25 hits + 30 s = full", near(ModDimension.fill(0f, 30000, 40f, 25, 0.01f), 1f));

        is("ready when full in combat", ModDimension.ready(1f, true, false));
        is("not out of combat", !ModDimension.ready(1f, false, false));
        is("not below full", !ModDimension.ready(0.99f, true, false));
        is("not while shifted", !ModDimension.ready(1f, true, true));

        long[] r = ModDimension.cut(15000, 0f, 40f, 1000f, 0.05f, 1000);
        is("4% lost: no cut yet", r[0] == 15000 && near(acc(r), 40f));
        r = ModDimension.cut(r[0], acc(r), 10f, 1000f, 0.05f, 1000);
        is("5% lost: 1 s off", r[0] == 14000 && near(acc(r), 0f));
        r = ModDimension.cut(15000, 0f, 230f, 1000f, 0.05f, 1000);
        is("23% lost in one hit: 4 s off", r[0] == 11000 && near(acc(r), 30f));
        r = ModDimension.cut(2000, 0f, 800f, 1000f, 0.05f, 1000);
        is("never below 0 s", r[0] == 0);
        r = ModDimension.cut(15000, 0f, -50f, 1000f, 0.05f, 1000);
        is("a heal is not a loss", r[0] == 15000 && near(acc(r), 0f));

        is("brood enrage at 50%", ModDimension.broodEnrage(500f, 1000f, 0.5f) && ModDimension.broodEnrage(10f, 1000f, 0.5f));
        is("brood not above 50%", !ModDimension.broodEnrage(501f, 1000f, 0.5f));
        is("brood dead does not shift", !ModDimension.broodEnrage(0f, 1000f, 0.5f));
        System.out.println(bad == 0 ? "VDIM VALUES-OK" : "VDIM FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
