package fr.testudo.spacecorsair.mod;

/**
 * Loot pity meters (owner 2026-12-30, pick A) JVM checks on ModLoot.meterStep: 2 million kills at the level 15 kill mix,
 * the average and longest waits with and without the normal lucky rolls, the half-full start, one payout per kill.
 * Ends with VPITY VALUES-OK.
 */
public class VPity {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VPity " : "FAIL VPity ") + n); }

    /** Legendary chance of one kill at enemy level 15, neutral sector: 5% battleship size, 15% cruiser size, rest small. */
    static double chance(java.util.Random r) {
        double x = r.nextDouble();
        if (x < 0.05) return 0.72 * 0.036;
        if (x < 0.20) return 0.31 * 0.016;
        return 0.0;
    }

    static void reset(float fill, float spot) {
        ModLoot.meterFill[ModLoot.M_LEG] = fill;
        ModLoot.meterSpot[ModLoot.M_LEG] = spot;
    }

    public static void main(String[] a) {
        java.util.Random r = new java.util.Random(15);
        final int N = 2000000;
        reset(0f, (float) Math.random());
        long plain = 0, meter = 0, both = 0, g = 0, gMax = 0, gPlain = 0, gPlainMax = 0;
        double since = 0, sinceMax = 0, cMax = 0;
        for (int i = 0; i < N; i++) {
            double c = chance(r);
            cMax = Math.max(cMax, c);
            boolean lucky = r.nextDouble() < c;
            boolean pity = ModLoot.meterStep(ModLoot.M_LEG, c);
            since += c;
            g++; gPlain++;
            if (lucky) { plain++; gPlainMax = Math.max(gPlainMax, gPlain); gPlain = 0; }
            if (pity) { meter++; sinceMax = Math.max(sinceMax, since); since = 0; }
            if (lucky || pity) { gMax = Math.max(gMax, g); g = 0; }
            both += (lucky ? 1 : 0) + (pity ? 1 : 0);
        }
        double avgPlain = (double) N / plain, avgMeter = (double) N / meter, avgBoth = (double) N / both;
        System.out.printf("VPity kills %d: plain 1 per %.0f (longest %d), meter 1 per %.0f, both 1 per %.0f (longest %d)%n",
                N, avgPlain, gPlainMax, avgMeter, avgBoth, gMax);
        is("plain rolls average about 1 per 490", Math.abs(avgPlain - 490) < 25);
        is("meter alone averages the same as plain", Math.abs(avgMeter - 490) < 25);
        is("pick A doubles it: about 1 per 245", Math.abs(avgBoth - 245) < 13);
        is("meter never goes past two bags of chance", sinceMax <= 2.0 + cMax + 1e-4);
        is("longest wait with both is shorter than plain", gMax < gPlainMax);

        // half-full start: the first payout comes within half a bag
        int late = 0;
        for (int k = 0; k < 2000; k++) {
            reset(0.5f, 0.5f + 0.5f * r.nextFloat());
            int n = 0;
            while (!ModLoot.meterStep(ModLoot.M_LEG, 1.0 / 490) && n < 10000) n++;
            if (n + 1 > 246) late++;
        }
        is("half-full start pays within 245 kills of 1-in-490 chance", late == 0);

        // big chances: at most one payout per kill, and the rate still matches
        reset(0f, 0.5f);
        int pays = 0;
        for (int k = 0; k < 100000; k++) if (ModLoot.meterStep(ModLoot.M_LEG, 0.9)) pays++;
        is("one payout per kill, rate 0.9 per kill", Math.abs(pays / 100000.0 - 0.9) < 0.01);
        is("zero chance never pays", !ModLoot.meterStep(ModLoot.M_LEG, 0) && !ModLoot.meterStep(ModLoot.M_LEG, -1));
        if (bad == 0) System.out.println("VPITY VALUES-OK");
        else System.out.println("VPITY VALUES-FAIL " + bad);
    }
}
