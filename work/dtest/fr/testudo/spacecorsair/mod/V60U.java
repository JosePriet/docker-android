package fr.testudo.spacecorsair.mod;

import java.io.*;
import java.security.*;
import java.util.*;
import java.util.zip.*;

/**
 * v45 in-game updates JVM checks: manifest signature + parse, pack validation (zip safety, ids, build, api),
 * pack layering (overlay, remove, re-add, merged layers, chain key), and the .scp delta made by
 * tools/updates/scp_make.py applied by ModUpdate.applyPatch (good, tampered, wrong base). Ends with V60U VALUES-OK.
 * Run from work/dtest with the repo root two levels up (the Python tool is called from there).
 */
public class V60U {
    static int bad = 0;
    static boolean isSorted(String[] a) { for (int i = 1; i < a.length; i++) if (a[i - 1].compareTo(a[i]) >= 0) return false; return a.length > 0; }
    static boolean rows6(String[][] t) { for (String[] r : t) if (r.length != 6) return false; return true; }
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok V60U " : "FAIL V60U ") + n); }

    static File zip(File f, String[][] entries) throws IOException {
        ZipOutputStream z = new ZipOutputStream(new FileOutputStream(f));
        for (String[] e : entries) { z.putNextEntry(new ZipEntry(e[0])); z.write(e[1].getBytes("UTF-8")); z.closeEntry(); }
        z.close();
        return f;
    }

    static String read(InputStream in) throws IOException {
        ByteArrayOutputStream b = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        for (int n; (n = in.read(buf)) > 0; ) b.write(buf, 0, n);
        in.close();
        return new String(b.toByteArray(), "UTF-8");
    }

