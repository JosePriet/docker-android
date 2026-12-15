package fr.testudo.spacecorsair.mod;

/**
 * v64 Resolute shield emitters JVM checks (owner picks 2026-12-02, cards 2026-12-03): fire-back multiplier steps,
 * the 3 s trigger window (5% hull / 20% shield), the 8 s / 5 s / cooldown phase clock, 50% vs bigger classes,
 * the police 40% cap. Ends with VRESO VALUES-OK.
 */
public class VReso {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VReso " : "FAIL VReso ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-4f; }

    public static void main(String[] a) {
        is("x1 under 10%", near(ModResolute.multFor(0.05f), 1f) && near(ModResolute.multFor(0f), 1f));
        is("x1.5 at 10%", near(ModResolute.multFor(0.10f), 1.5f) && near(ModResolute.multFor(0.24f), 1.5f));
        is("x2 at 25%", near(ModResolute.multFor(0.25f), 2f) && near(ModResolute.multFor(0.49f), 2f));
        is("x3 at 50%+", near(ModResolute.multFor(0.5f), 3f) && near(ModResolute.multFor(2f), 3f));

        ModResolute.St s = new ModResolute.St(false);
        // hull 1000, shield 500: 5% = 50 hull, 20% = 100 shield, window 3 s
        is("small hull hit no trigger", !ModResolute.window(s, 1000, 20, 0, 1000, 500, 3000, 0.05f, 0.2f));
        is("hull adds up in 3 s", ModResolute.window(s, 2500, 30, 0, 1000, 500, 3000, 0.05f, 0.2f));
        s = new ModResolute.St(false);
        is("old hit drops out", !ModResolute.window(s, 1000, 40, 0, 1000, 500, 3000, 0.05f, 0.2f)
            && !ModResolute.window(s, 4100, 40, 0, 1000, 500, 3000, 0.05f, 0.2f));
        s = new ModResolute.St(false);
        is("shield 20% triggers", !ModResolute.window(s, 1000, 0, 60, 1000, 500, 3000, 0.05f, 0.2f)
            && ModResolute.window(s, 1500, 0, 40, 1000, 500, 3000, 0.05f, 0.2f));
        s = new ModResolute.St(false);
        is("no shield fitted: hull only", !ModResolute.window(s, 1000, 10, 999, 1000, 0, 3000, 0.05f, 0.2f));

        s = new ModResolute.St(false);
        ModResolute.start(s, 8000);
        is("soak starts", s.phase == ModResolute.SOAK && s.left == 8000);
        is("immune in soak", ModResolute.immune(s.phase));
        is("still soaking at 7.9 s", ModResolute.step(s, 7900, 8000, 5000, 20000) == -1);
        is("fire at 8 s", ModResolute.step(s, 100, 8000, 5000, 20000) == ModResolute.FIRE && s.left == 5000 && ModResolute.immune(s.phase));
        is("cooldown at 13 s", ModResolute.step(s, 5000, 8000, 5000, 20000) == ModResolute.CD && s.left == 20000 && !ModResolute.immune(s.phase));
        is("ready at 33 s", ModResolute.step(s, 20000, 8000, 5000, 20000) == ModResolute.READY);
        is("ready stays ready", ModResolute.step(s, 99999, 8000, 5000, 20000) == -1 && s.phase == ModResolute.READY);
        s = new ModResolute.St(true);
        ModResolute.start(s, 8000);
        ModResolute.step(s, 8000, 8000, 5000, 40000);
        ModResolute.step(s, 5000, 8000, 5000, 40000);
        is("police 40 s cooldown", s.phase == ModResolute.CD && s.left == 40000);

        is("same class full", near(ModResolute.bigFactor(ModShips.BATTLECRUISER, false, 0.5f), 1f));
        is("smaller full", near(ModResolute.bigFactor(ModShips.FRIGATE, false, 0.5f), 1f));
        is("battleship half", near(ModResolute.bigFactor(ModShips.BATTLESHIP, false, 0.5f), 0.5f));
        is("titan half", near(ModResolute.bigFactor(ModShips.TITAN, false, 0.5f), 0.5f));
        is("boss half", near(ModResolute.bigFactor(ModShips.FRIGATE, true, 0.5f), 0.5f));

        is("police cap room", near(ModResolute.capped(300, 0, 1000, 0.4f), 300));
        is("police cap clips", near(ModResolute.capped(300, 250, 1000, 0.4f), 150));
        is("police cap spent", near(ModResolute.capped(300, 400, 1000, 0.4f), 0));
        System.out.println(bad == 0 ? "VRESO VALUES-OK" : "VRESO FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
