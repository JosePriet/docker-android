package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.ennemis.Albatros;
import fr.testudo.spacecorsair.business.ennemis.AlienBlatte;
import fr.testudo.spacecorsair.business.ennemis.AlienTourelle;
import fr.testudo.spacecorsair.business.ennemis.BasicEnnemyShip;
import fr.testudo.spacecorsair.business.ennemis.DefensorShip;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.ennemis.EnnemisFactory;
import fr.testudo.spacecorsair.business.ennemis.EnnemisType;
import fr.testudo.spacecorsair.business.ennemis.FixedTourelle;
import fr.testudo.spacecorsair.business.ennemis.FrelonShip;
import fr.testudo.spacecorsair.business.ennemis.RocketTourelle;
import fr.testudo.spacecorsair.business.ennemis.TaupeShip;
import fr.testudo.spacecorsair.business.ennemis.UfoAlienShip;
import fr.testudo.spacecorsair.business.mission.Mission;
import fr.testudo.spacecorsair.game.levels.LevelId;

/**
 * v34: the stock sector builders and mission engines spawn enemies with levels on the stock 0-16 scale.
 * hooks34 points their EnnemisFactory calls here; each one maps the level to the 0-40 scale (ModV34.lvl).
 * Mod code calls EnnemisFactory directly with levels that are already on the new scale.
 * v57 (owner OK 2026-11-18, leveling P4): sector spawns (builders and their wave animators) are kept inside the band of
 * the sector being built / flown (The Wave spawned L37 in a 16-19 sector). Mission engines go through ModMissionSpawn
 * instead (hooks57_leveling), which caps them at the mission level + 2 and skips the band.
 */
public class ModStockSpawn {
    /** v57: the sector whose band applies; set when LevelBuilder.getLevelByName builds a sector (ModPrologue.level). */
    static volatile LevelId band;

    static void building(String levelName) {
        LevelId id = ModQol.levelByName(levelName);
        band = id == null || id == LevelId.GALACTIC_ARENA || id == LevelId.FFA_THE_PLAYER_PAY || id == LevelId.TUTORIAL ? null : id;
    }

    /** Stock level -> v34 level, kept inside the current sector band. */
    static int L(int stock) {
        int lv = ModV34.lvl(stock);
        LevelId id = band;
        if (id == null || id.levelMax < id.levelMin || ModPrologue.active) return lv;
        return Math.max(id.levelMin, Math.min(id.levelMax, lv));
    }

    /** v57 (leveling P2) hooks57: stock missions carry stock levels; shown on the 0-40 scale like their sectors and targets. */
    public static void mission(Mission m) {
        if (m == null) return;
        try {
            m.level = ModV34.lvl(m.level);
            if (m.reward != null)
                m.reward.xpReward = storyXp(m.missionId, m.level, m.repeatable, m.reward.xpReward);
        } catch (Throwable t) { /* stock number */ }
    }

    /** 2.25 bars at the listed mission level cover L25 even without repeatables.
     * Only the one-time approach to Omicron. Award on normal turn-in, never on entry
     * or in a save migration. The Omicron navigation reward arrives too late to help. */
    static int storyXp(String id, int level, boolean repeatable, int xp) {
        if (repeatable || xp <= 0 || id == null || level < 1 || level > ModV34.CAP) return xp;
        switch (id) {
            case "VENTOHIGH_RESCUE":
            case "VENTOHIGH_GOTO_SPARTAN":
            case "SPARTAN_DISCOVER_ARENA":
            case "SPARTAN_DELIVERY_TRANSFORMER":
            case "SPARTAN_DESTROY_GUARDIAN":
            case "SPARTAN_DESTROY_WAVE_FRELON":
            case "SPARTAN_BOUNTY_ALIVE":
            case "SPARTAN_DESTROY_SENTRIES":
                return Math.max(xp, (int) (ModV34.XP_V57[level] * 9 / 4));
            default:
                return xp;
        }
    }

    public static Albatros newAlbatros(int l) { return EnnemisFactory.newAlbatros(L(l)); }
    public static Albatros newAlbatros(int a, int b) { return EnnemisFactory.newAlbatros(L(a), L(b)); }
    public static AlienBlatte newAlienBlatte(int a, int b) { return EnnemisFactory.newAlienBlatte(L(a), L(b)); }
    public static AlienTourelle newAlienTourelle(int l) { return EnnemisFactory.newAlienTourelle(L(l)); }
    public static BasicEnnemyShip newBasicEnnemisShip(int l) { return EnnemisFactory.newBasicEnnemisShip(L(l)); }
    public static BasicEnnemyShip newBasicEnnemisShip(int a, int b) { return EnnemisFactory.newBasicEnnemisShip(L(a), L(b)); }
    public static DefensorShip newDefensor(int l) { return EnnemisFactory.newDefensor(L(l)); }
    public static DefensorShip newDefensor(int a, int b) { return EnnemisFactory.newDefensor(L(a), L(b)); }
    public static Ennemis newEnnemis(EnnemisType t, int a, int b) { return EnnemisFactory.newEnnemis(t, L(a), L(b)); }
    public static FixedTourelle newFixedTourelle(int l) { return EnnemisFactory.newFixedTourelle(L(l)); }
    public static FixedTourelle newFixedTourelle(int a, int b) { return EnnemisFactory.newFixedTourelle(L(a), L(b)); }
    public static FrelonShip newFrelon(int l) { return EnnemisFactory.newFrelon(L(l)); }
    public static FrelonShip newFrelon(int a, int b) { return EnnemisFactory.newFrelon(L(a), L(b)); }
    public static RocketTourelle newRocketTourelle(int a, int b) { return EnnemisFactory.newRocketTourelle(L(a), L(b)); }
    public static TaupeShip newTaupe(int a, int b) { return EnnemisFactory.newTaupe(L(a), L(b)); }
    public static UfoAlienShip newUfo(int a, int b) { return EnnemisFactory.newUfo(L(a), L(b)); }
}