    public static void main(String[] a) throws Exception {
        ModV35.CODE3D.clear();   // 3D test build: check the normal refit-form rules
        File tmp = new File(System.getProperty("java.io.tmpdir"), "v60u-" + System.nanoTime());
        tmp.mkdirs();

        plans(tmp);

        // ---- signature
        KeyPairGenerator g = KeyPairGenerator.getInstance("EC");
        g.initialize(new java.security.spec.ECGenParameterSpec("secp256r1"));
        KeyPair kp = g.generateKeyPair();
        String pub = Base64.getEncoder().encodeToString(kp.getPublic().getEncoded());
        String text = "sc-manifest=1\nseq=7\napk.version=v46\napk.build=53\napk.sha256=AB\napk.size=10\napk.url=https://x/y.apk\n"
            + "patch=CD|https://x/p.scp|EF|5\npack=52|1|content-52-1|https://x/1.zip|aa|3|Art|Arte\npack=52|1|content-52-2|https://x/2.zip|bb|4|Fix|Arreglo\n"
            + "pack=53|1|content-53-1|https://x/3.zip|cc|4||\npack=52|2|content-52-x|https://x/4.zip|dd|4||\npack=52|1|bad id!|u|ee|1||\nrevoked=content-52-2\n";
        Signature s = Signature.getInstance("SHA256withECDSA");
        s.initSign(kp.getPrivate()); s.update(text.getBytes("UTF-8"));
        byte[] sig = s.sign();
        is("signed manifest verifies", ModUpdate.verify(text.getBytes("UTF-8"), sig, pub));
        byte[] t2 = text.replace("seq=7", "seq=8").getBytes("UTF-8");
        is("changed manifest is refused", !ModUpdate.verify(t2, sig, pub));
        KeyPair other = g.generateKeyPair();
        is("other key is refused", !ModUpdate.verify(text.getBytes("UTF-8"), sig, Base64.getEncoder().encodeToString(other.getPublic().getEncoded())));
        is("garbage signature is refused", !ModUpdate.verify(text.getBytes("UTF-8"), new byte[] {1, 2, 3}, pub));
        is("game key constant parses", ModUpdate.b64(ModUpdate.PUB).length == 91);

        // ---- parse
        ModUpdate.Manifest m = ModUpdate.parse(text);
        is("manifest parsed", m != null && m.seq == 7 && m.apkBuild == 53 && "ab".equals(m.apkSha) && m.patches.size() == 1 && "cd".equals(m.patches.get(0).from));
        is("bad pack id dropped", m.packs.size() == 4);
        List<ModUpdate.Pack> ch = ModUpdate.chainFor(m, 52);
        is("chain for build 52 = content-52-1 only (52-2 revoked, api 2 and build 53 skipped)", ch.size() == 1 && ch.get(0).id.equals("content-52-1") && ch.get(0).es.equals("Arte"));
        is("no header = not a manifest", ModUpdate.parse("seq=1\n") == null);

        // ---- validate
        File good = zip(new File(tmp, "g.zip"), new String[][] {{"pack.txt", "id=content-52-1\nbuild=52\napi=1\n"}, {"modart/a.webp", "A1"}, {"lang/es.json", "{\"Hi\":\"Hola\"}"}});
        is("good pack accepted", ModContent.validate(good, "content-52-1", 52, 1) == null);
        is("wrong id refused", ModContent.validate(good, "content-52-9", 52, 1) != null);
        is("wrong build refused", ModContent.validate(good, "content-52-1", 53, 1) != null);
        is("wrong api refused", ModContent.validate(good, "content-52-1", 52, 2) != null);
        // ---- asset packs (build=0, owner 2026-11-30: art over the 90 MB APK limit is downloaded)
        ModUpdate.Manifest am = ModUpdate.parse("sc-manifest=1\nseq=1\npack=0|1|wrecks-1|https://x/w.zip|aa|3|Wrecks|Restos\npack=53|1|content-53-1|https://x/3.zip|cc|4||\n");
        is("asset pack joins every build's chain", ModUpdate.chainFor(am, 52).size() == 1 && ModUpdate.chainFor(am, 53).size() == 2 && ModUpdate.chainFor(am, 53).get(0).id.equals("wrecks-1"));
        File ap = zip(new File(tmp, "a.zip"), new String[][] {{"pack.txt", "id=wrecks-1\nbuild=0\napi=1\n"}, {"modart/wreck_x_v1.webp", "W"}});
        is("asset pack accepted on any build", ModContent.validate(ap, "wrecks-1", 52, 1) == null && ModContent.validate(ap, "wrecks-1", 60, 1) == null);
        File apl = zip(new File(tmp, "al.zip"), new String[][] {{"pack.txt", "id=wrecks-1\nbuild=0\napi=1\n"}, {"lang/es.json", "{}"}});
        is("asset pack with text refused", ModContent.validate(apl, "wrecks-1", 52, 1) != null);
        File apr = zip(new File(tmp, "ar.zip"), new String[][] {{"pack.txt", "id=wrecks-1\nbuild=0\napi=1\nremove=modart/hornet\n"}, {"modart/wreck_x_v1.webp", "W"}});
        is("asset pack that removes art refused", ModContent.validate(apr, "wrecks-1", 52, 1) != null);
        String[][] info = {{"pack.txt", "id=p\nbuild=52\napi=1\n"}};
        String[] evil = {"../x.webp", "/abs/modart/a.webp", "modart/../../a.webp", "classes.dex", "modart/x.dex", "lib/a.so", "modart/a.jar", "res/raw/a.ogg", "modart\\a.webp"};
        for (String e : evil) {
            File f = zip(new File(tmp, "e.zip"), new String[][] {info[0], {e, "x"}});
            is("refused entry " + e, ModContent.validate(f, "p", 52, 1) != null);
        }
        is("no pack.txt refused", ModContent.validate(zip(new File(tmp, "n.zip"), new String[][] {{"modart/a.webp", "x"}}), "p", 52, 1) != null);
        File junk = new File(tmp, "j.zip"); FileOutputStream jo = new FileOutputStream(junk); jo.write("not a zip".getBytes()); jo.close();
        is("not a zip refused", ModContent.validate(junk, "p", 52, 1) != null);

        // ---- layering
        File d = new File(tmp, "content"); new File(d, "packs").mkdirs();
        zip(new File(d, "packs/content-52-1.zip"), new String[][] {{"pack.txt", "id=content-52-1\nbuild=52\napi=1\n"},
            {"modart/a.webp", "A1"}, {"modart/b.png", "B1"}, {"modsfx/s.ogg", "S1"}, {"lang/es.json", "{\"Hi\":\"Hola\",\"Bye\":\"Adios\"}"}});
        zip(new File(d, "packs/content-52-2.zip"), new String[][] {{"pack.txt", "id=content-52-2\nbuild=52\napi=1\nremove=modart/b\nremove=modart/apkonly\nremove=../evil\n"},
            {"modart/a.webp", "A2"}, {"modart/c.webp", "C2"}, {"lang/es.json", "{\"Bye\":\"Chao\"}"}});
        List<String[]> chain = new ArrayList<String[]>();
        chain.add(new String[] {"content-52-1", "1111111111111111aaaa"}); chain.add(new String[] {"content-52-2", "2222222222222222bbbb"});
        ModContent.writeChain(new File(d, "active.txt"), chain);
        ModContent.testReset(d);
        ModContent.testLoad();
        is("later pack wins", "A2".equals(read(ModContent.open(null, "modart/a.webp"))));
        is("removed name hidden", ModContent.open(null, "modart/b.png") == null && ModContent.removed(null, "modart/b") && ModContent.removed(null, "modart/apkonly"));
        is("unsafe remove ignored", !ModContent.removed(null, "../evil"));
        is("new name added", ModContent.names(null, "modart/").containsAll(Arrays.asList("a", "c")) && !ModContent.names(null, "modart/").contains("b"));
        is("removedNames lists b and apkonly", ModContent.removedNames(null, "modart/").equals(new HashSet<String>(Arrays.asList("b", "apkonly"))));
        is("older-only file kept", "S1".equals(read(ModContent.open(null, "modsfx/s.ogg"))));
        List<InputStream> ls = ModContent.layers(null, "lang/es.json");
        Map<String, String> dict = new HashMap<String, String>();
        for (InputStream in : ls) ModLang.parseFlat(read(in), dict);
        is("lang layers merge oldest first", ls.size() == 2 && "Hola".equals(dict.get("Hi")) && "Chao".equals(dict.get("Bye")));
        is("chain key", "content-52-1:1111111111111111,content-52-2:2222222222222222".equals(ModContent.chainKey(null)));
        is("label = newest pack", "content-52-2".equals(ModContent.label(null)));
        // re-add after remove in a third pack
        zip(new File(d, "packs/content-52-3.zip"), new String[][] {{"pack.txt", "id=content-52-3\nbuild=52\napi=1\n"}, {"modart/b.webp", "B3"}});
        chain.add(new String[] {"content-52-3", "3333333333333333cccc"});
        ModContent.writeChain(new File(d, "active.txt"), chain);
        ModContent.testReset(d); ModContent.testLoad();
        is("re-added name comes back", "B3".equals(read(ModContent.open(null, "modart/b.webp"))) && !ModContent.removed(null, "modart/b"));
        // setChain keeps previous, deletes unused packs; undo swaps
        new FileOutputStream(new File(d, "packs/stale.zip")).close();
        List<String[]> one = new ArrayList<String[]>(); one.add(chain.get(0));
        ModContent.testReset(d);
        ModContent.setChain(null, one);
        is("setChain: previous kept, stale deleted", ModContent.readChain(new File(d, "previous.txt")).size() == 3 && !new File(d, "packs/stale.zip").exists() && new File(d, "packs/content-52-3.zip").exists());
        is("undo restores previous", ModContent.undo(null) && ModContent.readChain(new File(d, "active.txt")).size() == 3);
        ModContent.testReset(null);

        // ---- phase 2: music/ + data/ folders, ModTune, ModTables, storage prune
        File g2 = zip(new File(tmp, "g2.zip"), new String[][] {{"pack.txt", "id=content-53-1\nbuild=53\napi=1\n"}, {"music/loop_space1.ogg", "M"}, {"data/tune.txt", "chain.cap=2"}, {"lang/en.json", "{}"}});
        is("music/ and data/ accepted", ModContent.validate(g2, "content-53-1", 53, 1) == null);
        is("data/x.dex refused", ModContent.validate(zip(new File(tmp, "e2.zip"), new String[][] {info[0], {"data/x.dex", "x"}}), "p", 52, 1) != null);
        is("ModTune default before any pack", ModTune.f("chain.cap", 1.5f, 1f, 3f) == 1.5f);
        File d2 = new File(tmp, "content2"); new File(d2, "packs").mkdirs();
        zip(new File(d2, "packs/content-53-1.zip"), new String[][] {{"pack.txt", "id=content-53-1\nbuild=53\napi=1\n"},
            {"data/tune.txt", "# test\nchain.cap=2.0\nchain.step=9\nevents.first_s=abc\n=3\npolice.dmg_bonus=NaN\n"},
            {"data/text.json", "{\"ModFactionData.COMMANDER_LINE.1\":\"Pack line\",\"ModFactionData.KEYS.0\":\"x\",\"ModV30Data.SITE_COUNTS.0.0\":\"7\",\"ModV30Data.BOSS_EN.99.0\":\"x\"}"}});
        zip(new File(d2, "packs/content-53-2.zip"), new String[][] {{"pack.txt", "id=content-53-2\nbuild=53\napi=1\n"}, {"data/tune.txt", "chain.cap=2.5\n"}});
        List<String[]> c2 = new ArrayList<String[]>();
        c2.add(new String[] {"content-53-1", "4444444444444444"}); c2.add(new String[] {"content-53-2", "5555555555555555"});
        ModContent.writeChain(new File(d2, "active.txt"), c2);
        ModContent.testReset(d2); ModContent.testLoad();
        ModTune.testSet(null);
        is("tune: later pack wins", ModTune.f("chain.cap", 1.5f, 1f, 3f) == 2.5f);
        is("tune: out of range clamped", ModTune.f("chain.step", 0.1f, 0f, 1f) == 1f);
        is("tune: bad number = default", ModTune.f("events.first_s", 90f, 10f, 1800f) == 90f);
        is("tune: NaN ignored", ModTune.f("police.dmg_bonus", 1.25f, 0.5f, 5f) == 1.25f);
        is("tune: missing key = default", ModTune.f("ccef.speed", 1.35f, 0.5f, 3f) == 1.35f);
        is("tune: int rounds", ModTune.i("chain.cap", 1, 1, 3) == 3);
        is("tune: wired chain rule reads it", Math.abs(ModChain.factor(30) - 2.5f) < 1e-4 && Math.abs(ModChain.factor(2) - 2.0f) < 1e-4);
        String line0 = ModFactionData.COMMANDER_LINE[1], key0 = ModFactionData.KEYS[0];
        int count0 = ModV30Data.SITE_COUNTS[0][0];
        ModTables.apply();
        is("tables: string element replaced", "Pack line".equals(ModFactionData.COMMANDER_LINE[1]));
        is("tables: locked field kept", key0.equals(ModFactionData.KEYS[0]));
        is("tables: int element replaced", ModV30Data.SITE_COUNTS[0][0] == 7);
        is("tables: out of range refused", ModTables.set("ModV30Data.BOSS_EN.99.0", "x") != null);
        is("tables: wrong type refused", ModTables.set("ModV30Data.SITE_COUNTS.0.0", "abc") != null);
        is("tables: class not allowed", ModTables.set("ModContent.FOLDERS.0", "x") != null && "modart/".equals(ModContent.FOLDERS[0]));
        is("tables: not an element", ModTables.set("ModV30Data.BOSS_EN.0", "x") != null);
        is("tables: bad key", ModTables.set("ModV30Data.BOSS_EN", "x") != null && ModTables.set("ModV30Data.BOSS_EN.-1.0", "x") != null);
        Object m0 = ModFactionData.MISSIONS[0][0], m1 = ModFactionData.MISSIONS[0][1], m2 = ModFactionData.MISSIONS[0][2];
        is("tables: mission title (prose) replaced", ModTables.set("ModFactionData.MISSIONS.0.2", "New Title") == null && "New Title".equals(ModFactionData.MISSIONS[0][2]));
        is("tables: mission faction key locked", ModTables.set("ModFactionData.MISSIONS.0.0", "reaver") != null && m0.equals(ModFactionData.MISSIONS[0][0]));
        is("tables: number inside a mission row locked", ModTables.set("ModFactionData.MISSIONS.0.1", "9") != null && m1.equals(ModFactionData.MISSIONS[0][1]));
        is("tables: secret weapon table locked", ModTables.set("ModRepData.SECRET_WEAPON.0.2", "x y") != null);
        ModFactionData.COMMANDER_LINE[1] = line0; ModV30Data.SITE_COUNTS[0][0] = count0; ModFactionData.MISSIONS[0][2] = m2;
        ModTune.testSet(null);
        ModContent.testReset(null);
        ModTune.testSet(null);
        is("tune: not ready = default again", ModTune.f("chain.cap", 1.5f, 1f, 3f) == 1.5f);
        // prune: build 53 installed
        File d3 = new File(tmp, "content3"); new File(d3, "packs").mkdirs(); new File(d3, "apk").mkdirs();
        long now = System.currentTimeMillis();
        zip(new File(d3, "packs/content-52-1.zip"), new String[][] {{"pack.txt", "id=content-52-1\nbuild=52\napi=1\n"}});
        zip(new File(d3, "packs/content-53-1.zip"), new String[][] {{"pack.txt", "id=content-53-1\nbuild=53\napi=1\n"}});
        zip(new File(d3, "packs/stages-1.zip"), new String[][] {{"pack.txt", "id=stages-1\nbuild=0\napi=1\n"}});   // asset pack (APK size rule)
        File oldPart = new File(d3, "packs/content-53-2.zip.part"); new FileOutputStream(oldPart).close(); oldPart.setLastModified(now - 8L * 86400000);
        File newPart = new File(d3, "packs/content-53-3.zip.part"); new FileOutputStream(newPart).close();
        File napk = new File(d3, "apk/new.apk"); new FileOutputStream(napk).close();
        ModContent.writeText(new File(d3, "apk/build.txt"), "54\n");
        List<String[]> old52 = new ArrayList<String[]>(); old52.add(new String[] {"content-52-1", "6666666666666666"});
        List<String[]> new53 = new ArrayList<String[]>(); new53.add(new String[] {"content-53-1", "7777777777777777"}); new53.add(new String[] {"stages-1", "8888888888888888"});
        ModContent.writeChain(new File(d3, "active.txt"), new53);
        ModContent.writeChain(new File(d3, "previous.txt"), old52);
        ModContent.prune(d3, 53, now);
        is("prune: other-build pack deleted, own kept", !new File(d3, "packs/content-52-1.zip").exists() && new File(d3, "packs/content-53-1.zip").exists());
        is("prune: chain using it cleared, active kept", ModContent.readChain(new File(d3, "previous.txt")).isEmpty() && ModContent.readChain(new File(d3, "active.txt")).size() == 2);
        is("prune: old .part deleted, fresh kept", !oldPart.exists() && newPart.exists());
        is("prune: pending game update kept (build 54 not installed)", napk.exists());
        ModContent.prune(d3, 54, now);
        is("prune: game update file deleted once build 54 runs", !napk.exists() && !new File(d3, "apk/build.txt").exists());
        is("prune: after the update, build-53 packs and their chain go", !new File(d3, "packs/content-53-1.zip").exists() && ModContent.readChain(new File(d3, "active.txt")).size() == 1);
        is("prune: asset pack (build 0) kept on every build, still active after the update", new File(d3, "packs/stages-1.zip").exists()
            && "stages-1".equals(ModContent.readChain(new File(d3, "active.txt")).get(0)[0]));
        File napk2 = new File(d3, "apk/new.apk"); new FileOutputStream(napk2).close(); napk2.setLastModified(now - 8L * 86400000);
        ModContent.prune(d3, -1, now);
        is("prune: unknown build, week-old update file deleted", !napk2.exists());

        // ---- .scp delta (Python maker -> Java applier)
        File oldA = zip(new File(tmp, "old.apk"), new String[][] {{"classes.dex", "DEX-OLD-" + big('a')}, {"assets/modart/x.webp", big('x')}, {"assets/modart/gone.webp", "G"}, {"res/raw/m.ogg", big('m')}});
        File newA = zip(new File(tmp, "new.apk"), new String[][] {{"classes.dex", "DEX-NEW-" + big('b')}, {"assets/modart/x.webp", big('x')}, {"assets/modart/new.webp", "N"}, {"res/raw/m.ogg", big('m')}});
        File patch = new File(tmp, "p.scp");
        Process p = new ProcessBuilder("python3", "-I", "../../tools/updates/scp_make.py", oldA.getPath(), newA.getPath(), patch.getPath()).redirectErrorStream(true).start();
        String po = read(p.getInputStream());
        is("scp_make ran (" + po.trim() + ")", p.waitFor() == 0 && patch.isFile());
        File out = new File(tmp, "rebuilt.apk");
        boolean okApply;
        try { ModUpdate.applyPatch(oldA, new FileInputStream(patch), out); okApply = ModContent.sha256(out).equals(ModContent.sha256(newA)); } catch (Exception e) { okApply = false; System.out.println(e); }
        is("patch rebuilds the new file byte for byte", okApply);
        is("patch is smaller than the new file", patch.length() < newA.length());
        boolean refused;
        out.delete();
        try { ModUpdate.applyPatch(newA, new FileInputStream(patch), out); refused = false; } catch (Exception e) { refused = !out.exists(); }
        is("patch on the wrong base is refused, no output", refused);
        byte[] pb = readAll(patch);
        pb[pb.length - 20] ^= 0x55;
        File bad2 = new File(tmp, "bad.scp"); FileOutputStream bo2 = new FileOutputStream(bad2); bo2.write(pb); bo2.close();
        try { ModUpdate.applyPatch(oldA, new FileInputStream(bad2), out); refused = false; } catch (Exception e) { refused = !out.exists(); }
        is("tampered patch is refused, no output", refused);
        byte[] tr = Arrays.copyOf(readAll(patch), 80);
        File bad3 = new File(tmp, "trunc.scp"); FileOutputStream bo3 = new FileOutputStream(bad3); bo3.write(tr); bo3.close();
        try { ModUpdate.applyPatch(oldA, new FileInputStream(bad3), out); refused = false; } catch (Exception e) { refused = !out.exists(); }
        is("truncated patch is refused, no output", refused);

        // APK size rule (2026-12-01): stage art comes from the stages pack; the police-art cache name follows the source
        java.util.Set<String> base = new java.util.HashSet<String>(Arrays.asList("hornet", "hornet_glow_l"));
        java.util.Set<String> withPack = new java.util.HashSet<String>(base);
        withPack.addAll(Arrays.asList("hornet_stage5", "hornet_stage5_glow_l"));
        final Map<String, byte[]> bytes = new HashMap<String, byte[]>();
        for (String n : withPack) bytes.put(n, n.getBytes("UTF-8"));
        ModArt.Source files = new ModArt.Source() {
            public InputStream read(String n) { return new ByteArrayInputStream(bytes.get(n)); }
        };
        String old = ModArt.genFile("pol_hornet", withPack, files);
        String glow = ModArt.genFile("pol_hornet_glow_l", withPack, files);
        is("police hull and glow use the selected source", old != null && glow != null
                && !old.equals(ModArt.genFile("pol_hornet", base, files))
                && "hornet_stage5_glow_l".equals(ModPoliceGen.sourceOf("pol_hornet_glow_l", withPack)));
        is("unknown listing bypasses cache", ModArt.genFile("pol_hornet", null, files) == null);
        File cached = new File(tmp, old);
        cached.createNewFile();
        bytes.put("hornet_stage5", "replacement".getBytes("UTF-8"));
        String fresh = ModArt.genFile("pol_hornet", withPack, files);
        is("replacing s5 misses the retained disk cache", cached.isFile() && !new File(tmp, fresh).exists()
                && fresh.equals(ModArt.genFile("pol_hornet", withPack, files)));
        bytes.put("hornet_stage5_glow_l", new byte[] {1, 2});
        is("replacing a mask invalidates its own entry", !glow.equals(ModArt.genFile("pol_hornet_glow_l", withPack, files)));
        String[] apkArt = new File("../modart").list();
        int stageInApk = 0;
        if (apkArt != null) for (String n : apkArt) if (n.matches(".*_stage[0-9].*")) stageInApk++;
        is("no refit-stage art in the APK folder (" + stageInApk + ")", apkArt != null && stageInApk == 0);
        String[] packArt = new File("../packart_stages/modart").list();
        is("stages pack folder holds the stage art", packArt != null && packArt.length > 100);

        forms(packArt);
        // review p3-lore: refit-bay stage history table
        is("lore: sorted for binary search", isSorted(ModStageLore.ART));
        is("lore: one EN and one ES row per hull, six forms each", ModStageLore.EN.length == ModStageLore.ART.length && ModStageLore.ES.length == ModStageLore.ART.length && rows6(ModStageLore.EN) && rows6(ModStageLore.ES));
        is("lore: albatros form 0 EN", ModStageLore.line("albatros", 0, false).startsWith("A forked prow"));
        is("lore: albatros form 0 ES", ModStageLore.line("albatros", 0, true).startsWith("Una proa"));
        is("lore: Resolute blank forms give no line", ModStageLore.line("secret_spartan", 2, false).length() == 0 && ModStageLore.line("secret_spartan", 5, false).length() > 0);
        is("lore: unknown hull / bad form give no line", ModStageLore.line("no_such", 1, false).length() == 0 && ModStageLore.line("albatros", 6, false).length() == 0 && ModStageLore.line(null, 0, true).length() == 0);
        is("lore: has", ModStageLore.has("albatros") && !ModStageLore.has("no_such") && !ModStageLore.has(null));
        System.out.println(bad == 0 ? "V60U VALUES-OK" : "V60U FAILED " + bad);
        if (bad != 0) System.exit(1);
    }

