package fr.testudo.spacecorsair.mod;

/**
 * Kre'tari Brood-Mother regeneration JVM checks (owner picks 2026-12-02): regen per second, mission-cut hull, scorch
 * stacks (cap, 3 s life per stack, oldest renewed at cap), regen cut per stack, fire / not-fire weapon families,
 * ModTune keys. Ends with VKRET VALUES-OK.
 */
public class VKret {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VKret " : "FAIL VKret ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) <= 1e-3f * Math.max(1f, Math.abs(b)); }

    public static void main(String[] x) throws Exception {
        ModTune.testSet(new java.util.HashMap<String, Float>());
        float pct = ModKretari.regenPct(), cut = ModKretari.stackCut();
        int max = ModKretari.maxStacks();
        long ms = ModKretari.stackMs();
        is("defaults 0.8%/s, 4 stacks, 3 s, 25%", near(pct, 0.008f) && max == 4 && ms == 3000 && near(cut, 0.25f));

        // ---- regen amounts
        is("1 s on 1,000,000 hull = 8,000", near(ModKretari.regen(1000000f, pct, 1f, 1000), 8000f));
        is("mission 40% hull (400,000): 1 s = 3,200", near(ModKretari.regen(400000f, pct, 1f, 1000), 3200f));
        is("16 ms frame = 128", near(ModKretari.regen(1000000f, pct, 1f, 16), 128f));

        // ---- multiplier per stack
        is("0..4 stacks = 1, .75, .5, .25, 0", near(ModKretari.mult(0, cut), 1f) && near(ModKretari.mult(1, cut), 0.75f)
            && near(ModKretari.mult(2, cut), 0.5f) && near(ModKretari.mult(3, cut), 0.25f) && near(ModKretari.mult(4, cut), 0f));
        is("never negative", ModKretari.mult(6, cut) == 0f);

        // ---- stacks
        ModKretari.St s = new ModKretari.St();
        is("no stacks at start", ModKretari.stacks(s, 0) == 0);
        ModKretari.addStack(s, 0, max, ms);
        ModKretari.addStack(s, 500, max, ms);
        is("2 hits = 2 stacks", ModKretari.stacks(s, 600) == 2);
        is("first expires at 3.0 s, second still live", ModKretari.stacks(s, 3000) == 1 && ModKretari.stacks(s, 3499) == 1);
        is("all gone at 3.5 s", ModKretari.stacks(s, 3500) == 0);
        s = new ModKretari.St();
        for (int i = 0; i < 9; i++) ModKretari.addStack(s, i * 100, max, ms);
        is("9 quick hits cap at 4", ModKretari.stacks(s, 900) == 4);
        is("4 stacks = no regen", ModKretari.mult(ModKretari.stacks(s, 900), cut) == 0f);
        is("renewed stacks: still 4 at 3.45 s (hits up to 0.8 s)", ModKretari.stacks(s, 3450) == 4);
        is("all expire 3 s after the last hit", ModKretari.stacks(s, 3800) == 0);
        s = new ModKretari.St();
        ModKretari.addStack(s, 0, max, ms);
        ModKretari.addStack(s, 1000, max, ms);
        ModKretari.addStack(s, 2000, max, ms);
        ModKretari.addStack(s, 2100, max, ms);
        int slot = ModKretari.addStack(s, 2500, max, ms);   // at cap: the oldest (hit at 0) is renewed
        is("at cap the oldest stack is renewed", slot == 0 && s.until[0] == 5500 && ModKretari.stacks(s, 3500) == 4);

        // ---- fire families
        is("missile = fire", ModKretari.fireKind(true, false, -1, -1));
        is("Phoenix Lance = fire", ModKretari.fireKind(false, true, -1, -1));
        is("artillery = fire", ModKretari.fireKind(false, false, -1, ModWeapons.ARTY));
        is("blaster = fire", ModKretari.fireKind(false, false, -1, ModWeapons.BLAST));
        is("Shrapnel Flak (reskin 0 on autocannon) = fire", ModKretari.fireKind(false, false, 0, ModWeapons.AUTO));
        is("Solar Lance (reskin 1 on blaster) = not fire", !ModKretari.fireKind(false, false, 1, ModWeapons.BLAST));
        is("Brood Spines (reskin 2) = not fire", !ModKretari.fireKind(false, false, 2, ModWeapons.AUTO));
        is("railgun, autocannon, disintegrator, arc = not fire", !ModKretari.fireKind(false, false, -1, ModWeapons.RAIL)
            && !ModKretari.fireKind(false, false, -1, ModWeapons.AUTO) && !ModKretari.fireKind(false, false, -1, ModWeapons.DISINT)
            && !ModKretari.fireKind(false, false, -1, ModWeapons.ARC));
        is("stock laser (no family) = not fire", !ModKretari.fireKind(false, false, -1, -1));
        is("reskin spec but stock bullet = not fire", !ModKretari.fireKind(false, false, 0, -1));

        // ---- faction guns (any fire source, owner 2026-12-02); KEYS order spartan reaver kretari varn ironclad helion warden
        is("Reaver flak and Ironclad artillery = fire", ModKretari.factionFire(1) && ModKretari.factionFire(4));
        is("Spartan rail, Kre'tari spines, Varn disintegrator, Helion lance, Warden = not fire", !ModKretari.factionFire(0)
            && !ModKretari.factionFire(2) && !ModKretari.factionFire(3) && !ModKretari.factionFire(5) && !ModKretari.factionFire(6));
        is("unknown faction = not fire", !ModKretari.factionFire(-1) && !ModKretari.factionFire(9));

        // ---- tune keys
        java.util.HashMap<String, Float> t = new java.util.HashMap<String, Float>();
        t.put("kretari.regen_pct", 0.01f); t.put("kretari.max_stacks", 5f); t.put("kretari.stack_s", 2f); t.put("kretari.stack_cut", 9f);
        ModTune.testSet(t);
        is("tune keys read (cut clamped to 1)", near(ModKretari.regenPct(), 0.01f) && ModKretari.maxStacks() == 5 && ModKretari.stackMs() == 2000
            && near(ModKretari.stackCut(), 1f));
        boolean listed = true;
        for (String k : new String[]{"kretari.regen_pct", "kretari.max_stacks", "kretari.stack_s", "kretari.stack_cut"})
            listed &= java.util.Arrays.asList(ModTune.KEYS).contains(k);
        is("keys listed in ModTune.KEYS", listed);
        ModTune.testSet(new java.util.HashMap<String, Float>());

        System.out.println(bad == 0 ? "VKRET VALUES-OK" : "VKRET FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
