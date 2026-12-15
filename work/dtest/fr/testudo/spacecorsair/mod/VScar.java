package fr.testudo.spacecorsair.mod;

import java.io.File;
import java.util.ArrayList;
import java.util.List;

/**
 * Damage states JVM checks (owner 2026-11-28/30): interior grid depth, mark snapping (never off the hull, shrunk to fit),
 * repair taking marks off, wreck variant choice by killing family, hand-drawn variant data (piece order, solid masks),
 * scar atlas cell layout. Ends with VSCAR VALUES-OK.
 */
public class VScar {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VScar " : "FAIL VScar ") + n); }

    static void wreckPacks() throws Exception {
        File d = java.nio.file.Files.createTempDirectory("wreck-chain").toFile();
        File packs = new File(d, "packs");
        packs.mkdirs();
        String art = "crimson_throne", key = "wreck_" + art + "_v1";
        String tagged = ModWreckData.ATLASES.get(key);
        ModContent.testReset(d);
        try {
            ModContent.testLoad();
            is("no pack -> generic", ModWreck.variantTex(art, 0) == null);
            File old = V60U.zip(new File(packs, "old.zip"), new String[][] {
                {"pack.txt", "id=old\nbuild=0\napi=1\n"}, {"modart/" + key + ".webp", "old"},
                {"modart/" + key + "_rdeadbeef.webp", "wrong revision"}});
            List<String[]> chain = new ArrayList<String[]>();
            chain.add(new String[] {"old", ModContent.sha256(old)});
            ModContent.setChain(null, chain);
            ModContent.testReset(d); ModContent.testLoad();
            is("untagged and stale cache -> generic", ModWreck.variantTex(art, 0) == null);
            File overlay = V60U.zip(new File(packs, "overlay.zip"), new String[][] {
                {"pack.txt", "id=overlay\nbuild=60\napi=1\n"}, {"modart/" + tagged + ".webp", "new"}});
            is("v47 rejects new overlay", ModContent.validate(overlay, "overlay", 54, 1) != null);
            is("target accepts overlay", ModContent.validate(overlay, "overlay", 60, 1) == null);
            chain.add(new String[] {"overlay", ModContent.sha256(overlay)});
            ModContent.setChain(null, chain);
            ModContent.testReset(d); ModContent.testLoad();
            is("legacy lookup cannot see new pixels", "old".equals(V60U.read(ModContent.open(null, "modart/" + key + ".webp"))));
            is("matching revision", tagged.equals(ModWreck.variantTex(art, 0)));
            is("absent sibling and debris", ModWreck.variantTex(art, 1) == null && ModWreck.atlas("wreck_" + art + "_debris") == null);
            ModContent.setSafeMode(null, true);
            ModContent.testReset(d); ModContent.testLoad();
            is("safe mode -> generic", ModWreck.variantTex(art, 0) == null);
            ModContent.setSafeMode(null, false);
            is("undo", ModContent.undo(null));
            ModContent.testReset(d); ModContent.testLoad();
            is("undo to old cache -> generic", ModWreck.variantTex(art, 0) == null);
        } finally {
            ModContent.testReset(null);
            for (File f : packs.listFiles()) f.delete();
            packs.delete();
            for (File f : d.listFiles()) f.delete();
            d.delete();
        }
    }