    // Each listing represents a separate process launch. Seed only the Android texture availability cache.
    static Map cache(String key) throws Exception {
        java.lang.reflect.Field f = ModV35.class.getDeclaredField(key);
        f.setAccessible(true);
        return (Map) f.get(null);
    }

    @SuppressWarnings("unchecked")
    static void forms(String[] names) throws Exception {
        String[] hulls = {"crimson_throne", "comet", "raptor", "albatros", "monolith"};
        String[] full = {"011145", "012345", "011335", "012344", "012345"};
        java.lang.reflect.Method masks = ModLive.class.getDeclaredMethod("names", String.class);
        masks.setAccessible(true);
        java.lang.reflect.Field listing = ModArt.class.getDeclaredField("assetNames");
        listing.setAccessible(true);
        Set<String> all = new HashSet<String>();
        for (String n : names) all.add(n.substring(0, n.lastIndexOf('.')));
        Map<String, Boolean> art = cache("ART");
        for (int subset = 0; subset < 32; ++subset) {
            art.clear();
            cache("FORMS").clear();
            cache("RESOLVED").clear();
            Set<String> installed = new HashSet<String>();
            for (String name : all) {
                int i = name.indexOf("_stage");
                if (i >= 0 && (subset & (1 << (name.charAt(i + 6) - '1'))) != 0) installed.add(name);
            }
            listing.set(null, installed);
            for (String base : new String[] {"crimson_throne","comet","raptor","albatros","monolith","mantis","hornet","verdant"}) {
                art.put("enemy_" + base, false);
                for (int i = 1; i <= 5; i++) {
                    String key = base + "_stage" + i;
                    art.put("enemy_" + key, false);
                    for (String suffix : new String[] {"","_hull","_dhull","_wingL","_wingR","_wFL","_wFR","_wRL","_wRR","_d2","_d3"})
                        art.put(key + suffix, installed.contains(key + suffix));
                }
            }
            for (int h = 0; h < hulls.length; h++) {
                String base = hulls[h], row = "";
                ModShips.Hull hull = new ModShips.Hull(base,base,0,0,"",base,1,1,1,null,"","");
                int expected = 0;
                for (int s = 0; s <= 5; ++s) {
                    if (installed.contains(base + "_stage" + s)) expected = s;
                    String key = expected == 0 ? base : base + "_stage" + expected;
                    String flight = ModV35.flightArt(base, s);
                    String sprite = expected == 0 ? null : key.equals("monolith_stage4") ? key + "_hull" : key;
                    int next = 0;
                    for (int i = s + 1; i <= 5; ++i) if (installed.contains(base + "_stage" + i)) { next = i; break; }
                    if (!key.equals(ModV35.stageArt(hull, s)) || !Objects.equals(sprite, flight)
                            || !Objects.equals(expected == 0 ? null : key, ModV35.enemyArt(base, s))
                            || ModV35.form(base, s) != expected || ModV35.nextForm(base, s) != next
                            || ModV35.stage(2 * s) != s)
                        throw new AssertionError("form " + base + " subset=" + subset + " stage=" + s + " " + flight);
                    if (flight != null && !((String[]) masks.invoke(null, flight))[0].equals(sprite + "_glow_l"))
                        throw new AssertionError("mask " + flight);
                    if (h == 0 && ModParts.parts(flight == null ? base : flight) != ModParts.parts(key))
                        throw new AssertionError("moving parts " + key);
                    row += expected;
                }
                if (subset == 0 || subset == 15 || subset == 31) System.out.println("forms " + subset + " " + base + " " + row);
                if (subset == 31 && !row.equals(full[h])) throw new AssertionError(base + " " + row);
            }
        }
        is("split ships", "mantis_stage5_dhull".equals(ModV35.flightArt("mantis", 5))
                && "hornet_stage5_hull".equals(ModV35.flightArt("hornet", 5))
                && "verdant_stage5_hull".equals(ModV35.flightArt("verdant", 5)));
        art.put("enemy_raptor_stage3", true);
        cache("RESOLVED").clear();
        is("enemy overrides persist over gaps", "enemy_raptor_stage3".equals(ModV35.enemyArt("raptor", 4))
                && "raptor_stage5".equals(ModV35.enemyArt("raptor", 5)));
        is("all 32 subsets x 5 hulls x 6 stages", true);
    }

