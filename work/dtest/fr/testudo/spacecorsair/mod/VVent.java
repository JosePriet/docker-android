package fr.testudo.spacecorsair.mod;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/**
 * v73 Crucible stern-vent animation JVM checks (owner note 2026-12-08): open/close timing, art names, police copies of the
 * frames (louvres in the hull's livery, fire through glow()). Ends with VVENT VALUES-OK.
 */
public class VVent {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VVent " : "FAIL VVent ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-4f; }

    public static void main(String[] a) {
        // timing: 0.35 s open, 0.7 s shut, a long frame gap counts as 0.1 s
        float o = 0;
        for (int i = 0; i < 7; i++) o = ModVents.step(o, 0.05f, true);
        is("open in 0.35 s", near(o, 1f));
        float c = 1;
        for (int i = 0; i < 7; i++) c = ModVents.step(c, 0.05f, false);
        is("half shut after 0.35 s", near(c, 0.5f));
        for (int i = 0; i < 7; i++) c = ModVents.step(c, 0.05f, false);
        is("shut in 0.7 s", near(c, 0f));
        is("frame gap capped", near(ModVents.step(0f, 5f, true), 0.1f / ModVents.OPEN_S));
        is("no time no change", near(ModVents.step(0.4f, 0f, true), 0.4f));
        is("ease ends", near(ModVents.ease(0f), 0f) && near(ModVents.ease(1f), 1f) && near(ModVents.ease(0.5f), 0.5f));
        is("NPC thrust opens, idle does not", 1.0f >= ModVents.THRUST_ON && 0.15f < ModVents.THRUST_ON);

        is("Crucible has vents", ModVents.has("ironclad_capital_1") && ModVents.has("pol_ironclad_capital_1"));
        is("other hulls do not", !ModVents.has("imperator") && !ModVents.has("ironclad_capital_1_glow_e") && !ModVents.has(null));

        // police copies
        String[] sp = ModPoliceGen.split("pol_ironclad_capital_1_vent_03");
        is("split louvre", sp != null && "ironclad_capital_1".equals(sp[0]) && "_vent_03".equals(sp[1]));
        sp = ModPoliceGen.split("pol_ironclad_capital_1_ventfire_06");
        is("split fire", sp != null && "ironclad_capital_1".equals(sp[0]) && "_ventfire_06".equals(sp[1]));
        sp = ModPoliceGen.split("pol_ironclad_capital_1_ventglow");
        is("split glow", sp != null && "ironclad_capital_1".equals(sp[0]) && "_ventglow".equals(sp[1]));

        int w = 4;
        int[] hull = new int[w * w];
        for (int i = 0; i < hull.length; i++) hull[i] = 0xFF000000 | ((40 + i * 12) << 16) | ((60 + i * 10) << 8) | (50 + i * 9);
        int[] lv = new int[w * w];
        lv[5] = 0xFF8090A0; lv[6] = 0xFF101010; lv[9] = 0x80606060;
        int[] fire = new int[w * w];
        fire[6] = 0xC0FFA040;
        Map<String, ModPoliceGen.Img> art = new HashMap<String, ModPoliceGen.Img>();
        art.put("ironclad_capital_1", new ModPoliceGen.Img(w, w, hull.clone(), false));
        art.put("ironclad_capital_1_vent_03", new ModPoliceGen.Img(w, w, lv.clone(), false));
        art.put("ironclad_capital_1_ventfire_03", new ModPoliceGen.Img(w, w, fire.clone(), false));
        ModPoliceGen.Img pl = ModPoliceGen.make("pol_ironclad_capital_1_vent_03", art::get);
        is("police louvre made", pl != null && pl.w == w);
        boolean alphaKept = pl != null;
        for (int i = 0; pl != null && i < lv.length; i++) alphaKept &= (pl.px[i] >>> 24) == (lv[i] >>> 24);
        is("police louvre keeps the frame's alpha", alphaKept);
        is("police louvre recoloured", pl != null && pl.px[5] != lv[5]);
        ModPoliceGen.Img pf = ModPoliceGen.make("pol_ironclad_capital_1_ventfire_03", art::get);
        is("police fire is blue", pf != null && (pf.px[6] & 255) > ((pf.px[6] >> 16) & 255) && (pf.px[6] >>> 24) == 0xC0);
        is("louvre without hull is not made", ModPoliceGen.ventLouvres(4, art.get("ironclad_capital_1_vent_03"), null, "x") == null);
        is("sources untouched", java.util.Arrays.equals(art.get("ironclad_capital_1").px, hull) && java.util.Arrays.equals(art.get("ironclad_capital_1_vent_03").px, lv));

        Set<String> shipped = new HashSet<String>(art.keySet());
        Set<String> v = ModPoliceGen.virtualNames(shipped);
        is("listed police louvre + fire", v.contains("pol_ironclad_capital_1_vent_03") && v.contains("pol_ironclad_capital_1_ventfire_03"));
        is("missing frames not listed", !v.contains("pol_ironclad_capital_1_vent_01") && !v.contains("pol_ironclad_capital_1_ventglow"));

        System.out.println(bad == 0 ? "VVENT VALUES-OK" : "VVENT FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
