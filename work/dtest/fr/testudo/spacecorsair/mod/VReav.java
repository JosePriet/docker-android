package fr.testudo.spacecorsair.mod;

/**
 * Reaver blood drain JVM checks (owner picks 2026-12-02, cards 2026-12-03): the 7 Reaver hulls, ramp, drain and floor,
 * damage bonus, lifesteal by stage (stock = s1), heal cap, enemy 33%, hull bands for plate stripping, aura weights.
 * Ends with VREAV VALUES-OK.
 */
public class VReav {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VReav " : "FAIL VReav ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) <= 1e-4f * Math.max(1f, Math.abs(b)); }

    public static void main(String[] x) throws Exception {
        ModTune.testSet(new java.util.HashMap<String, Float>());

        // ---- the 7 Reaver hulls
        java.util.TreeSet<String> rv = new java.util.TreeSet<String>();
        for (ModShips.Hull h : ModShips.HULLS) if (h != null && "reaver".equals(ModShips.factionKey(h))) rv.add(h.name);
        is("Reaver hulls = Viper, Bulldog, Albatros, Raptor, Warlord, Pillager's Due, Crimson Throne " + rv,
            rv.equals(new java.util.TreeSet<String>(java.util.Arrays.asList("Viper", "Bulldog", "Albatros", "Raptor", "Warlord", "Pillager's Due", "Crimson Throne"))));
        for (ModShips.Hull h : ModShips.HULLS) {
            if (h == null) continue;
            if ("Pillager's Due".equals(h.name)) is("Pillager's Due keeps its self-repair", h.hullRegen > 0);
            if ("Crimson Throne".equals(h.name)) is("Crimson Throne keeps its furnace core repair (Nova code untouched)", h.hullRegen > 0 && "crimson_throne".equals(h.art));
        }

        // ---- defaults
        is("combat 3.5 s, ramp 10 s", ModReaver.combatMs() == 3500 && ModReaver.rampMs() == 10000);
        is("drain 2 -> 4%/s, bonus 5 -> 25%, floor 35%, heal cap 5%/s, enemy 33%",
            near(ModReaver.drainLo(), 0.02f) && near(ModReaver.drainHi(), 0.04f) && near(ModReaver.bonusLo(), 0.05f)
            && near(ModReaver.bonusHi(), 0.25f) && near(ModReaver.floor(), 0.35f) && near(ModReaver.healCap(), 0.05f) && near(ModReaver.enemyMult(), 0.33f));
        is("lifesteal s1..s5 = 15/20/25/30/35%", near(ModReaver.steal(1), 0.15f) && near(ModReaver.steal(2), 0.20f)
            && near(ModReaver.steal(3), 0.25f) && near(ModReaver.steal(4), 0.30f) && near(ModReaver.steal(5), 0.35f));
        is("stock hull (stage 0) steals like s1 (owner 2026-12-03)", near(ModReaver.steal(0), 0.15f));

        // ---- ramp
        long rm = ModReaver.rampMs();
        is("ramp 0 at start, 0.5 at 5 s, 1 at 10 s and after", near(ModReaver.ramp(0, rm), 0f) && near(ModReaver.ramp(5000, rm), 0.5f)
            && near(ModReaver.ramp(10000, rm), 1f) && near(ModReaver.ramp(30000, rm), 1f));
        is("drain at 5 s = 3%/s", near(ModReaver.lerp(ModReaver.drainLo(), ModReaver.drainHi(), ModReaver.ramp(5000, rm)), 0.03f));

        // ---- drain and floor
        is("1 s at 2% on 100,000 = 2,000", near(ModReaver.drainStep(100000, 100000, 0.02f, 0.35f, 1000), 2000f));
        is("drain stops at the floor (36,000 -> takes 1,000)", near(ModReaver.drainStep(36000, 100000, 0.04f, 0.35f, 1000), 1000f));
        is("no drain at or below 35%", ModReaver.drainStep(35000, 100000, 0.04f, 0.35f, 1000) == 0f && ModReaver.drainStep(20000, 100000, 0.04f, 0.35f, 1000) == 0f);
        float life = 100000f;
        for (int i = 0; i < 200; i++) life -= ModReaver.drainStep(life, 100000, 0.04f, 0.35f, 1000);
        is("200 s of drain ends exactly at 35%", near(life, 35000f));

        // ---- bonus (state)
        ModReaver.clock = 100000;
        ModReaver.St s = new ModReaver.St();
        is("out of combat: no bonus", ModReaver.bonus(s) == 0f);
        s.last = ModReaver.clock; s.combat = 0;
        is("combat start: +5%", near(ModReaver.bonus(s), 0.05f));
        s.combat = 10000;
        is("10 s of combat: +25%", near(ModReaver.bonus(s), 0.25f));
        s.npc = true;
        is("enemy at max: +8.25% (33%)", near(ModReaver.bonus(s), 0.0825f));
        s.npc = false;
        ModReaver.clock = 100000 + 3500;
        is("3.5 s after the last event: still in combat", ModReaver.inCombat(s));
        ModReaver.clock = 100000 + 3501;
        is("past 3.5 s: out of combat, no bonus", !ModReaver.inCombat(s) && ModReaver.bonus(s) == 0f && ModReaver.rampOf(s) == 0f);

        // ---- lifesteal and heal cap
        float cap = 0.05f * 100000;   // 5,000 a second
        is("s5 steals 35% of 10,000 = 3,500", near(ModReaver.healFor(10000, 0.35f, cap, 50000, 100000), 3500f));
        is("heal capped by the budget (5% of hull a second)", near(ModReaver.healFor(100000, 0.35f, cap, 50000, 100000), 5000f));
        is("no overheal past max hull", near(ModReaver.healFor(10000, 0.35f, cap, 99000, 100000), 1000f));
        is("budget refills 5%/s, holds one second", near(ModReaver.refill(0, 0.05f, 100000, 500), 2500f) && near(ModReaver.refill(4000, 0.05f, 100000, 1000), 5000f));
        float ecap = 0.05f * 0.33f * 100000;
        is("enemy s5: 35% x 33% of 10,000 = 1,155; cap 1,650/s", near(ModReaver.healFor(10000, 0.35f * 0.33f, ecap, 50000, 100000), 1155f) && near(ecap, 1650f));

        // ---- plate bands
        is("bands 0/1/2/3 at 80/70/40/10%", ModReaver.band(0.8f) == 0 && ModReaver.band(0.7f) == 1 && ModReaver.band(0.4f) == 2 && ModReaver.band(0.1f) == 3);
        is("bands switch at 75/50/25%", ModReaver.band(0.75f) == 0 && ModReaver.band(0.7499f) == 1 && ModReaver.band(0.5f) == 1 && ModReaver.band(0.25f) == 2);
        is("bigger ships shed more pieces", ModReaver.PIECES[0] < ModReaver.PIECES[1] && ModReaver.PIECES[1] < ModReaver.PIECES[2] && ModReaver.PIECES[2] < ModReaver.PIECES[3]);

        // ---- aura
        float[] w0 = ModReaver.weights(0f), w5 = ModReaver.weights(0.5f), w1 = ModReaver.weights(1f);
        is("aura calm at start, build halfway, violent at max", near(w0[0], 1f) && near(w5[1], 1f) && near(w1[2], 1f));
        is("aura weights sum to 1", near(w0[0] + w0[1] + w0[2], 1f) && near(ModReaver.weights(0.3f)[0] + ModReaver.weights(0.3f)[1] + ModReaver.weights(0.3f)[2], 1f));
        is("violent burst for 3.5 s after the ramp maxes, then settles", near(ModReaver.violence(1000 + 3500, 1000, 1f), 1f) && ModReaver.violence(1000 + 3500 + 900, 1000, 1f) == 0f);
        is("heartbeat speeds up with the ramp", ModReaver.beat(0, 0f) == 0f && ModReaver.beat(132, 0f) > 0.99f);

        // ---- tune
        java.util.Map<String, Float> t = new java.util.HashMap<String, Float>();
        t.put("reaver.steal_s5", 0.5f); t.put("reaver.floor", 5f);
        ModTune.testSet(t);
        is("tune key reaver.steal_s5 = 0.5, floor clamped to 1", near(ModReaver.steal(5), 0.5f) && near(ModReaver.floor(), 1f));
        ModTune.testSet(new java.util.HashMap<String, Float>());
        boolean keys = true;
        for (String k : new String[] {"reaver.combat_s", "reaver.ramp_s", "reaver.drain_lo", "reaver.drain_hi", "reaver.bonus_lo", "reaver.bonus_hi", "reaver.floor",
            "reaver.heal_cap", "reaver.enemy_mult", "reaver.steal_s1", "reaver.steal_s5"}) keys &= java.util.Arrays.asList(ModTune.KEYS).contains(k);
        is("ModTune.KEYS lists the reaver keys", keys);

        System.out.println(bad == 0 ? "VREAV VALUES-OK" : "VREAV FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