    static void plans(File tmp) throws Exception {
        File root = new File(tmp, "plan"), dir = new File(root, "apk"), packs = new File(root, "packs");
        dir.mkdirs(); packs.mkdirs();
        File base = new File(root, "installed"), apk = new File(dir, "new.apk"), delta = new File(dir, "update.scp");
        byte[] v45 = {4, 5}, v46 = {4, 6}, target = {4, 7, 0, 1, 2, 3, 4};
        java.nio.file.Files.write(apk.toPath(), target);
        String hash = ModContent.sha256(apk);
        apk.delete();
        java.nio.file.Files.write(base.toPath(), v45);
        String a = ModContent.sha256(base);
        java.nio.file.Files.write(base.toPath(), v46);
        String b = ModContent.sha256(base);
        ModUpdate.Manifest m = ModUpdate.parse("sc-manifest=1\napk.build=54\napk.url=full\napk.size=7\napk.sha256=" + hash
            + "\npatch=" + a + "|from45|aa|5\npatch=" + b + "|from46|bb|3\n");
        ModUpdate.Plan plan = new ModUpdate.Plan(root, base, 53, m, false);
        is("v46 matching patch, staging and installer", plan.bytes == 3 && plan.patch.url.equals("from46") && plan.space == ModUpdate.MARGIN + 14);
        java.nio.file.Files.write(base.toPath(), v45);
        plan = new ModUpdate.Plan(root, base, 52, m, false);
        is("v45 larger matching patch", plan.bytes == 5 && plan.patch.url.equals("from45"));
        java.nio.file.Files.write(ModUpdate.partial(delta, "aa").toPath(), new byte[2]);
        is("cancelled patch resumes", new ModUpdate.Plan(root, base, 52, m, false).bytes == 3);
        is("another patch cannot inherit the partial", ModUpdate.remaining(delta, 5, "bb") == 5);
        java.nio.file.Files.write(delta.toPath(), new byte[5]);
        m.patches.get(0).sha = ModContent.sha256(delta);
        is("verified complete patch", new ModUpdate.Plan(root, base, 52, m, false).bytes == 0);
        java.nio.file.Files.write(base.toPath(), new byte[]{1, 2});
        plan = new ModUpdate.Plan(root, base, 52, m, false);
        is("unmatched base quotes full APK", plan.patch == null && plan.bytes == 7);
        java.nio.file.Files.write(ModUpdate.partial(apk, hash).toPath(), new byte[3]);
        is("cancelled APK resumes", new ModUpdate.Plan(root, base, 52, m, false).bytes == 4);
        java.nio.file.Files.write(ModUpdate.partial(apk, hash).toPath(), target);
        java.nio.file.Files.write(base.toPath(), v45);
        plan = new ModUpdate.Plan(root, base, 52, m, false);
        is("complete part wins over patch", plan.bytes == 0 && plan.patch == null);
        ModUpdate.download("unused", apk, 7, hash, null);
        plan = new ModUpdate.Plan(root, base, 52, m, false);
        is("completed APK only needs installer space", plan.bytes == 0 && plan.space == ModUpdate.MARGIN + 7);
        is("external browser still needs full APK", new ModUpdate.Plan(root, base, 52, m, true).bytes == 7);

        File f = zip(new File(packs, "fixture.zip"), new String[][]{
            {"pack.txt", "id=fixture\nbuild=52\napi=1\n"}, {"modart/a.webp", "original"}});
        byte[] good = readAll(f);
        String sha = ModContent.sha256(f);
        ModContent.testReset(root);
        ModContent.setChain(null, Collections.singletonList(new String[]{"fixture", sha}));
        com.sun.net.httpserver.HttpServer server = com.sun.net.httpserver.HttpServer.create(
            new java.net.InetSocketAddress(java.net.InetAddress.getLoopbackAddress(), 0), 0);
        java.util.concurrent.atomic.AtomicInteger sent = new java.util.concurrent.atomic.AtomicInteger();
        server.createContext("/pack", ex -> {
            String range = ex.getRequestHeaders().getFirst("Range");
            int start = range == null ? 0 : Integer.parseInt(range.substring(6, range.length() - 1));
            if (start > 0) ex.getResponseHeaders().set("Content-Range", "bytes " + start + "-" + (good.length - 1) + "/" + good.length);
            ex.sendResponseHeaders(start == 0 ? 200 : 206, good.length - start);
            // Publish the byte count before the client can finish reading.
            sent.addAndGet(good.length - start);
            ex.getResponseBody().write(good, start, good.length - start);
            ex.close();
        });
        final java.util.concurrent.atomic.AtomicInteger oversized = new java.util.concurrent.atomic.AtomicInteger();
        server.createContext("/oversized", ex -> {
            oversized.incrementAndGet();
            ex.sendResponseHeaders(200, ex.getRequestURI().getQuery() == null ? 5 : 0);
            try { ex.getResponseBody().write(new byte[5]); } finally { ex.close(); }
        });
        server.start();
        try {
            ModUpdate.Pack p = new ModUpdate.Pack();
            p.api = 1; p.build = 52; p.id = "fixture"; p.sha = sha; p.size = f.length();
            p.url = new java.net.URL("http", server.getAddress().getHostString(), server.getAddress().getPort(), "/pack").toString();
            for (String suffix : new String[]{"", "?chunked"}) {
                File bad = new File(packs, "oversized.zip");
                int before = oversized.get();
                boolean refused = false;
                try { ModUpdate.download(p.url.replace("/pack", "/oversized") + suffix, bad, 4, sha, null); }
                catch (IOException expected) { refused = true; }
                is("oversized response stopped once " + suffix, refused && oversized.get() == before + 1
                    && !bad.exists() && !ModUpdate.partial(bad, sha).exists());
            }
            m.packs.add(p);
            is("healthy pack skipped", !new ModUpdate.Plan(root, base, 52, m, false).content.changed);
            java.nio.file.Files.write(f.toPath(), new byte[good.length]);
            plan = new ModUpdate.Plan(root, base, 52, m, false);
            is("same length damage and rollback allowance", plan.content.bytes == p.size
                && plan.content.space == 2 * p.size + ModUpdate.MARGIN && plan.afterInstall.bytes == 0);
            ModUpdate.runContent(null, plan.content, 52);
            is("repair fetches exactly one verified copy", sent.get() == good.length && ModContent.sha256(f).equals(sha));
            f.delete();
            File part = new File(packs, "fixture.zip.part");
            java.nio.file.Files.write(part.toPath(), Arrays.copyOf(good, 17));
            plan = new ModUpdate.Plan(root, base, 52, m, false);
            is("cancelled pack retains rollback allowance", plan.content.bytes == good.length - 17
                && plan.content.space == 2 * good.length - 17 + ModUpdate.MARGIN);
            ModUpdate.runContent(null, plan.content, 52);
            is("range resume matches quote", sent.get() == 2 * good.length - 17 && ModContent.sha256(f).equals(sha));
            f.renameTo(part);
            plan = new ModUpdate.Plan(root, base, 52, m, false);
            ModUpdate.runContent(null, plan.content, 52);
            is("fully received part promoted offline", plan.content.bytes == 0 && f.exists() && !part.exists() && sent.get() == 2 * good.length - 17);
        } finally { server.stop(0); ModContent.testReset(null); }
    }

    static String big(char c) { char[] x = new char[200000]; Random r = new Random(c); for (int i = 0; i < x.length; i++) x[i] = (char) ('a' + r.nextInt(26)); return new String(x); }

    static byte[] readAll(File f) throws IOException { RandomAccessFile r = new RandomAccessFile(f, "r"); byte[] b = new byte[(int) r.length()]; r.readFully(b); r.close(); return b; }
}
