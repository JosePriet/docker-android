package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.Hyperdrive.HyperdriveEngineSpec;
import fr.testudo.spacecorsair.business.loot.stuff.booster.BoosterSpec;
import fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec;
import fr.testudo.spacecorsair.business.loot.stuff.missile.MissileSpec;
import fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec;
import fr.testudo.spacecorsair.business.loot.stuff.shield.ShieldSpec;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.player.Shield;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Gear batch 1 JVM checks (owner 2026-12-31): the 67 items and their numbers, late shield cut, Afterglow's free time, missile class
 * bonus, Hullcracker targets, the drop pool (store gear in; ships, dev and ship-locked gear out), and a comparison printout with today's
 * gear. Ends with VGEAR VALUES-OK.
 */
public class VGear {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VGear " : "FAIL VGear ") + n); }
    static boolean near(double a, double b, double tol) { return Math.abs(a - b) <= tol; }
    static sun.misc.Unsafe U;

    static Shield shield(ShieldSpec s, boolean player) throws Exception {
        Shield h = (Shield) U.allocateInstance(Shield.class);
        h.spec = s;
        h.capacity = h.currentValue = s.capacity;
        h.isPlayerShield = player;
        return h;
    }

    static double dps(LaserSpec s) { return s.damage * 1000.0 / s.reload; }

    /** Seconds a shield stays up under a steady stream of hits, 0.1 s steps; -1 = still up after 10 minutes. */
    static double holds(ShieldSpec s, double dps, double gap) {
        double cut = ModGear.cut(s), v = s.capacity, since = 1e9;
        double next = 0;
        for (double t = 0; t < 600; t += 0.05) {
            if (t >= next) { v -= dps * gap * (1 - cut); since = 0; next += gap; if (v <= 0) return t; }
            else since += 0.05;
            if (since * 1000 >= s.deadTime) v = Math.min(s.capacity, v + s.reloadBySec * 0.05);
        }
        return -1;
    }

