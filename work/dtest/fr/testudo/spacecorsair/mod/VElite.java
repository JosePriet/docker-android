package fr.testudo.spacecorsair.mod;

/**
 * v62 elite police / CCEF JVM checks (owner picks 2026-12-02): police / CCEF size factors, the lock-line fire gate,
 * the dash trigger, tether slow never stacking. Ends with VELITE VALUES-OK.
 */
public class VElite {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VElite " : "FAIL VElite ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-4f; }

    public static void main(String[] a) {
        float fr = ModElite.SIZE_FRIGATE, de = ModElite.SIZE_DESTROYER, cc = ModElite.SIZE_CCEF;
        is("police frigate 1.15", near(ModElite.sizeMult(ModShips.FRIGATE, false, fr, de, cc), 1.15f));
        is("police destroyer 1.1", near(ModElite.sizeMult(ModShips.DESTROYER, false, fr, de, cc), 1.1f));
        is("police cruiser unchanged", near(ModElite.sizeMult(ModShips.CRUISER, false, fr, de, cc), 1f));
        is("ccef frigate 1.15x1.35", near(ModElite.sizeMult(ModShips.FRIGATE, true, fr, de, cc), 1.15f * 1.35f));
        is("ccef destroyer 1.1x1.35", near(ModElite.sizeMult(ModShips.DESTROYER, true, fr, de, cc), 1.1f * 1.35f));
        is("ccef battleship unchanged", near(ModElite.sizeMult(ModShips.BATTLESHIP, true, fr, de, cc), 1f));

        long[] st = {-1, -1};
        is("first shot held", ModElite.hold(st, 1000, 500, 1000));
        is("held at 0.4 s", ModElite.hold(st, 1400, 500, 1000));
        is("fires at 0.5 s", !ModElite.hold(st, 1500, 500, 1000));
        is("keeps firing", !ModElite.hold(st, 1800, 500, 1000) && !ModElite.hold(st, 2100, 500, 1000));
        is("silence 1.1 s relocks", ModElite.hold(st, 3200, 500, 1000));

        is("in range: no dash", !ModElite.runs(0, 0, 500, 0, 5, 0, 900));
        is("out of range moving away: dash", ModElite.runs(0, 0, 1200, 0, 5, 0, 900));
        is("out of range closing: no dash", !ModElite.runs(0, 0, 1200, 0, -5, 0, 900));

        is("slow fresh", near(ModElite.slow(1f, 0, 0.7f), 0.7f));
        is("pin stronger kept", near(ModElite.slow(0.2f, 1000, 0.7f), 0.2f));
        is("tether stronger than weak", near(ModElite.slow(0.9f, 1000, 0.7f), 0.7f));

        // review P2 audio: the siren and hull alarm outrank every weapon and the rumble loop (priority 0)
        is("siren top priority", ModSound.priority("elite_siren") == 3 && ModSound.priority("hull_alarm") == 3);
        is("warnings above weapons", ModSound.priority("shield_down") == 2 && ModSound.priority("warp_in") == 2);
        is("weapons default", ModSound.priority("wpn_rail") == 1 && ModSound.priority("gun_heavy") == 1);
        for (String n : ModSound.NAMES) is("priority set " + n, ModSound.priority(n) >= 1 && ModSound.priority(n) < ModSound.priority("elite_siren") + 1);
        System.out.println(bad == 0 ? "VELITE VALUES-OK" : "VELITE FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
