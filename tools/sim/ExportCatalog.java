package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import java.util.Arrays;
import java.util.HashSet;

/** JVM-only. Run stock repricing once in a fresh process, never write into a save. */
public final class ExportCatalog {
    private static void row(String id, int cls, int tech, int level, int price, String gate, String core) {
        int credits = 0;
        for (int n = 1; n <= ModV35.REFIT_MAX; n++) credits += ModV35.cost(n, price);
        System.out.println("ship\t" + id + "\t" + ModShips.CLASS_NAMES[cls] + "\t" + tech + "\t" + level
            + "\t" + price + "\t" + gate + "\t" + core + "\t" + credits);
    }

    public static void main(String[] args) {
        ModV34.boot();
        HashSet<String> fixed = new HashSet<String>(Arrays.asList(ModV34.SHIP_FIX));
        for (SpaceObjectType t : SpaceObjectType.ALL_SHIPS) {
            if (ModShips.hull(t) != null) continue;
            fixed.remove(t.name());
            row(t.name(), ModShips.cls(t), ModShips.tech(t), t.getGearSpec().level,
                t.getObjectPrice().min, t.getObjectPrice().inapp ? "premium" : "stock", "neutral");
        }
        if (!fixed.isEmpty()) throw new IllegalStateException("Missing stock hulls " + fixed);
        // game_v168.jar predates secret hull registration. Include all declarations directly.
        for (ModShips.Hull h : ModShips.HULLS) {
            String gate = h.dev ? "dev" : h.cls == ModShips.INDUSTRIAL ? "retired" :
                h.secret != null ? "honored-" + h.secret : "license";
            row(h.id, h.cls, h.tech, ModV34.shipLevel(h.level), h.price, gate, ModV35.coreKey(h));
        }
        int parts = 0;
        for (int n = 1; n <= ModV35.REFIT_MAX; n++) parts += ModV35.partsFor(n);
        System.out.println("parts\t" + parts);
        System.out.println("coreChance\t" + ModV35.CORE_CHANCE);
        System.out.println("ccef\t" + ModCcef.REWARD_CREDITS);
        System.out.println("xp\t" + Arrays.toString(ModV34.xpCap()));
        System.out.println("rareP\t" + Arrays.toString(ModV34.RARE_P));
        System.out.println("rareK\t" + Arrays.toString(ModV34.RARE_K));
        for (String[] pool : ModV35.CORE_POOL)
            for (String faction : pool) System.out.println("pool_" + faction + "\t" + pool.length);
        float[] b = new float[ModV34.CAP + 1];
        for (int i = 0; i < b.length; i++) b[i] = ModV34.bounty(i);
        System.out.println("bounty\t" + Arrays.toString(b));
    }
}
