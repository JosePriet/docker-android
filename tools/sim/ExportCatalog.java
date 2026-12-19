package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.ennemis.EnnemisSpec;
import fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel;
import java.util.Arrays;
import java.util.HashSet;

/** JVM-only. Run stock repricing once in a fresh process, never write into a save. */
public final class ExportCatalog {
    static int raw(EnnemisSpec[] rows, int lv) {
        return Math.round(rows[Math.min(lv, rows.length - 1)].xp * ModV34.curve(lv));
    }

    // Each column is an independent matched kill, starting with an empty bar.
    private static void rewards() {
        int[][] stock = new int[ModV34.CAP + 1][3];
        int[][] matched = new int[stock.length][3];
        int[][] proxy = new int[stock.length][3];
        for (int lv = 0; lv < stock.length; lv++) {
            int light = raw(EnnemisSpecByLevel.BasciEnnemisSpec, lv);
            // BasicEnnemyShip.setElite multiplies XP by four after scale.
            stock[lv] = new int[]{light, 4 * light, raw(EnnemisSpecByLevel.albatrosSpec, lv)};
            for (int j = 0; j < 3; j++) {
                int paid = stock[lv][j];
                matched[lv][j] = paid + ModV34.progressionXp(lv, paid, lv, paid);
                int estimate = (int) Math.round(7 * Math.pow(lv + 1, 1.5) * (j == 0 ? 1 : j == 1 ? 2 : 8));
                proxy[lv][j] = estimate + ModV34.progressionXp(lv, estimate, lv, estimate);
            }
        }
        System.out.println("stockXp\t" + Arrays.deepToString(stock));
        System.out.println("matchedXp\t" + Arrays.deepToString(matched));
        System.out.println("proxyXp\t" + Arrays.deepToString(proxy));
    }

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
        rewards();
        System.out.println("rareP\t" + Arrays.toString(ModV34.RARE_P));
        System.out.println("rareK\t" + Arrays.toString(ModV34.RARE_K));
        for (String[] pool : ModV35.CORE_POOL)
            for (String faction : pool) System.out.println("pool_" + faction + "\t" + pool.length);
        float[] b = new float[ModV34.CAP + 1];
        for (int i = 0; i < b.length; i++) b[i] = ModV34.bounty(i);
        System.out.println("bounty\t" + Arrays.toString(b));
    }
}
