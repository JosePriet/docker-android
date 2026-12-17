package fr.testudo.spacecorsair.mod;


/** No RNG or station-local seed. One shared SKU, filtered against live stock later. */
final class ModMarket {
    static final boolean DAILY = true, WEEKLY = true;
    static final String[] FACTIONS = {"spartan","reaver","kretari","ironclad","helion","varn","warden"};
    static final String[] GOODS = {"modRailgun","modFlak","modBioSpine","modArtillery","modLance","modDisintegrator","modArcProjector"};
    static final String[] TIERS = {"","L5","L10","L15"};

    // UTC calendar days. Week changes Monday at 00:00 UTC, even across New Year.
    static long period(long ms, boolean weekly) {
        long day = ms / 86400000L;
        return weekly ? (day + 3) / 7 : day;
    }
    static int faction(long day) { return (int)(day % GOODS.length); }
    static String sku(long day) {
        return GOODS[faction(day)] + TIERS[(int)((day / GOODS.length + day % GOODS.length) % TIERS.length)];
    }
    static int quantity(int unit, boolean weekly) {
        if (unit <= 0) return 0;
        if (!weekly) return 1;
        // Smallest lot divisible by 20, so the 5% discount is exact in whole credits.
        // The stock UI and debit methods both take signed int totals.
        int a = 20, b = unit;
        while (b != 0) { int r = a % b; a = b; b = r; }
        int lot = 20 / a;
        return unit <= Integer.MAX_VALUE / lot ? lot : 0;
    }

    static int distance(int unit) { return unit < 4 ? 4 - unit : Math.max(0,unit - 5); }
    static int due(int unit, boolean weekly) {
        long base = (long)unit * quantity(unit,weekly);
        return (int)(base - base * (weekly ? 5 : 10) / 100);
    }

    static boolean matches(String name, boolean alien, boolean weekly, long day, int price, int stock) {
        int n = quantity(price,weekly);
        return weekly == alien && n > 0 && stock >= n && (weekly || sku(day).equals(name))
            && due(price,weekly) > 0 && due(price,weekly) < (long)n * price;
    }
}
