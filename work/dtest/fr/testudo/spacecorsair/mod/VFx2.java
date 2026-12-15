package fr.testudo.spacecorsair.mod;

/** FX batch 2 JVM checks (faction signatures, owner picks 2026-12-14): faction ids, slow chase, pinlight patterns. Ends with VFX2 VALUES-OK. */
public class VFx2 {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VFx2 " : "FAIL VFx2 ") + n); }

    public static void main(String[] a) {
        is("faction keys", ModFactionFx.idOf("spartan") == ModFactionFx.SPARTAN && ModFactionFx.idOf("varn") == ModFactionFx.VARN
            && ModFactionFx.idOf("warden") == ModFactionFx.WARDEN && ModFactionFx.idOf("") == ModFactionFx.NONE && ModFactionFx.idOf(null) == ModFactionFx.NONE);
        // running lights: slow travel (no flicker), nose to stern, then rest
        float c0 = ModFactionFx.chase(0, 4200, 0.75f, 0), c1 = ModFactionFx.chase(1000, 4200, 0.75f, 0);
        is("chase moves nose to stern", c1 > c0);
        is("chase step per 16 ms frame is small (no flicker)", ModFactionFx.chase(1016, 4200, 0.75f, 0) - c1 < 0.01f);
        is("chase rests after travel", ModFactionFx.chase(3500, 4200, 0.75f, 0) == -1);
        is("chase starts just before the nose", Math.abs(c0 + 0.1f) < 1e-4f);
        // police alternate red / blue: never both lit
        boolean alt = true, both = false;
        for (long t = 0; t < 1600; t += 10) {
            float l = ModFactionFx.pin(t, false, -1, -1, 1), r = ModFactionFx.pin(t, false, 1, -1, 1);
            if (l > 0.5f && r > 0.5f) both = true;
            if (l < 0.5f && r < 0.5f) alt = false;
        }
        is("police lights alternate", alt && !both);
        is("police period is regular 0.4 s", ModFactionFx.pin(100, false, -1, -1, 1) > 0.5f && ModFactionFx.pin(500, false, 1, -1, 1) > 0.5f);
        boolean paired = true;
        for (long t = 0; t < 2400; t += 10) paired &= ModFactionFx.pin(t, true, -1, -1, 1) == ModFactionFx.pin(t, true, 1, -1, 1);
        is("CCEF pulses paired", paired);
        is("CCEF double pulse", ModFactionFx.pin(50, true, 1, -1, 1) > 0.5f && ModFactionFx.pin(150, true, 1, -1, 1) < 0.5f && ModFactionFx.pin(250, true, 1, -1, 1) > 0.5f);
        is("hit side double-pulses", ModFactionFx.pin(600, false, 1, 40, 1) > 0.5f && ModFactionFx.pin(600, false, 1, 120, 1) < 0.5f && ModFactionFx.pin(600, false, 1, 200, 1) > 0.5f);
        is("other side unaffected by the hit", ModFactionFx.pin(100, false, -1, 120, 1) > 0.5f);
        // review p3-art: Low quality wreck variant (Throne v2 is straight slabs, so Low shows its v1)
        is("wreck low: throne v1", ModWreck.lowVariant("crimson_throne", 3) == 0);
        is("wreck low: others v2", ModWreck.lowVariant("albatros", 3) == 1 && ModWreck.lowVariant("warlord", 2) == 1);
        is("wreck low: single variant", ModWreck.lowVariant("crimson_throne", 1) == 0 && ModWreck.lowVariant("albatros", 1) == 0);
        System.out.println(bad == 0 ? "VFX2 VALUES-OK" : "VFX2 FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
