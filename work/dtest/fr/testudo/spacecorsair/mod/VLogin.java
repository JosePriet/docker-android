package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.GregorianCalendar;

/** Beginner login event: day counting, clock rules, reward pools. Ends with VLOGIN VALUES-OK. */
public class VLogin {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VLogin " : "FAIL VLogin ") + n); }

    static final long H = 3600L * 1000;

    static int total(int lvl) {
        return ModLogin.scaled(ModLogin.C_DAY1, lvl) + ModLogin.scaled(ModLogin.C_DAY3, lvl)
            + ModLogin.scaled(ModLogin.C_DAY5, lvl) + ModLogin.scaled(ModLogin.C_DAY7, lvl);
    }

    static int key(int y, int m, int d) { return ModLogin.dayKey(new GregorianCalendar(y, m, d)); }

    public static void main(String[] a) {
        long t0 = new GregorianCalendar(2027, Calendar.JANUARY, 5, 20, 0).getTimeInMillis();
        int d0 = key(2027, Calendar.JANUARY, 5);

        is("first reward any time", ModLogin.due(0, 0, 0, d0, t0));
        is("same date: no second claim", !ModLogin.due(1, d0, t0, d0, t0 + 3 * H));
        is("next date but under 12 h: wait", !ModLogin.due(1, d0, t0, key(2027, Calendar.JANUARY, 6), t0 + 5 * H));
        is("next date and 12 h: claim", ModLogin.due(1, d0, t0, key(2027, Calendar.JANUARY, 6), t0 + 12 * H));
        is("missed days lose nothing", ModLogin.due(3, d0, t0, key(2027, Calendar.JANUARY, 20), t0 + 15 * 24 * H));
        is("clock set back a day: blocked", !ModLogin.due(2, d0, t0, key(2027, Calendar.JANUARY, 4), t0 - 24 * H));
        is("clock set back, then caught up: claim", ModLogin.due(2, d0, t0, key(2027, Calendar.JANUARY, 6), t0 + 13 * H));
        is("new year counts as a later date",
            key(2027, Calendar.JANUARY, 1) > key(2026, Calendar.DECEMBER, 31)
            && ModLogin.due(1, key(2026, Calendar.DECEMBER, 31), t0 - 24 * H, key(2027, Calendar.JANUARY, 1), t0));
        is("after day 7: event over", !ModLogin.due(7, d0, t0, key(2027, Calendar.FEBRUARY, 1), t0 + 40 * 24 * H));
        is("bad count ignored", !ModLogin.due(-1, 0, 0, d0, t0));

        for (int d = 1; d <= 7; d++) is("day " + d + " has text", ModLogin.rewardText(d, 1).length() > 0);
        is("credits add up to 185,000", ModLogin.C_DAY1 + ModLogin.C_DAY3 + ModLogin.C_DAY5 + ModLogin.C_DAY7 == 185000);
        int prev = 0;
        boolean up = true;
        for (int lvl = 0; lvl <= 40; lvl++) {
            int t = total(lvl);
            if (t < prev) { up = false; System.out.println("VLogin total drops at level " + lvl + ": " + t + " < " + prev); }
            prev = t;
            if (lvl == 1 || lvl == 5 || lvl == 10 || lvl == 20 || lvl == 30 || lvl == 40)
                System.out.println("VLogin L" + lvl + " credits " + ModLogin.scaled(ModLogin.C_DAY1, lvl) + " " + ModLogin.scaled(ModLogin.C_DAY3, lvl)
                    + " " + ModLogin.scaled(ModLogin.C_DAY5, lvl) + " " + ModLogin.scaled(ModLogin.C_DAY7, lvl) + " total " + t);
        }
        is("level 0 and 1 pay the base amounts", total(0) == 185000 && total(1) == 185000);
        is("level 20 total 2,486,000 (20% cut)", total(20) == 2486000);
        is("level 40 total 3,470,000 (50% cut)", total(40) == 3470000);
        is("amounts never drop as the level rises", up);
        is("Hornet exists", SpaceObjectType.valueOf(ModLogin.SHIP) != null);
        System.out.println("VLogin Hornet level " + ModLogin.shipLevel());

        boolean legOk = true, rareOk = true;
        for (int lvl = 0; lvl <= 40; lvl++) {
            ArrayList<SpaceObjectType> leg = ModLogin.pool(LootRarety.LEGENDARY, lvl), rare = ModLogin.pool(LootRarety.RARE, lvl);
            if (leg.isEmpty() || rare.isEmpty()) { legOk = false; System.out.println("VLogin empty pool at level " + lvl); }
            for (SpaceObjectType t : leg) {
                String n = t.name();
                if (t.getGearSpec().level > lvl || n.startsWith("mod") || n.startsWith("dev") || n.startsWith("debug")
                    || n.startsWith("rep") || ModLock.requiredShip(t) != null || SpaceObjectType.ALL_SHIPS.contains(t) || t.isConsommable()) {
                    legOk = false; System.out.println("VLogin bad legendary " + n + " at " + lvl);
                }
            }
            for (SpaceObjectType t : rare) {
                if (t.getGearSpec().level > lvl || ModLock.requiredShip(t) != null || t.name().startsWith("dev")) {
                    rareOk = false; System.out.println("VLogin bad rare " + t.name() + " at " + lvl);
                }
            }
            if (lvl == 0 || lvl == 3 || lvl == 10 || lvl == 15) {
                StringBuilder s = new StringBuilder();
                for (SpaceObjectType t : leg) s.append(' ').append(t.name()).append('(').append(t.getGearSpec().level).append(')');
                System.out.println("VLogin legendary pool L" + lvl + ":" + s + "  | rare " + rare.size());
            }
        }
        is("legendary pool: never empty, equippable now, no faction/ship-locked/DEV/consumables", legOk);
        is("rare pool: never empty, equippable now, no ship-locked/DEV", rareOk);

        if (bad == 0) System.out.println("VLOGIN VALUES-OK");
        else { System.out.println("VLOGIN FAILED " + bad); System.exit(1); }
    }
}
