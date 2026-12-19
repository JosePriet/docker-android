package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel;
import fr.testudo.spacecorsair.game.levels.LevelId;

/** One first clear per objective. Snapshot of stock mission constructors before ModStockSpawn.mission.
 * Columns: representative sector, stock level, XP, repeatable, mission id. Travel is inside the step. */
public final class StoryPace {
    private static final String[] ROUTE = {
        "GENESIS 0 100 0 GENESIS_TUTORIAL",
        "PLANCK_PRIDE 0 500 1 GENESIS_ASTEROID_GATHER",
        "PLANCK_PRIDE 1 600 0 GENESIS_CONTREBANDE_PLANCK",
        "GENESIS 2 725 0 GENESIS_ATTAQUE_PILLARD",
        "PLANCK_PRIDE 2 800 0 GENESIS_TUER_CHEF_PILLARD",
        "THOR_PASSING 3 1200 0 GENESIS_BOUNTY_RPB_3",
        "THOR_PASSING 3 1500 0 GENESIS_DESROY_PIRATE_STATION",
        "THOR_PASSING 4 850 1 GENESIS_DESROY_TOURELLE_PLANCK",
        "VENTOHIGH 4 200 0 GENESIS_GOTO_VENTOHIGH",
        "VENTOHIGH 3 2500 0 VENTOHIGH_MISSILE_TEST",
        "HERMES 4 1250 1 VENTOHIGH_HERMES_TRAINING",
        "VENTOHIGH 4 500 1 VENTOHIGH_SCAN_CIVIL",
        "TWIN_STAR 4 2000 0 VENTOHIGH_FIND_PIRATE_TWIN",
        "TWIN_STAR 4 3000 0 VENTOHIGH_DESTROY_PIRATE_TWIN",
        "ORE_BELT 5 1500 1 VENTOHIGH_DETAUPE",
        "HUGO_WISDOM 6 2500 0 VENTOHIGH_RESCUE",
        "HUGO_WISDOM 7 2500 1 VENTOHIGH_DESTROY_HUGO",
        "SPARTAN_HQ 8 1000 0 VENTOHIGH_GOTO_SPARTAN",
        "GALACTIC_ARENA 6 1000 0 SPARTAN_DISCOVER_ARENA",
        "HELIOSTAT 8 1000 0 SPARTAN_DELIVERY_TRANSFORMER",
        "HELIOSTAT 8 5000 0 SPARTAN_DESTROY_GUARDIAN",
        "THE_WAVE 9 3000 0 SPARTAN_DESTROY_WAVE_FRELON",
        "PIRATE_BAY 9 2000 0 SPARTAN_BOUNTY_ALIVE",
        "SOLAR_FIELD 10 4000 0 SPARTAN_DESTROY_SENTRIES",
        "ORION 10 1000 1 SPARTAN_DESTROY_MINES"
    };
    private final boolean tuned;
    private int level, minute, ten = -1;
    private long xp;
    private StoryPace(boolean tuned) { this.tuned = tuned; }

    private void grant(int award) {
        xp += award;
        while (level < ModV34.CAP && xp >= ModV34.XP_V57[level]) xp -= ModV34.XP_V57[level++];
        if (level >= 10 && ten < 0) ten = minute;
    }

    private void kill(int enemy, boolean elite) {
        int raw = ExportCatalog.raw(EnnemisSpecByLevel.BasciEnnemisSpec, enemy) * (elite ? 4 : 1);
        int gap = enemy - level;
        int paid = Math.max(0, (int) (raw + (gap < 0 ? ModV34.XP_BELOW : ModV34.XP_ABOVE) * gap / 100f * raw));
        grant(paid);
        grant(tuned ? ModV34.progressionXp(level, xp, enemy, paid) : ModV34.catchUpXp(level, xp, enemy, paid));
    }

    private void row(LevelId sector, int recommended) {
        System.out.printf("%d %s %d-%d %d %d%n", minute, sector, sector.levelMin, sector.levelMax, recommended, level);
    }

    private void run(int duration, int rate) {
        int kills = 0, early = 0;
        for (String entry : ROUTE) {
            String[] v = entry.split(" ");
            if (rate == 0 && v[3].equals("1")) continue; // no repeatable XP in the turn-in-only stress test
            LevelId sector = LevelId.valueOf(v[0]);
            int rec = ModV34.lvl(Integer.parseInt(v[1])), reward = Integer.parseInt(v[2]);
            if (tuned) reward = ModStockSpawn.storyXp(v[4], rec, v[3].equals("1"), reward);
            int mid = (sector.levelMin + sector.levelMax) / 2;
            for (int i = 0; i < duration; i++) {
                if (duration == 40 && (minute % 60 == 0 || i == 0)) row(sector, rec);
                minute++;
                for (int j = (minute - 1) * rate / 60; j < minute * rate / 60; j++) {
                    if (sector == LevelId.GALACTIC_ARENA) continue;
                    int enemy = kills % 2 == 0 || rec == 0 ? mid : Math.min(mid, rec + 2);
                    kill(enemy, ++kills % 11 == 0);
                }
                if (i == duration - 1) grant(reward);
                if (minute == 15) early = level;
            }
        }
        // Arrival precedes turn-in of SPARTAN_GOTO_OMICRON.
        row(LevelId.OMICRON_PRIME, ModV34.lvl(11));
        System.out.printf("minutes=%d kills/h=%d tuned=%s L15min=%d L10minute=%d arrival=%d%n",
                duration, rate, tuned, early, ten, level);
        if (tuned && (early >= 10 || level < ModV34.lvl(11)))
            throw new AssertionError("story pace");
    }

    public static void main(String[] args) {
        ModV34.boot();
        if (LevelId.OMICRON_PRIME.levelMin != 22 || LevelId.OMICRON_PRIME.levelMax != 34)
            throw new AssertionError("sector boot");
        if (ModStockSpawn.storyXp("VENTOHIGH_RESCUE", 10, true, 2500) != 2500 ||
            ModStockSpawn.storyXp("SPARTAN_GOTO_OMICRON", 25, false, 3000) != 3000)
            throw new AssertionError("reward scope");
        for (int duration : new int[]{40,24,15,10,5})
            for (boolean tuned : new boolean[]{false,true}) new StoryPace(tuned).run(duration, 44);
        for (int rate : new int[]{0,22,88,180}) new StoryPace(true).run(15, rate);
    }
}