    public static void main(String[] a) throws Exception {
        wreckPacks();
        int g = ModArt.GRID;
        // ---- interior grid: a solid 12 x 24 cell block (x 10..21, y 4..27), the rest empty; one half-covered cell
        int[] n = new int[g * g], in = new int[g * g];
        for (int i = 0; i < n.length; i++) n[i] = 36;
        for (int y = 4; y < 28; y++) for (int x = 10; x < 22; x++) in[y * g + x] = 36;
        in[16 * g + 9] = 18;   // 50% cover: not solid
        byte[] grid = ModArt.interiorGrid(n, in);
        is("outside is 0", grid[0] == 0 && grid[16 * g + 9] == 0);
        is("block edge cell is 1", grid[4 * g + 15] == 1 && grid[16 * g + 10] == 1);
        is("block centre is 6 deep", grid[16 * g + 15] == 6 || grid[16 * g + 16] == 6);
        // image border counts as outside
        int[] all = new int[g * g];
        java.util.Arrays.fill(all, 36);
        byte[] full = ModArt.interiorGrid(all, all);
        is("full image: border 1, centre 16", full[0] == 1 && full[16 * g + 16] == 16);

        // ---- snapping
        float[] out = new float[2];
        is("snap on an empty grid fails", !ModScars.snap(new byte[g * g], 0.5f, 0.5f, 0.2f, out));
        is("snap in deep hull keeps the spot", ModScars.snap(grid, 15.5f / g, 16.5f / g, 0.16f, out) && (int) out[0] == 16 * g + 15 && out[1] == 0.16f);
        ModScars.snap(grid, 0.02f, 0.5f, 0.16f, out);   // hit point far left in empty space
        int c = (int) out[0];
        is("snap from space lands deep enough (" + grid[c] + ")", grid[c] >= (int) Math.ceil(0.3f * 0.16f * g));
        is("snap from space lands on the near side", c % g <= 16);
        ModScars.snap(grid, 0.5f, 0.5f, 0.9f, out);    // a mark too big for the hull is shrunk
        is("too-big mark shrinks to fit (" + out[1] + ")", out[1] < 0.9f && grid[(int) out[0]] >= 6);

        // ---- repair removes marks, newest kept
        ModScars.State s = new ModScars.State();
        s.n = 10;
        for (int i = 0; i < 10; i++) { s.born[i] = 1000 + i; s.u[i] = i; }
        s.lastHp = 0.5f;
        ModScars.heal(s, 0.85f);   // 15% missing = 5 marks
        is("heal to 85% keeps 5 marks (" + s.n + ")", s.n == 5);
        boolean newest = true;
        for (int i = 0; i < s.n; i++) newest &= s.u[i] >= 5;
        is("the newest marks stay", newest);
        is("kept marks oldest first (ring overwrites the oldest)", s.u[0] == 5 && s.u[4] == 9 && s.next == 0);
        s.share[ModScars.RAIL] = 50; s.killFam = ModScars.RAIL;
        s.lastHp = 0.85f;
        ModScars.heal(s, 1.0f);
        is("full hull: no marks", s.n == 0);
        is("full hull: damage history reset", s.killFam == -1 && s.share[ModScars.RAIL] == 0);
        s.killFam = ModScars.MISSILE; s.lastHp = 0.9f;
        ModScars.heal(s, 1.0f);
        is("full hull without marks also resets the history", s.killFam == -1);
        s.n = 4; s.lastHp = 0.6f;
        ModScars.heal(s, 0.55f);
        is("taking damage removes nothing", s.n == 4);

        // ---- wreck variant by killing family (70% preferred + 30% any of 3)
        int[] rail = new int[3], miss = new int[3], gen = new int[3];
        for (int i = 0; i < 30000; i++) {
            rail[ModScars.variantFor(ModScars.RAIL, 3)]++;
            miss[ModScars.variantFor(ModScars.MISSILE, 3)]++;
            gen[ModScars.variantFor(ModScars.AUTO, 3)]++;
        }
        is("railgun kills mostly sliced (" + rail[0] + ")", rail[0] > 23000 && rail[0] < 25000);
        is("missile kills mostly blown apart (" + miss[2] + ")", miss[2] > 23000 && miss[2] < 25000);
        is("general kills mostly snapped (" + gen[1] + ")", gen[1] > 23000 && gen[1] < 25000);
        is("one variant: always 0", ModScars.variantFor(ModScars.MISSILE, 1) == 0);
        int hk = 0;
        for (int i = 0; i < 20000; i++) if (ModScars.variantFor(ModScars.AUTO, 2) == 0) hk++;
        is("destroyer general kill: husk about half (" + hk + ")", hk > 9000 && hk < 11000);

        // ---- families: faction guns and reskins, atlas cells
        is("7 faction families", ModScars.FACTION_FAMILY.length == 7 && ModScars.FACTION_FAMILY[0] == ModScars.RAIL && ModScars.FACTION_FAMILY[4] == ModScars.ARTY);
        is("reskins flak/lance/spines", ModScars.RESKIN_FAMILY[0] == ModScars.FLAK && ModScars.RESKIN_FAMILY[1] == ModScars.LANCE && ModScars.RESKIN_FAMILY[2] == ModScars.SPINES);
        is("mod families share the scar order", ModScars.RAIL == ModWeapons.RAIL && ModScars.ARC == ModWeapons.ARC && ModScars.BLAST == ModWeapons.BLAST);
        is("33 cells fit the 8 x 8 atlas", ModScars.NFAM * 3 <= 64);
        is("caps within the mark ring", ModScars.CAP[1][3] <= ModScars.MAXM && ModScars.CAP[0][3] <= ModScars.CAP[1][3]);

        // ---- hand-drawn variant data (Albatros, scripts/wreck_pack.py)
        ModWreckData.Hull h = ModWreckData.HULLS.get("albatros");
        is("albatros has 3 variants", h != null && h.variants.length == 3);
        if (h != null) {
            // r3 (owner 2026-12-01 no straight cuts): v1 "gutted" is one piece for a cruiser
            is("pieces 1, 2, 3", h.variants[0].length == 1 && h.variants[1].length == 2 && h.variants[2].length == 3);
            boolean order = true, boxes = true, masks = true;
            for (ModWreckData.Piece[] v : h.variants) {
                for (int i = 0; i < v.length; i++) {
                    ModWreckData.Piece p = v[i];
                    if (i > 0) order &= (v[i - 1].canvas[1] + v[i - 1].canvas[3]) < (p.canvas[1] + p.canvas[3]);
                    boxes &= p.canvas[0] >= 0 && p.canvas[2] <= 1 && p.canvas[0] < p.canvas[2] && p.atlas[0] >= 0 && p.atlas[3] <= 1 && p.atlas[1] < p.atlas[3];
                    int solid = 0;
                    for (int y = 0; y < 16; y++) for (int x = 0; x < 16; x++) if (p.solid((x + 0.5f) / 16, (y + 0.5f) / 16)) solid++;
                    masks &= solid > 10 && solid < 256;
                    masks &= !p.solid(-0.01f, 0.5f) && !p.solid(0.5f, 1.01f);
                    // atlas box and canvas box keep the same pixel aspect (no stretching): atlas is 1024 wide, canvas 1024
                    float cw = p.canvas[2] - p.canvas[0], aw = p.atlas[2] - p.atlas[0];
                    boxes &= Math.abs(cw - aw) < 0.002f;
                }
            }
            is("pieces run bow to stern", order);
            is("boxes inside the canvas and atlas", boxes);
            is("solid masks: part of each box, nothing outside", masks);
        }

        // every packed hull: boxes inside canvas and atlas, no atlas overlap, masks hit their pieces, no stretching
        boolean allOk = true; String why = "";
        for (java.util.Map.Entry<String, ModWreckData.Hull> en : ModWreckData.HULLS.entrySet()) {
            for (ModWreckData.Piece[] v : en.getValue().variants) {
                for (int i = 0; i < v.length; i++) {
                    float[] cv = v[i].canvas, at = v[i].atlas;
                    boolean ok = cv[0] >= 0 && cv[1] >= 0 && cv[2] <= 1 && cv[3] <= 1 && cv[0] < cv[2] && cv[1] < cv[3]
                        && at[0] >= 0 && at[1] >= 0 && at[2] <= 1 && at[3] <= 1 && Math.abs((cv[2] - cv[0]) - (at[2] - at[0])) < 0.002f
                        && v[i].solid(0.5f, 0.5f) | v[i].solid(0.3f, 0.5f) | v[i].solid(0.7f, 0.5f) | v[i].solid(0.5f, 0.3f) | v[i].solid(0.5f, 0.7f);
                    for (int j = i + 1; j < v.length; j++) {
                        float[] b = v[j].atlas;
                        if (at[0] < b[2] && b[0] < at[2] && at[1] < b[3] && b[1] < at[3]) ok = false;
                    }
                    if (!ok) { allOk = false; why = en.getKey(); }
                }
            }
        }
        is("all " + ModWreckData.HULLS.size() + " hulls: boxes, no atlas overlap, masks " + why, allOk);
        is("refit stages use the base hull's wrecks", "monolith".equals(ModWreck.wreckArt("monolith_stage4")) && "albatros".equals(ModWreck.wreckArt("albatros")) && ModWreck.wreckArt(null) == null);
        is("police flagships use their source's wrecks", "cap_varn".equals(ModWreck.wreckArt("pol_cap_varn")) && "cap_varn".equals(ModWreck.wreckArt("pol_cap_varn[2]")));
        ModWreckData.Hull mo = ModWreckData.HULLS.get("monolith");
        is("monolith: pieces 2, 3, 4 + debris", mo != null && mo.variants.length == 3 && mo.variants[0].length == 2 && mo.variants[1].length == 3 && mo.variants[2].length == 4 && mo.debris);
        // capitals (Nebula Moth + the 7 faction flagships): pieces 2, 4, 5 + debris (PASTE.txt Titan/Capital row)
        boolean caps = true;
        for (String k : new String[] {"moth", "cap_spartan", "cap_reaver", "cap_kretari", "cap_varn", "cap_ironclad", "cap_helion", "cap_warden"}) {
            ModWreckData.Hull ch = ModWreckData.HULLS.get(k);
            if (ch == null || ch.variants.length != 3 || ch.variants[0].length != 2 || ch.variants[1].length != 4 || ch.variants[2].length != 5 || !ch.debris) { caps = false; System.out.println("  capital " + k + " wrong"); }
        }
        is("capitals: pieces 2, 4, 5 + debris", caps);

        System.out.println(bad == 0 ? "VSCAR VALUES-OK" : "VSCAR FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