    @SuppressWarnings("unchecked")
    public static void main(String[] a) throws Exception {
        java.lang.reflect.Field u = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        U = (sun.misc.Unsafe) u.get(null);

        // ---- the items
        List<SpaceObjectType> fresh = new ArrayList<SpaceObjectType>();
        Set<String> names = new HashSet<String>();
        int ordinals = 0;
        for (SpaceObjectType t : SpaceObjectType.values()) {
            if (SpaceObjectType.values()[t.ordinal()] != t) ordinals++;
            boolean gun = false;
            for (String x : ModWeapons.EXTRA) for (String b : ModWeapons.BASE) if (t.name().equals(b + x)) gun = true;
            for (String x : ModWeapons.EXTRA) for (String b : ModWeapons.RESKIN_BASE) if (t.name().equals(b + x)) gun = true;
            if (gun || ModGear.indexOf(t) >= 0) { fresh.add(t); names.add(gun ? ModWeapons.label(t) : ModGear.label(t)); }
        }
        is("67 new items, " + fresh.size(), fresh.size() == 67 && ordinals == 0);
        int hold = 0;
        for (SpaceObjectType t : SpaceObjectType.values()) if (ModGear.batch1(t)) hold++;
        is("test mode hold gets exactly these 67", hold == 67);
        is("67 different names",names.size() == 67 && !names.contains(null));
        boolean rar = true, eq = true, txt = true;
        for (SpaceObjectType t : fresh) {
            rar &= t.getRarety() == t.getGearSpec().rarety;
            eq &= t.isEquipable() && !t.isConsommable() && t.getObjectPrice() != null;
            if (t.name().endsWith("Ast")) continue;   // sold: its text needs the phone (TextUtils)
            String d = ModGear.indexOf(t) >= 0 ? ModGear.desc(t) : ModWeapons.desc(t);
            txt &= d != null && d.contains("Found:");
        }
        is("item rarity equals spec rarity", rar);
        is("equipable with a price", eq);
        is("every drop-only item has a text that says where it drops", txt);

        // ---- guns
        boolean mult = true, order = true;
        float[] want = {0.72f, 0.92f, 0.66f, 0.84f, 0.90f};
        for (int f = 0; f < 9; f++) {
            LaserSpec siege = f < 6 ? ModWeapons.SPECS[f][3] : ModWeapons.RSPECS[f - 6][3];
            for (int x = 0; x < 5; x++) {
                LaserSpec s = ModWeapons.XSPECS[f][x];
                mult &= near(dps(s) / dps(siege), want[x], 0.006);
                mult &= f < 6 ? ModWeapons.family(s) == f && ModWeapons.reskinOf(s) < 0 : ModWeapons.reskinOf(s) == f - 6;
                order &= ModWeapons.extraRange(s) == (x < 2 ? 1.15f : 1.0f);
            }
            order &= ModWeapons.extraRange(siege) == 1.0f;
        }
        is("guns keep 72/92/66/84/90% of Siege and their family", mult);
        is("only Vanguard and Paragon get +15% range", order);
        is("sizes: Vanguard and Field M, the rest L", ModV34.weaponSize(SpaceObjectType.valueOf("modRailgunVan")) == 1
            && ModV34.weaponSize(SpaceObjectType.valueOf("modFlakFld")) == 1 && ModV34.weaponSize(SpaceObjectType.valueOf("modLancePar")) == 2
            && ModV34.weaponSize(SpaceObjectType.valueOf("modBlasterVet")) == 2 && ModV34.weaponSize(SpaceObjectType.valueOf("modBioSpineAst")) == 2);

        // ---- late shields
        ShieldSpec bulk = (ShieldSpec) ModGear.spec(ModGear.BULKHEAD), ramp = (ShieldSpec) ModGear.spec(ModGear.RAMPART), pat = (ShieldSpec) ModGear.spec(ModGear.PATROL);
        Missile hit = (Missile) U.allocateInstance(Missile.class);
        Shield s = shield(bulk, true);
        is("legendary: 1,000 costs the shield 50 and the hull 50", near(ModGear.shieldHit(s, 1000, hit), 50, 0.1) && near(s.currentValue, 7950, 0.1));
        s = shield(ramp, true);
        is("exceptional: 1,000 costs the shield 300, the hull nothing", near(ModGear.shieldHit(s, 1000, hit), 0, 0.01) && near(s.currentValue, 4500, 0.1));
        s = shield(pat, true);
        is("rare: 1,000 costs the shield 600, the hull nothing", near(ModGear.shieldHit(s, 1000, hit), 0, 0.01) && near(s.currentValue, 3000, 0.1));
        s = shield(bulk, false);
        s.currentValue = 50;
        is("a breaking hit passes the rest in full: 10,000 on 50 left = 9,050", near(ModGear.shieldHit(s, 10000, null), 9050, 1) && s.currentValue == 0);
        is("an empty shield cuts nothing", near(ModGear.shieldHit(s, 1000, null), 1000, 0.01));
        boolean same = true, back = true;
        ShieldSpec dia = (ShieldSpec) SpaceObjectType.valueOf("diamondShieldLevel15").getGearSpec();
        for (ShieldSpec x : new ShieldSpec[]{bulk, ramp, pat, dia}) {
            for (float left : new float[]{0, 300, x.capacity}) {
                for (float d : new float[]{10, 600, 5000, 200000}) {
                    Shield p = shield(x, false);
                    p.currentValue = left;
                    float sl = ModGear.shieldLoss(p, d), hl = ModGear.hullLoss(p, d), got = ModGear.shieldHit(p, d, null);
                    same &= near(hl, got, d * 1e-3 + 0.1) && near(sl, left - p.currentValue, 0.5);
                    p.currentValue = left;
                    back &= near(ModGear.hullLoss(p, ModGear.hitFor(p, 777)), 777, 1);
                }
            }
        }
        is("shield and hull loss forecasts equal the real hit, old shields too", same);
        is("duel floor: the hit for a given hull loss", back);
        is("the Cash Shop still sells the base alien and Megatron gear", SpaceObjectType.ALL_INAPP.contains(SpaceObjectType.valueOf("alienBeamLaser"))
            && SpaceObjectType.ALL_INAPP.contains(SpaceObjectType.valueOf("megatronBattery")));
        boolean old = true;
        int late = 0;
        for (SpaceObjectType t : SpaceObjectType.values()) {
            if (!(t.getGearSpec() instanceof ShieldSpec)) continue;
            if (ModGear.indexOf(t) >= 0) late++; else old &= ModGear.cut((ShieldSpec) t.getGearSpec()) == 0;
        }
        is("12 shields with a cut, every older shield without", late == 12 && old);
        boolean ratio = true;
        for (int i = 0; i < 3; i++) ratio &= near(ModGear.SHIELD[i][2], ModGear.SHIELD[3 + i][2] * 0.45, 0.5);
        is("Bulkhead recharges at 45% of Flicker", ratio);

        // ---- Afterglow
        PlayerShip ps = (PlayerShip) U.allocateInstance(PlayerShip.class);
        ps.boosterSpec = (BoosterSpec) ModGear.spec(ModGear.AFTERGLOW);
        ps.isBoosterEnabled = true;
        int free = 0;
        for (int i = 0; i < 200; i++) { ModGear.tick(20); if (ModGear.boostUse(ps, 20) == 0) free += 20; }
        is("Afterglow: 2 s free, then 4%", free == 2000 && ModGear.boostUse(ps, 20) == 4f);
        for (int i = 0; i < 149; i++) ModGear.tick(20);
        is("not back after 2.98 s", ModGear.boostUse(ps, 20) == 4f);
        for (int i = 0; i < 150; i++) ModGear.tick(20);
        is("back after 3 s without boosting", ModGear.boostUse(ps, 20) == 0f);
        ps.boosterSpec = (BoosterSpec) ModGear.spec(ModGear.SLIPSTREAM);
        is("Slipstream always 4%", ModGear.boostUse(ps, 20) == 4f);
        is("warp drives 1.5 and 1.0", ((HyperdriveEngineSpec) ModGear.spec(ModGear.LONGSTRIDE)).energyCellsPerUnit == 1.5f
            && ((HyperdriveEngineSpec) ModGear.spec(ModGear.FARWAKE)).energyCellsPerUnit == 1.0f);

        // ---- missiles
        float[] cls = {1.0f, 1.0f, 1.15f, 1.3f, 1.5f, 1.7f, 1.0f, 1.0f};   // titans get ModTitan's own x1.9
        boolean[] seen = new boolean[8];
        boolean okCls = true;
        for (ModShips.Hull h : ModShips.HULLS) {
            if (h == null || h.spec == null) continue;
            int c = ModShips.classOf(h.spec);
            if (c < 0 || c > 7) continue;
            ps.shipSpec = h.spec;
            seen[c] = true;
            Missile m = (Missile) U.allocateInstance(Missile.class);
            m.damage = 1000;
            ModGear.launched(ps, m);
            if (!near(m.damage, 1000 * cls[c], 0.1)) { okCls = false; System.out.println("   " + h.art + " class " + c + " -> " + m.damage); }
        }
        is("missiles: cruiser 1.15, battlecruiser 1.3, battleship 1.5, capital 1.7", okCls && seen[2] && seen[3] && seen[4] && seen[5]);
        is("titan stays x1.9", ModTitan.MISSILE_DAMAGE == 1.9f && ModGear.CLASS_MISSILE[ModShips.TITAN] == 1.9f);
        is("Hullcracker: frigate x0.5, cruiser x1, battleship and up x1.5", ModGear.hullcracker(ModShips.FRIGATE) == 0.5f && ModGear.hullcracker(ModShips.CRUISER) == 1f
            && ModGear.hullcracker(ModShips.BATTLESHIP) == 1.5f && ModGear.hullcracker(ModShips.CAPITAL) == 1.5f && ModGear.hullcracker(ModShips.TITAN) == 1.5f
            && ModGear.hullcracker(-1) == 1f);

        // ---- drop pool
        ModLoot.pick(LootRarety.RARE, 10);
        java.lang.reflect.Field bf = ModLoot.class.getDeclaredField("byRarity");
        bf.setAccessible(true);
        ArrayList<SpaceObjectType>[] pool = (ArrayList<SpaceObjectType>[]) bf.get(null);
        Set<SpaceObjectType> all = new HashSet<SpaceObjectType>();
        for (ArrayList<SpaceObjectType> l : pool) all.addAll(l);
        is("all 67 can drop", all.containsAll(fresh));
        boolean clean = true;
        for (SpaceObjectType t : all) {
            String n = t.name().toLowerCase();
            if (n.startsWith("dev") || n.startsWith("debug") || n.startsWith("alienbeam") || n.startsWith("arwing") || n.startsWith("regent") || n.startsWith("megatron")
                || n.startsWith("modphoenixlance") || t.getGearSpec() instanceof PlayerShipSpec) { clean = false; System.out.println("   in the pool: " + t.name()); }
        }
        is("no dev, debug, ship-locked gear or ships in the pool", clean);
        int store = 0;
        StringBuilder sn = new StringBuilder();
        for (Object o : SpaceObjectType.ALL_INAPP) {
            SpaceObjectType t = (SpaceObjectType) o;
            if (all.contains(t) && t.getRarety() == LootRarety.LEGENDARY) { store++; sn.append(' ').append(t.name()); }
        }
        is("11 store legendaries can drop:" + sn, store == 11);
        System.out.println("   pool size by rarity: " + pool[0].size() + " " + pool[1].size() + " " + pool[2].size() + " " + pool[3].size() + " " + pool[4].size());
        boolean fill = true;
        for (LootRarety r : new LootRarety[]{LootRarety.RARE, LootRarety.EXCEPTIONAL, LootRarety.LEGENDARY}) {
            for (int lv = 8; lv <= 40; lv++) {
                int hits = 0;
                for (SpaceObjectType t : pool[r.getRaretySort()]) { int g = t.getGearSpec().level; if (g <= lv + 2 && g >= lv - 6) hits++; }
                if (hits == 0) { fill = false; System.out.println("   no " + r + " near level " + lv); }
            }
        }
        is("rare, exceptional and legendary gear near every enemy level 8 to 40", fill);
        boolean guns = true;
        for (int lv = 1; lv <= 60; lv++) {
            int tier = lv + 2 >= ModSpecs.TIER_REQ[3] ? 3 : lv + 2 >= 22 ? ModWeapons.EXTRA_FIRST + 1 : ModWeapons.EXTRA_FIRST;
            for (int f = 0; f < 6; f++) guns &= SpaceObjectType.valueOf(ModWeapons.typeName(f, tier)).getRarety() == LootRarety.LEGENDARY;
        }
        is("local faction guns are legendary at every level", guns);

        // ---- comparison with today's gear (printed for the report)
        System.out.println("COMPARE shields: seconds up under 500 / 1500 / 5000 / 20000 damage per second, 4 hits a second (-1 = never breaks in 10 min)");
        for (SpaceObjectType t : SpaceObjectType.values()) {
            if (!(t.getGearSpec() instanceof ShieldSpec)) continue;
            ShieldSpec x = (ShieldSpec) t.getGearSpec();
            if (x.level < 13 || t.name().startsWith("dev") || t.name().startsWith("debug")) continue;
            System.out.printf("  %-26s L%-2d %6d +%d/s %5.1fs | %7.1f %7.1f %7.1f %7.1f%n", t.name(), x.level, (int) x.capacity, (int) x.reloadBySec, x.deadTime / 1000.0,
                holds(x, 500, 0.25), holds(x, 1500, 0.25), holds(x, 5000, 0.25), holds(x, 20000, 0.25));
        }
        System.out.println("COMPARE missiles: damage, per second, cruiser and battleship hull");
        for (SpaceObjectType t : SpaceObjectType.values()) {
            if (!(t.getGearSpec() instanceof MissileSpec)) continue;
            MissileSpec x = (MissileSpec) t.getGearSpec();
            if (x.level < 10 || t.name().startsWith("dev") || t.name().startsWith("debug") || x.reloadSpeedInMilli <= 0) continue;
            double d = x.damage * 1000.0 / x.reloadSpeedInMilli;
            System.out.printf("  %-26s L%-2d %6d %7.0f/s %7.0f/s %7.0f/s%n", t.name(), x.level, (int) x.damage, d, d * 1.15, d * 1.5);
        }
        if (bad == 0) System.out.println("VGEAR VALUES-OK");
        else System.out.println("VGEAR VALUES-FAIL " + bad);
    }
}
