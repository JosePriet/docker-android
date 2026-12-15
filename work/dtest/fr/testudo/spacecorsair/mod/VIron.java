package fr.testudo.spacecorsair.mod;

/**
 * v68 Ironclad armour JVM checks (owner picks 2026-12-02): 75/25 split and overflow, speed +35% at no armour,
 * sub-turret counts, repair price (class base x level 0.5..1.0, cap 30k), drone hits (3 to kill, brood 75% less),
 * chip shot = 5% of DPS, plate bands, turret slots inside the hull. Ends with VIRON VALUES-OK.
 */
public class VIron {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VIron " : "FAIL VIron ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-3f; }

    public static void main(String[] x) {
        float[] r = ModIronclad.split(100, 1000, 0.75f);
        is("75 to armour, 25 to hull", near(r[0], 25) && near(r[1], 925));
        r = ModIronclad.split(100, 30, 0.75f);
        is("overflow goes to hull", near(r[0], 70) && near(r[1], 0));
        r = ModIronclad.split(100, 0, 0.75f);
        is("no armour: all hull", near(r[0], 100) && near(r[1], 0));
        // 250% total: base 1000 + armour 1500, all damage counted until the hull is gone
        float armour = 1500, hull = 1000, dealt = 0;
        while (hull > 0) { r = ModIronclad.split(10, armour, 0.75f); armour = r[1]; hull -= r[0]; dealt += 10; }
        is("player soaks 250% in all", Math.abs(dealt - 2500) <= 10);
        armour = 750; hull = 1000; dealt = 0;
        while (hull > 0) { r = ModIronclad.split(10, armour, 0.75f); armour = r[1]; hull -= r[0]; dealt += 10; }
        is("NPC soaks 175% in all", Math.abs(dealt - 1750) <= 10);

        is("speed full armour x1", near(ModIronclad.speedMult(1f, 0.35f), 1f));
        is("speed half armour", near(ModIronclad.speedMult(0.5f, 0.35f), 1.175f));
        is("speed no armour +35%", near(ModIronclad.speedMult(0f, 0.35f), 1.35f));

        is("cruiser 4 guns", ModIronclad.gunCount(ModShips.CRUISER, false) == 4);
        is("industrial 4 guns", ModIronclad.gunCount(ModShips.INDUSTRIAL, false) == 4);
        is("battleship 6 guns", ModIronclad.gunCount(ModShips.BATTLESHIP, false) == 6);
        is("Foundry Sentinel 8 guns", ModIronclad.gunCount(ModShips.BATTLESHIP, true) == 8);
        is("frigate 4 guns", ModIronclad.gunCount(ModShips.FRIGATE, false) == 4);

        is("cruiser base 10k", ModIronclad.repairBase(ModShips.CRUISER, false, 10000, 20000, 30000) == 10000);
        is("Tortoise base 10k", ModIronclad.repairBase(ModShips.INDUSTRIAL, false, 10000, 20000, 30000) == 10000);
        is("Tempest base 20k", ModIronclad.repairBase(ModShips.BATTLESHIP, false, 10000, 20000, 30000) == 20000);
        is("Sentinel base 30k", ModIronclad.repairBase(ModShips.BATTLESHIP, true, 10000, 20000, 30000) == 30000);
        is("level 1 factor 0.5", near(ModIronclad.levelFactor(1), 0.5f));
        is("level 40 factor 1.0", near(ModIronclad.levelFactor(40), 1f) && near(ModIronclad.levelFactor(55), 1f));
        is("level 20.5 factor 0.75", near(ModIronclad.levelFactor(20), 0.5f + 0.5f * 19f / 39f));
        is("full armour free", ModIronclad.price(1f, 30000, 40, 30000) == 0);
        is("all gone Sentinel L40 = 30k", ModIronclad.price(0f, 30000, 40, 30000) == 30000);
        is("half gone cruiser L1 = 2.5k", ModIronclad.price(0.5f, 10000, 1, 30000) == 2500);
        is("cap 30k", ModIronclad.price(0f, 50000, 40, 30000) == 30000);

        float h = ModIronclad.droneHit(900, false, 0.34f, 0.75f);
        is("drone 3 hits", 900 - 2 * h > 0 && 900 - 3 * h <= 0);
        is("brood takes 75% less", near(ModIronclad.droneHit(900, true, 0.34f, 0.75f), 900 * 0.34f * 0.25f));
        is("chip shot 5% DPS over 1 s", near(ModIronclad.chip(400, 0.05f, 1000), 20));

        is("bands full", ModIronclad.band(1f, 8) == 0);
        is("bands 1/8 gone", ModIronclad.band(0.875f, 8) == 1 && ModIronclad.band(0.88f, 8) == 0);
        is("bands all gone", ModIronclad.band(0f, 8) == 8);
        boolean in = true;
        for (int n : new int[] {4, 6, 8}) {
            for (int i = 0; i < n; i++) {
                float[] s = ModIronclad.slot(i, n);
                if (Math.abs(s[0]) > 0.2f || Math.abs(s[1]) > 0.32f) in = false;
                if (i % 2 == 1) { float[] p = ModIronclad.slot(i - 1, n); if (!near(p[0], -s[0]) || !near(p[1], s[1])) in = false; }
            }
        }
        is("slots mirrored inside the hull", in);
        System.out.println(bad == 0 ? "VIRON VALUES-OK" : "VIRON FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
