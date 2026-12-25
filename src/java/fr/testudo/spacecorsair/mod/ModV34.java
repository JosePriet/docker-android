package fr.testudo.spacecorsair.mod;

import android.content.SharedPreferences;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerInfo;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.business.world.civil.TransportCivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.game.levels.LevelId;
import java.lang.reflect.Field;
import java.util.WeakHashMap;

/**
 * v34 core rules (TASK.md v34): level cap 40, sectors on the 0-40 scale, the enemy curve past the stock tables
 * (level x tech tier, elite factors), pilot ATK / DEF / REA, the pilot damage formula and REA dodge, faction
 * counters and off-faction weapon penalties, the level shield bonus, the bounty curve and the death fee.
 */
public class ModV34 {
    public static final int CAP = 40;

    // ------------------------------------------------------------------ levels
    /**
     * v57 (owner OK 2026-11-18, leveling P1): XP per level at the stock game's own pace on the stretched 0-40 world.
     * One stock level = 3 levels here (see lvl), so each level costs about a third of the stock kills for that stage;
     * L3-L10 are interpolated so no level costs less than the one before. Index = current level. Total to L40: 824,200.
     */
    static final long[] XP_V57 = {1200, 1300, 1600, 2800, 3000, 3100, 3300, 3400, 3600, 3700,
        3900, 4200, 4500, 6500, 6900, 7300, 9400, 10500, 11900, 13000,
        14600, 15600, 17200, 18400, 19700, 21900, 23400, 25000, 27300, 29200,
        31300, 35700, 38200, 40900, 47500, 50900, 54400, 64700, 69200, 74000, 80000};

    public static long[] xpCap() {
        long[] t = new long[CAP + 1];
        for (int i = 0; i <= CAP; i++) t[i] = XP_V57[Math.min(i, XP_V57.length - 1)];
        return t;
    }

    /** The v34-v56 table (stock XP per level L0-16, then +5% per level): only for converting old saves. */
    public static long[] xpCapOld() {
        long[] stock = {1200, 1300, 1600, 2800, 4500, 5000, 8000, 12000, 15000, 16000, 18000, 20000, 22000, 25000, 29000, 34000, 37000};
        long[] t = new long[CAP + 1];
        for (int i = 0; i <= CAP; i++) t[i] = i < stock.length ? stock[i] : Math.round(37000 * Math.pow(1.05, i - 16));
        return t;
    }

    /** v57b (owner 2026-11-19): kill XP falls 10% per level below the pilot (0 at 10+ below; stock: 30%, 0 at 4+ below), +15% per level above (stock). */
    public static final float XP_BELOW = 10f, XP_ABOVE = 15f;

    /** Hook (hooks57b): XpBuilder.getMitigedXp(enemyLevel, xp). */
    public static float mitigedXp(int enemyLv, int xp) {
        int d = enemyLv - playerLevel();
        float f = xp + (d < 0 ? XP_BELOW : XP_ABOVE) * d / 100f * xp;
        return f < 0 ? 0 : f;
    }

    /**
     * v94: extra XP after a credited enemy kill. At a gap of 10+ a light ship takes at most
     * 15 kills per bar. Ease back to 33 at +1, then use v57 alone. Keep the original award
     * for bounty maths and leave the shared CivilShip XP path alone.
     */
    public static int catchUpXp(int level, long remainder, int enemy, int paid) {
        if (paid <= 0 || level >= CAP || enemy < 26) return 0;
        // Ennemis has already paid the integer award. A smaller remainder means it
        // crossed a level. Multi-level awards always exceed the floor.
        int pilot = remainder < paid ? level - 1 : level;
        if (pilot < 16 || enemy <= pilot) return 0;
        int kills = 15 + 2 * Math.max(0, 10 - (enemy - pilot));
        int floor = (int) ((XP_V57[pilot] + kills - 1) / kills);
        return Math.max(0, floor - paid);
    }

    /** Supplemental XP on the existing bounty path. Never change the base payment used for credits.
     * A matched light kill earns at least 1/8 of an early bar. After the first cruiser,
     * increase the number of kills smoothly to 48. Fade the supplement against weaker
     * ships so that camping the start zone stops paying the bonus at a five-level gap. */
    public static int progressionXp(int level, long remainder, int enemy, int paid) {
        if (paid <= 0 || level >= CAP || enemy < 0) return 0;
        int pilot = remainder < paid ? level - 1 : level;
        if (pilot < 0) return 0;
        int kills = Math.min(48, 8 + 5 * Math.max(0, pilot - 11));
        int gap = enemy - pilot;
        int percent = gap < 0 ? Math.max(0, 100 + 20 * gap) : 100 + 15 * Math.min(4, gap);
        int floor = (int) ((XP_V57[pilot] * percent + 100 * kills - 1) / (100 * kills));
        return Math.max(catchUpXp(level, remainder, enemy, paid), floor - paid);
    }

    static final String RELEVEL_KEY = "v57_xp_relevel";

    /** {level, curXp} for a total XP on a table (level capped at CAP). */
    public static long[] levelOf(long total, long[] t) {
        int lv = 0;
        while (lv < CAP && total >= t[lv]) { total -= t[lv]; lv++; }
        return new long[] {lv, lv >= CAP ? 0 : total};
    }

    /** Total XP a level + progress stands for on a table. */
    public static long totalOf(int level, long cur, long[] t) {
        long sum = Math.max(0, cur);
        for (int i = 0; i < Math.min(CAP, level); i++) sum += t[i];
        return sum;
    }

    /**
     * Save load (ModSave.sanitize), once per profile: the save's total XP is kept and its level is recomputed on the v57
     * table (old L14 -> L22). Skipped in test mode (it sets its own level). The level never goes down.
     */
    public static void relevel(PlayerInfo pi) {
        try {
            if (pi == null || ModTestMode.on) return;
            SharedPreferences p = ModQol.prefs();
            if (p == null || p.getBoolean(RELEVEL_KEY, false)) return;
            if (!p.edit().putBoolean(RELEVEL_KEY, true).commit()) return;   // flag first: a throw below can never re-level twice
            int old = pi.level;
            long[] nw = levelOf(totalOf(old, pi.curXp, xpCapOld()), xpCap());
            if (nw[0] > old) {
                pi.level = (int) nw[0];
                pi.curXp = nw[1];
                pi.init();
                pi.levelPourc = pi.nextLevelXp > 0 ? pi.curXp * 100f / pi.nextLevelXp : 0;
                try { PlayerShip.instance().level = pi.level; } catch (Throwable t) { /* ship not built yet: init() at spawn */ }
                try { fr.testudo.spacecorsair.game.achievements.AchievementEventListener.onLevelUp(pi.level); } catch (Throwable t) { /* achievements catch up on the next level */ }
                // The flag above is already on disk: a pack restart at launch never reaches the normal save.
                // Inventory first: refundIndustrials may just have moved hulls out of the pilot and credits into it.
                fr.testudo.spacecorsair.storage.StorageManager sm = fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE.storageManager;
                if (!ModPrologue.blockSave()) {
                    sm.getInventoryStorage().save();
                    sm.getPlayerInfoStorage().save();
                }
                ModQol.post(ModLang.fmt("New leveling curve: your XP now puts you at level {0} (was {1}).", pi.level, old));
            }
        } catch (Throwable t) {
            // flag already set: the save keeps whatever was applied
        }
    }

    /** Stock base hull L0-23 (XpBuilder.PLAYER_SHIP_LIFE), then +7% per level like the enemy curve. */
    public static int[] shipLife() {
        int[] stock = {300, 350, 400, 450, 500, 550, 600, 650, 700, 800, 900, 1100, 1300, 1600, 1900, 2500, 3000, 3700, 4500, 5600, 6600, 8000, 9200, 10100};
        int[] t = new int[CAP + 1];
        for (int i = 0; i <= CAP; i++) t[i] = i < stock.length ? stock[i] : (int) Math.round(10100 * Math.pow(1.07, i - 23));
        return t;
    }

    /** Stock sector / mission level (0-16) on the v34 scale (0-40): early sectors keep their levels, the top region is 34-40. */
    public static int lvl(int stock) {
        if (stock <= 4) return Math.max(0, stock);
        return Math.min(CAP, 4 + (stock - 4) * 3);
    }

    private static boolean booted;

    /** Rescales every sector's level band once (LevelId.levelMin / levelMax are final fields; set by reflection). */
    public static void boot() {
        if (booted) return;
        booted = true;
        try {
            Field mn = LevelId.class.getDeclaredField("levelMin"), mx = LevelId.class.getDeclaredField("levelMax");
            mn.setAccessible(true);
            mx.setAccessible(true);
            for (LevelId id : LevelId.values()) {
                if (id == LevelId.GALACTIC_ARENA || id == LevelId.FFA_THE_PLAYER_PAY) continue;
                int a = id.levelMin, b = id.levelMax;
                mn.setInt(id, lvl(a));
                mx.setInt(id, lvl(b));
                range(id, a, b);
            }
        } catch (Throwable t) {
            // sectors keep the stock bands
        }
        ships();
    }

    /** v57c (owner 2026-11-19): highest ship unlock level. */
    public static final int SHIP_LEVEL_CAP = 32;

    /**
     * v57c: ship unlock levels were on the stock 0-17 scale; now on the 0-40 world like sectors (lvl), with the top
     * compressed so the last ships unlock at 32 (owner: never 40): stock 12-17 -> 27-32.
     */
    public static int shipLevel(int stock) {
        if (stock <= 11) return lvl(stock);
        return Math.min(SHIP_LEVEL_CAP, 15 + stock);
    }

    /** v57c hook (hooks57c, start of SpaceObjectType.canEquip): a ship the pilot already owns stays flyable after its unlock level moved up. */
    public static boolean ownedShip(fr.testudo.spacecorsair.business.loot.SpaceObjectType t) {
        try {
            return t != null && fr.testudo.spacecorsair.business.loot.SpaceObjectType.ALL_SHIPS.contains(t) && ObjectRegistry.INSTANCE.game.playerInfo.availShips.contains(t);
        } catch (Throwable e) {
            return false;
        }
    }

    /**
     * v57c-f: original ships with fixed unlock levels / prices (owner 2026-11-19). Police ship and Megatron: owner levels;
     * non-faction ships priced below the faction ships of the same class and level (owner 03:26); alien ships: owner prices,
     * levels set for their class (they were L0 / 1,000 placeholders). Level -1 = stock level through shipLevel.
     */
    static final String[] SHIP_FIX = {"policeShip", "megatronShip", "condorPlayerShip", "hullBreaker", "corvette", "alienRat", "alienUfo", "alienBlatte"};
    static final int[] SHIP_FIX_LV = {12, 20, -1, -1, -1, 10, 19, 28},
        SHIP_FIX_PRICE = {140000, 500000, 45000, 110000, 480000, 30000, 250000, 1300000};

    /** v57c: the original (non-mod) player ships get their unlock level on the new scale; police ship and Megatron repriced. */
    private static void ships() {
        try {
            Field mn = fr.testudo.spacecorsair.business.economy.Price.class.getDeclaredField("min"),
                mx = fr.testudo.spacecorsair.business.economy.Price.class.getDeclaredField("max");
            mn.setAccessible(true);
            mx.setAccessible(true);
            for (fr.testudo.spacecorsair.business.loot.SpaceObjectType t : fr.testudo.spacecorsair.business.loot.SpaceObjectType.ALL_SHIPS) {
                try {
                    if (t == null || t.getGearSpec() == null) continue;
                    ModShips.Hull hl = ModShips.hull(t);
                    if (hl != null) {   // v57f: the shop price follows ModShips (the SpaceObjectType constants were baked in by an old hook)
                        fr.testudo.spacecorsair.business.economy.Price pr = t.getObjectPrice();
                        if (!hl.dev && pr != null && !pr.inapp && pr.min != hl.price) { mn.setInt(pr, hl.price); mx.setInt(pr, hl.price); pr.current = hl.price; }
                        continue;
                    }
                    int fix = -1;
                    for (int i = 0; i < SHIP_FIX.length; i++) if (SHIP_FIX[i].equals(t.name())) fix = i;
                    if (fix < 0 && t.name().startsWith("alien")) continue;
                    fr.testudo.spacecorsair.business.loot.stuff.GearSpec g = t.getGearSpec();
                    g.level = fix >= 0 && SHIP_FIX_LV[fix] >= 0 ? SHIP_FIX_LV[fix] : shipLevel(g.level);
                    if (fix >= 0) {
                        fr.testudo.spacecorsair.business.economy.Price pr = t.getObjectPrice();
                        mn.setInt(pr, SHIP_FIX_PRICE[fix]);
                        mx.setInt(pr, SHIP_FIX_PRICE[fix]);
                        pr.current = SHIP_FIX_PRICE[fix];
                    }
                } catch (Throwable t1) {
                    // this ship keeps its stock level / price
                }
            }
        } catch (Throwable t) {
            // stock levels and prices
        }
    }

    /** v57 (leveling P4): the hyperdrive jump text (LevelId.levelRange) was built from the stock band; rebuilt with the new one. */
    private static void range(LevelId id, int stockMin, int stockMax) {
        try {
            Field r = LevelId.class.getDeclaredField("levelRange");
            r.setAccessible(true);
            String s = (String) r.get(id), tail = " " + stockMin + " - " + stockMax;
            if (s == null || !s.endsWith(tail)) return;
            r.set(id, s.substring(0, s.length() - tail.length()) + " " + id.levelMin + " - " + id.levelMax);
        } catch (Throwable t) {
            // keep the stock text
        }
    }

    static int playerLevel() {
        try { return ObjectRegistry.INSTANCE.game.playerInfo.level; } catch (Throwable t) { return 0; }
    }

    // ------------------------------------------------------------------ industrials (F1/F2)
    /** Save load: owned industrial hulls are removed and refunded at 100% of their price. Gear is per pilot, so it stays fitted. */
    public static void refundIndustrials(PlayerInfo pi) {
        try {
            int total = 0;
            java.util.ArrayList<fr.testudo.spacecorsair.business.loot.SpaceObjectType> gone = new java.util.ArrayList<fr.testudo.spacecorsair.business.loot.SpaceObjectType>();
            for (fr.testudo.spacecorsair.business.loot.SpaceObjectType t : pi.availShips) {
                ModShips.Hull h = ModShips.hull(t);
                if (h == null || h.cls != ModShips.INDUSTRIAL) continue;
                gone.add(t);
                total += h.price;
            }
            if (total <= 0) return;
            ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.addCredit(total);   // credit first: a failure keeps the hulls
            pi.availShips.removeAll(gone);
            ModQol.post(ModLang.tr("Industrial ship retired. Refund: ") + total + " cr. " + ModLang.tr("Fitted gear stays on your pilot."));
        } catch (Throwable t) {
            // keep the save as it is
        }
    }

    private static final WeakHashMap<Object, ModShips.Hull> freighters = new WeakHashMap<Object, ModShips.Hull>();
    private static final java.util.HashMap<String, Drawable> freighterArts = new java.util.HashMap<String, Drawable>();

    /** Smali hook: TransportCivilShip.initLevelConfig. Half the transports fly as a retired industrial hull. */
    public static void freighter(TransportCivilShip c) {
        try {
            freighters.remove(c);
            if (Math.random() < 0.5) return;
            java.util.ArrayList<ModShips.Hull> l = new java.util.ArrayList<ModShips.Hull>();
            for (ModShips.Hull h : ModShips.HULLS) if (h != null && h.cls == ModShips.INDUSTRIAL) l.add(h);
            if (!l.isEmpty()) freighters.put(c, l.get((int) (Math.random() * l.size())));
        } catch (Throwable t) {
            // stock transport
        }
    }

    /** Smali hook: TransportCivilShip.getDrawableObject. */
    public static Drawable freighterArt(TransportCivilShip c, Drawable stock) {
        ModShips.Hull h = freighters.get(c);
        if (h == null) return stock;
        Drawable d = freighterArts.get(h.art);
        if (d == null) {
            Texture tex = ModArt.texture(h.art);
            if (tex == null) return stock;
            d = new ModArt.Art(new Vector2(h.size, h.size), tex, false);
            freighterArts.put(h.art, d);
        }
        return d;
    }

    // ------------------------------------------------------------------ economy
    /** Kill bounty before the elite / boss factor (sim/econ_sim.py fit: 355.5 x (lv+1)^1.2). */
    public static float bounty(int lv) {
        lv = Math.max(0, Math.min(CAP, lv));
        return 355.5f * (float) Math.pow(lv + 1, 1.2);
    }

    /** G3 rare salvage odds and amounts (x kill credits) for normal, elite, boss kills: from tools/sim/econ_sim.py (check.sh compares them). */
    public static final float[] RARE_P = {0.04f, 0.25f, 1.0f}, RARE_K = {12.5f, 2.0f, 0.5f};

    /** G3 rare loot: a kill can drop rare salvage worth several bounties; mean value = the sim's loot share of the kill. */
    public static void rareSalvage(Ennemis e, int bounty) {
        if (ModAegisDrones.isDrone(e)) return;   // v43a-6: drones are a skill, not ships: no loot, parts, salvage or bounty
        try {
            boolean boss = ModBoss.isBoss(e) || e.xp >= 500;
            int c0 = boss ? 2 : e.elite ? 1 : 0;
            float p = RARE_P[c0], k = RARE_K[c0];
            if (Math.random() >= p) return;
            int c = Math.max(1, Math.round(bounty * k));
            ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.addCredit(c);
            ModV35.addParts(1, e);   // v35: rare salvage carries a refit part
            Element at = fr.testudo.spacecorsair.engine.GameThread.isElementVisible(e) ? e : ObjectRegistry.INSTANCE.playerShip;
            ObjectRegistry.INSTANCE.game.currentLevel.toAddDrawOnly.add(
                fr.testudo.spacecorsair.business.factory.GamePools.newGoldMessage().init("+" + c + " c " + ModLang.tr("RARE SALVAGE"), at));
        } catch (Throwable t) {
            // never break a kill
        }
    }

    /**
     * B3 death fee (owner): about 2 same-level kills, capped so 3 deaths cost at most 15% of the hour's income.
     * v37 (owner: "make it actually limit something"): the sim's income is always ~80 bounties/h, so a cap on it never binds.
     * The cap now uses the player's real income over the last 60 minutes of play (credits gained, any source); minutes not
     * yet tracked count at the sim's rate (ModV35.income). It binds once real income is under ~40 bounties/h.
     */
    public static int deathFee(int lv) {
        return deathFee(lv, hourlyIncome(lv));
    }

    public static int deathFee(int lv, float hourly) {
        float b = bounty(lv);
        return Math.max(0, Math.round(Math.min(2f * b, 0.15f * hourly / 3f)));
    }

    static final int WINDOW = 60;                       // minutes of play
    private static long[] perMin;                       // credits gained per play minute (ring)
    private static int ring, tracked;                   // next slot, minutes tracked (<= 60)
    private static long cur, lastCredit = -1, lastMs, minMs;

    /** Real income over the last hour of play; untracked minutes at the sim rate. */
    public static float hourlyIncome(int lv) {
        loadIncome();
        long sum = cur;
        for (long v : perMin) sum += v;
        return sum + (WINDOW - tracked) / (float) WINDOW * ModV35.income(lv);
    }

    private static void loadIncome() {
        if (perMin != null) return;
        perMin = new long[WINDOW];
        try {
            SharedPreferences p = ModQol.prefs();
            if (p == null) return;
            String[] f = p.getString("v37_income", "").split(",");
            tracked = Math.min(WINDOW, p.getInt("v37_income_n", 0));
            ring = Math.max(0, Math.min(WINDOW - 1, p.getInt("v37_income_i", 0)));
            for (int k = 0; k < WINDOW && k < f.length; k++) if (f[k].length() > 0) perMin[k] = Long.parseLong(f[k]);
        } catch (Throwable t) {
            perMin = new long[WINDOW];
            tracked = 0;
        }
    }

    /** ModLive.frame, once per game frame: credit gains counted per minute of play (paused time does not count). */
    static void incomeTick(long now) {
        try {
            if (now - lastMs < 1000) return;
            long dt = lastMs == 0 ? 0 : Math.min(2000, now - lastMs);
            lastMs = now;
            loadIncome();
            long c = ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.getCredit();
            if (lastCredit >= 0 && c > lastCredit) cur += c - lastCredit;
            lastCredit = c;
            minMs += dt;
            if (minMs < 60000) return;
            minMs = 0;
            perMin[ring] = cur;
            cur = 0;
            ring = (ring + 1) % WINDOW;
            tracked = Math.min(WINDOW, tracked + 1);
            SharedPreferences p = ModQol.prefs();
            if (p == null) return;
            StringBuilder b = new StringBuilder();
            for (int k = 0; k < WINDOW; k++) b.append(k > 0 ? "," : "").append(perMin[k]);
            p.edit().putString("v37_income", b.toString()).putInt("v37_income_n", tracked).putInt("v37_income_i", ring).commit();
        } catch (Throwable t) {
            // the fee falls back to the sim rate
        }
    }

    /** Level bonus above L17: +1% shield regen per level. */
    public static float levelShield() {
        return levelShield(playerLevel());
    }

    public static float levelShield(int lv) {
        return 1.0f + 0.01f * Math.max(0, Math.min(CAP, lv) - 17);
    }

    // ------------------------------------------------------------------ pilot stats
    public static final int STAT_CAP = 1000, SOFT_CAP = 800, STAT_LEVEL = 10;

    /** ATK = DEF = REA from level: 0 below L10, linear to 800 at L40. */
    public static int statBase(int lv) {
        if (lv < STAT_LEVEL) return 0;
        return Math.round(SOFT_CAP * Math.min(CAP - STAT_LEVEL, lv - STAT_LEVEL) / (float) (CAP - STAT_LEVEL));
    }

    /** Storyline share of the last 200: integer split over the factions (4 x 29 + 3 x 28 for 7). */
    public static int storyBonus(int done) {
        int n = ModRepData.KEYS.length, total = 0;
        for (int i = 0; i < Math.min(done, n); i++) total += (STAT_CAP - SOFT_CAP) / n + (i < (STAT_CAP - SOFT_CAP) % n ? 1 : 0);
        return total;
    }

    /** Called when a faction's storyline finale completes (ModFaction.complete). */
    public static void storyDone(String key) {
        SharedPreferences p = ModQol.prefs();
        if (p != null) p.edit().putBoolean("v34_story_" + key, true).commit();
    }

    static int storiesDone() {
        SharedPreferences p = ModQol.prefs();
        if (p == null) return 0;
        int n = 0;
        for (String k : ModRepData.KEYS) if (p.getBoolean("v34_story_" + k, false)) n++;
        return n;
    }

    public static int playerStat() {
        return Math.min(STAT_CAP, statBase(playerLevel()) + storyBonus(storiesDone()));
    }

    /** Per enemy: {tech tier 1-4, pilot stat}. Pooled enemies are re-keyed on every scale(). */
    private static final WeakHashMap<Element, int[]> state = new WeakHashMap<Element, int[]>();

    public static int stat(Element e) {
        if (e == null) return 0;
        if (e.isPlayer) return playerStat();
        int[] s = state.get(e);
        if (s != null) return s[1];
        return statBase(e.getLevel());
    }

    public static int tier(Element e) {
        int[] s = e == null ? null : state.get(e);
        return s == null ? 1 : s[0];
    }

    /** Damage multiplier from pilot stats; DEF cuts base damage only once it leads ATK by 250. */
    public static float pilot(int atk, int def) {
        float bonus = 1.0f + Math.max(0, atk - 0.75f * def) / 1000f;
        float cut = Math.max(0f, Math.min(0.3f, (def - atk - 250) / 1000f * 0.4f));
        return bonus * (1.0f - cut);
    }

    /** REA dodge chance (0..0.25) of the player against an elite, boss or flagship attacker. */
    public static float dodge(int reaTarget, int reaAttacker) {
        return Math.max(0f, Math.min(0.25f, (reaTarget - reaAttacker) / 20f / 100f));
    }

    public static boolean difficult(Element e) {
        if (e instanceof GuardianCivilShip) return ModCapitals.cap(e) != null;
        if (!(e instanceof Ennemis)) return false;
        return ((Ennemis) e).elite || ModBoss.isBoss(e);
    }

    // ------------------------------------------------------------------ enemy curve
    public static final float[] TIER_F = {1.0f, 1.0f, 1.15f, 1.3f, 1.5f};

    /** Req 3 hull class factor (ModShips class index): frigate 0.6, battleship 3.0 (owner); destroyer 1, cruiser 1.6, BC 2.2, capital 5, titan 8 [P]. */
    public static float classFactor(int cls) {
        switch (cls) {
            case ModShips.FRIGATE: return 0.6f;
            case ModShips.DESTROYER: return 1.0f;
            case ModShips.CRUISER: return 1.6f;
            case ModShips.BATTLECRUISER: return 2.2f;
            case ModShips.BATTLESHIP: return 3.0f;
            case ModShips.CAPITAL: return 5.0f;
            case ModShips.TITAN: return 8.0f;
            default: return 1.0f;
        }
    }

    /** v42 (owner 2026-11-03 23:29, class split from the v37 sim): enemy damage gets 40% of the class step. */
    public static final float DMG_SPLIT = 0.40f, SHIELD_SPLIT = 0.35f;

    public static float dmgClass(int cls) {
        return cls < 0 ? 1f : 1f + DMG_SPLIT * (classFactor(cls) - 1f);
    }

    /** ... and big-ship shields 35% of it (hull keeps the full class factor). */
    public static float shieldClass(int cls) {
        return cls < 0 ? 1f : 1f + SHIELD_SPLIT * (classFactor(cls) - 1f);
    }

    /** Fallback class (x1) for enemies with no class of their own (turrets, unknown types). */
    static final int STOCK_CLASS = ModShips.DESTROYER;

    /**
     * v37 (owner): each stock enemy type gets a class, spread over frigate..capital in drawn-size order:
     * Taupe 40, Basic 50 = frigate; Defensor 70, Rat 80 = destroyer; Ufo 140 = cruiser; Frelon 190 = battlecruiser;
     * Albatros 512 = battleship; Blatte 600 = capital. Turrets are structures (-1: stock hull kept). Exact classes only: ModFleet hulls keep their own rule.
     */
    public static int stockClass(Element e) {
        if (e == null) return -1;
        Class<?> c = e.getClass();
        if (c == fr.testudo.spacecorsair.business.ennemis.TaupeShip.class || c == fr.testudo.spacecorsair.business.ennemis.BasicEnnemyShip.class) return ModShips.FRIGATE;
        if (c == fr.testudo.spacecorsair.business.ennemis.DefensorShip.class || c == fr.testudo.spacecorsair.business.ennemis.AlienRat.class) return ModShips.DESTROYER;
        if (c == fr.testudo.spacecorsair.business.ennemis.UfoAlienShip.class) return ModShips.CRUISER;
        if (c == fr.testudo.spacecorsair.business.ennemis.FrelonShip.class) return ModShips.BATTLECRUISER;
        if (c == fr.testudo.spacecorsair.business.ennemis.Albatros.class) return ModShips.BATTLESHIP;
        if (c == fr.testudo.spacecorsair.business.ennemis.AlienBlatte.class) return ModShips.CAPITAL;
        return -1;
    }

    /**
     * Req 3 / C2 base curve: the destroyer hull at a stock table level = mean of the two destroyer-class stock rows
     * (AlienRat, Ufo stock rows; the size-reference pair). Stock rows already carry size, so hull = this base x class factor, not stock hull x class factor.
     */
    public static float baseHull(int stockLv) {
        try {
            fr.testudo.spacecorsair.business.ennemis.EnnemisSpec[] r = fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel.alienRatSpec,
                u = fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel.UfoSpec;
            int i = Math.max(0, Math.min(Math.min(r.length, u.length) - 1, stockLv));
            return (r[i].life + u[i].life) / 2f;
        } catch (Throwable t) {
            return -1f;
        }
    }

    /** Re-tier an enemy: damage, shield and fire rate move by TIER_F[to] / TIER_F[from]. */
    static void retier(Ennemis e, int from, int to) {
        float k = TIER_F[to] / TIER_F[from];
        if (k == 1.0f) return;
        e.bulletDamage *= k;
        gunsMul(e, k);
        e.milleSecBetweenShots = (long) (e.milleSecBetweenShots / k);
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) {
            fr.testudo.spacecorsair.business.player.Shield sh = ((fr.testudo.spacecorsair.business.ennemis.FrelonShip) e).shield;
            if (sh != null) { sh.capacity *= k; sh.currentValue = sh.capacity; }
        }
    }

    /** Level curve past the stock tables (L15 row x 1.07 per level). */
    public static float curve(int lv) {
        return (float) Math.pow(1.07, Math.max(0, Math.min(CAP, lv) - 15));
    }

    private static int want = -1;

    /** Smali hook at the start of every EnnemisFactory.newX(level): the factory clamps the level to its table, this keeps the real one. */
    public static void want(int lv) {
        want = lv;
    }

    /** Smali hook at the end of every stock initLevelConfig (stats from the spec row are set). */
    public static void scale(Ennemis e) {
        try {
            int cls = stockClass(e), stockLv = e.level;
            float base = cls >= 0 ? baseHull(e.level) : -1f;   // e.level is still the stock table level here
            if (base > 0) {
                e.maxLife = base * classFactor(cls);
                e.life = e.maxLife;
            }
            if (want > e.level) {
                e.level = Math.min(CAP, want);
                e.levelStr = String.valueOf(e.level);
            }
            want = -1;
            int lv = e.getLevel();
            int t = Math.max(1, Math.min(4, 1 + lv / 12 + (int) Math.floor(Math.random() * 3) - 1));
            state.put(e, new int[] {t, statBase(lv)});
            float c = curve(lv);   // the class factor is in the hull above (req 3: class factor = hull)
            e.maxLife *= c;
            e.life = e.maxLife;
            e.xp = Math.round(e.xp * curve(lv));   // XP keeps pace with the +5% per level XP table
            e.bulletDamage *= c;
            gunsMul(e, c);   // audit F16: turret cannons follow the curve too
            try { float dc = dmgClass(ModV35.enemyClass(e)); e.bulletDamage *= dc; gunsMul(e, dc); } catch (Throwable th2) { /* class unknown: x1 */ }   // v42 class split
            if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) {
                fr.testudo.spacecorsair.business.player.Shield sh = ((fr.testudo.spacecorsair.business.ennemis.FrelonShip) e).shield;
                if (sh != null) { sh.capacity *= c; sh.currentValue = sh.capacity; }
            }
            retier(e, 1, t);
            stockLvOf.put(e, stockLv);
            giveShield(e, stockLv, lv);   // v37: battlecruisers and up carry a shield
            syncBeam(e);   // audit F16: the UFO / Blatte beam copied the raw row before this hook
        } catch (Throwable th) {
            // stock stats
        }
    }

    // ------------------------------------------------------------------ v37 default shields on big enemies (owner 2026-10-30)
    /**
     * Battlecruisers and up (by ModV35.enemyClass) carry a shield: the level-matched player shield (stock decent shield of
     * that table level) x class factor x level curve [P curve, so it keeps pace with the hull]. It regenerates at one steady
     * rate at all times (no delay, from zero too), 15% slower while the player hit it in the last 3 s. Frelons keep their own.
     */
    private static final WeakHashMap<Element, Integer> stockLvOf = new WeakHashMap<Element, Integer>();
    static final class Sh { float cap, cur, rate; long last, hit = -UNDER_FIRE_MS; }

    /** FX batch 2 (read only): charge share of this ship's mod shield, -1 = none. */
    static float shieldFrac(Element e) {
        Sh h = e == null ? null : bigShield.get(e);
        return h == null || h.cap <= 0 ? -1 : Math.max(0, h.cur) / h.cap;
    }

    /** v43a-17 (Phoenix Lance): the mod shield of this ship still holds charge. */
    static boolean shieldUp(Element e) {
        Sh h = e == null ? null : bigShield.get(e);
        return h != null && h.cap > 0 && h.cur > 0;
    }

    /** v43a-17: 0 regular, 1 elite, 2 boss (Req 3 factors), from the per-spawn state. */
    static int rank(Element e) {
        int[] s = e == null ? null : state.get(e);
        return s != null && s.length > 2 ? s[2] : 0;
    }
    static final WeakHashMap<Element, Sh> bigShield = new WeakHashMap<Element, Sh>();
    static final float UNDER_FIRE = 0.85f;
    static final long UNDER_FIRE_MS = 3000;

    static void giveShield(Ennemis e, int stockLv, int lv) { giveShield(e, stockLv, lv, e.elite); }

    static void giveShield(Ennemis e, int stockLv, int lv, boolean eliteUp) {
        bigShield.remove(e);
        int cls = ModV35.enemyClass(e);
        int sc = stockClass(e);
        if (sc >= 0 && eliteUp) cls = Math.min(ModShips.TITAN, sc + 1);   // elites: one class up
        if (cls < ModShips.BATTLECRUISER || e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) return;
        float[] cr = shieldStats(stockLv, lv, cls);
        if (cr == null) return;
        Sh h = new Sh();
        h.cap = h.cur = cr[0];
        h.rate = cr[1];
        bigShield.put(e, h);
    }

    /** {capacity, regen per second} for a big enemy at a stock table level / v34 level and class, or null. */
    public static float[] shieldStats(int stockLv, int lv, int cls) {
        try {
            fr.testudo.spacecorsair.business.loot.stuff.shield.ShieldSpec[] t = fr.testudo.spacecorsair.business.loot.stuff.shield.ShieldSpecBuilder.decentShieldSpecByLevel;
            fr.testudo.spacecorsair.business.loot.stuff.shield.ShieldSpec sp = t[Math.max(0, Math.min(t.length - 1, stockLv))];
            float k = shieldClass(cls) * curve(lv);   // v42 owner: shields take 35% of the class step
            return new float[]{sp.capacity * k, sp.reloadBySec * k};
        } catch (Throwable th) {
            return null;
        }
    }

    /** Regen at {@code now}: one rate always, x0.85 within 3 s of a player hit. */
    public static float regen(float rate, float dtSec, long sinceHitMs) {
        return rate * dtSec * (sinceHitMs < UNDER_FIRE_MS ? UNDER_FIRE : 1.0f);
    }

    /** Lazy regen up to {@code now} (also off-screen: credited on the next draw or hit). */
    private static Sh charge(Element e, long now) {
        Sh h = bigShield.get(e);
        if (h == null) return null;
        if (h.last > 0 && now > h.last) h.cur = Math.min(h.cap, h.cur + regen(h.rate * ModDimension.shieldMult(e), (now - h.last) / 1000f, now - h.hit));   // v67: shifted Kre'tari +75%
        h.last = now;
        return h;
    }

    /** ModLive.under, every frame per drawn element. */
    static void shieldTick(Element e, long now) {
        charge(e, now);
    }

    /** ModLive.hit: the shield takes the damage first. */
    private static int shLogs;

    static float shieldAbsorb(Element target, float dmg, Projectile p) {
        if (dmg <= 0) return dmg;
        long now = System.currentTimeMillis();
        Sh h = charge(target, now);
        if (h == null) return dmg;
        if (p != null && p.sender != null && p.sender.isPlayer) h.hit = now;
        float a = Math.min(dmg, h.cur);
        h.cur -= a;
        if (shLogs < 8 && p != null && p.sender != null && p.sender.isPlayer) { shLogs++; ModDev.ev("shield", target.getClass().getSimpleName() + " absorbed " + Math.round(a) + " of " + Math.round(dmg) + ", left " + Math.round(h.cur) + "/" + Math.round(h.cap)); }
        return dmg - a;
    }

    /** ModLive.over: a faint shell that dims with the charge. */
    static void shieldDraw(Element e, float side) {
        ModPoliceTitan.overShell(e, side);
        Sh h = bigShield.get(e);
        if (h != null && h.cap > 0) ModShipFx.npcShield(e, side, Math.max(0, h.cur) / h.cap);   // FX batch 1 #1: ripple and break wave
        if (h == null || h.cap <= 0 || h.cur <= 0) return;
        float f = h.cur / h.cap, w = side * 1.15f;
        ModFx.spr("shield_shell", e.position.x, e.position.y, w, w, 0, 0.45f, 0.75f, 1.0f, 0.12f + 0.25f * f, true);
    }

    /** Smali hook at the end of Ennemis.setElite: hull x2.5, damage x1.5, +1 tier, +150 pilot stats (once per spawn). */
    // ------------------------------------------------------------------ audit F16 (owner 2026-11-17): every enemy stat follows the curve once
    /** Turret cannons (EnnemisCanon) keep their own damage, copied from the raw stock row: they move with bulletDamage. */
    static void gunsMul(Ennemis e, float k) {
        if (k == 1.0f || e == null) return;
        fr.testudo.spacecorsair.business.ennemis.EnnemisCanon[] cs = null;
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.Albatros) {
            fr.testudo.spacecorsair.business.ennemis.Albatros a = (fr.testudo.spacecorsair.business.ennemis.Albatros) e;
            cs = new fr.testudo.spacecorsair.business.ennemis.EnnemisCanon[] {a.canonCenter, a.canonProue, a.canonPoupe};
        } else if (e instanceof fr.testudo.spacecorsair.business.ennemis.DefensorShip) {
            cs = new fr.testudo.spacecorsair.business.ennemis.EnnemisCanon[] {((fr.testudo.spacecorsair.business.ennemis.DefensorShip) e).canonCenter};
        }
        if (cs == null) return;
        for (fr.testudo.spacecorsair.business.ennemis.EnnemisCanon c : cs) if (c != null) c.shootDamage = Math.max(1, Math.round(c.shootDamage * k));
    }

    /** The UFO / Blatte beam (private fakeProjectile) carries bulletDamage, as the game's own setElite sets it. */
    static void syncBeam(Ennemis e) {
        try {
            for (Class<?> k = e.getClass(); k != null && k != Ennemis.class; k = k.getSuperclass()) {
                java.lang.reflect.Field f;
                try { f = k.getDeclaredField("fakeProjectile"); } catch (NoSuchFieldException nf) { continue; }
                f.setAccessible(true);
                Object b = f.get(e);
                if (b instanceof fr.testudo.spacecorsair.business.projectiles.LaserBeam) ((fr.testudo.spacecorsair.business.projectiles.LaserBeam) b).damage = e.bulletDamage;
                return;
            }
        } catch (Throwable t) {
            // keeps its beam
        }
    }

    /** Elites whose stock setElite factors (applied after ModV34.elite) are still on them. */
    private static final java.util.ArrayList<Ennemis> stockElite = new java.util.ArrayList<Ennemis>();

    /** Stock setElite factors per type (smali): hull, damage, time between shots (1 = none). */
    static float[] stockEliteFactors(Ennemis e) {
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.AlienBlatte) return new float[] {4.0f, 3.0f, 0.6f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.AlienRat) return new float[] {3.0f, 3.0f, 0.6f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.UfoAlienShip) return new float[] {3.0f, 2.0f, 0.6f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.AlienTourelle) return new float[] {3.0f, 1.3f, 0.3f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.FixedTourelle) return new float[] {3.0f, 1.3f, 0.3f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.RocketTourelle) return new float[] {3.0f, 1.0f, 0.8f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.Albatros) return new float[] {3.0f, 1.7f, 1.0f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.DefensorShip) return new float[] {3.0f, 1.7f, 1.0f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) return new float[] {3.0f, 1.5f, 0.8f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.TaupeShip) return new float[] {3.0f, 1.7f, 1.0f};
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.BasicEnnemyShip) return new float[] {4.0f, 1.3f, 1.0f};
        return null;
    }

    /** ModCaps.tick: takes the game's own elite hull / damage / fire-rate / Frelon-shield factors back off, so an elite is
     *  the mod's elite (hull x2.5, damage x1.5, +1 tier, class step) on the curve once. XP, speed and radar size stay. */
    static void settleElites() {
        Ennemis[] list;
        synchronized (stockElite) {
            if (stockElite.isEmpty()) return;
            list = stockElite.toArray(new Ennemis[0]);
            stockElite.clear();
        }
        for (Ennemis e : list) {
            try {
                float[] f = stockEliteFactors(e);
                if (f == null || !e.elite || ModPolice.isPolice(e)) continue;   // fix list 6A (owner 2026-11-17): police keep the stock elite factors
                float frac = e.maxLife > 0 ? e.life / e.maxLife : 1;
                e.maxLife /= f[0];
                e.life = e.maxLife * frac;
                e.bulletDamage /= f[1];
                if (f[2] != 1.0f) e.milleSecBetweenShots = (long) (e.milleSecBetweenShots / f[2]);
                if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) {
                    fr.testudo.spacecorsair.business.player.Shield sh = ((fr.testudo.spacecorsair.business.ennemis.FrelonShip) e).shield;
                    if (sh != null) { sh.capacity /= 2.0f; sh.currentValue = sh.capacity; }
                }
                if (e instanceof fr.testudo.spacecorsair.business.ennemis.DefensorShip) {   // its turret's burst gap x0.7
                    fr.testudo.spacecorsair.business.ennemis.EnnemisCanon c = ((fr.testudo.spacecorsair.business.ennemis.DefensorShip) e).canonCenter;
                    if (c != null) c.timeBewteenRafaleInMilli = Math.round(c.timeBewteenRafaleInMilli / 0.7f);
                }
                syncBeam(e);
            } catch (Throwable t) {
                // keeps the stacked factors
            }
        }
    }

    public static void elite(Ennemis e) {
        try {
            int[] s = state.get(e);
            if (s == null) { s = new int[] {1, statBase(e.getLevel())}; state.put(e, s); }
            if (s.length > 2) return;
            int t = Math.min(4, s[0] + 1);
            state.put(e, new int[] {t, Math.min(STAT_CAP, s[1] + 150), 1});
            e.maxLife *= 2.5f;
            e.life = e.maxLife;
            e.bulletDamage *= 1.5f;
            gunsMul(e, 1.5f);
            synchronized (stockElite) { stockElite.add(e); }   // audit F16: the game's own elite factors follow this call; undone next frame
            retier(e, s[0], t);
            // v37 (owner): an elite stock enemy is one class bigger: hull class step, and a shield from battlecruiser up
            int c = stockClass(e);
            if (c >= 0 && c < ModShips.TITAN) {
                e.maxLife *= classFactor(c + 1) / classFactor(c);
                e.life = e.maxLife;
                Integer sl = stockLvOf.get(e);
                giveShield(e, sl != null ? sl : e.getLevel(), e.getLevel());
            }
        } catch (Throwable th) {
            // stock elite
        }
    }

    /**
     * Req 3 boss factors: hull x15, damage x2, tier T4, +300 pilot stats (clamped). Replaces the elite factors the stock
     * setElite applied; ModBoss then applies its per-boss overrides.
     */
    public static void boss(Ennemis e) {
        try {
            int[] s = state.get(e);
            int t = s == null ? 1 : s[0], st = s == null ? statBase(e.getLevel()) : s[1];
            if (s != null && s.length > 2 && s[2] == 1) {   // undo the elite factors
                e.maxLife /= 2.5f;
                e.bulletDamage /= 1.5f;
                gunsMul(e, 1 / 1.5f);
                st -= 150;
                // audit A2 (owner): boss = exactly x15; undo the elite class step and the elite shield
                int c = stockClass(e);
                if (c >= 0 && c < ModShips.TITAN) {
                    e.maxLife /= classFactor(c + 1) / classFactor(c);
                    Integer sl = stockLvOf.get(e);
                    giveShield(e, sl != null ? sl : e.getLevel(), e.getLevel(), false);
                }
            }
            if (s != null && s.length > 2 && s[2] == 2) return;
            state.put(e, new int[] {4, Math.min(STAT_CAP, st + 300), 2});
            e.maxLife *= 15f;
            e.life = e.maxLife;
            e.bulletDamage *= 2f;
            gunsMul(e, 2f);
            syncBeam(e);
            retier(e, t, 4);
        } catch (Throwable th) {
            // stock boss
        }
    }

    // ------------------------------------------------------------------ slot sizes (H2)
    public static final String[] SLOT_NAMES = {"S", "M", "L", "XL"};

    /** Largest weapon size a hull class carries: Frigate S, Destroyer/Cruiser M, Battlecruiser/Battleship L, Capital/Titan XL. */
    public static int slotOf(int cls) {
        switch (cls) {
            case ModShips.FRIGATE: return 0;
            case ModShips.DESTROYER: case ModShips.CRUISER: return 1;
            case ModShips.BATTLECRUISER: case ModShips.BATTLESHIP: return 2;
            case ModShips.CAPITAL: case ModShips.TITAN: return 3;
            default: return 1;
        }
    }

    /** Weapon size from its level band: below L7 S, L7+ M, L22+ L, L37+ XL (ModSpecs.TIER_REQ). Non-weapons: -1. */
    public static int weaponSize(fr.testudo.spacecorsair.business.loot.SpaceObjectType t) {
        fr.testudo.spacecorsair.business.loot.stuff.GearSpec g = t == null ? null : t.getGearSpec();
        if (g == null || g.gearType != fr.testudo.spacecorsair.business.loot.stuff.GearSpec.Type.LASER) return -1;
        int s = 0;
        for (int i = 1; i < ModSpecs.TIER_REQ.length; i++) if (g.level >= ModSpecs.TIER_REQ[i]) s = i;
        return s;
    }

    /** H2: true when the weapon fits the slots of the hull the pilot flies. */
    public static boolean fits(fr.testudo.spacecorsair.business.loot.SpaceObjectType t) {
        try {
            int w = weaponSize(t);
            if (w < 0) return true;
            int c = ModShips.cls(ObjectRegistry.INSTANCE.game.playerInfo.playerGear.playerShip);
            return c < 0 || w <= slotOf(c);
        } catch (Throwable th) {
            return true;
        }
    }

    // ------------------------------------------------------------------ factions and weapons
    static final int RAIL = 0, AUTO = 1, ARTY = 2, BLAST = 3, DISINT = 4, ARC = 5;

    /** Faction key of a ship ("" = neutral). */
    static String factionOf(Element e) {
        try {
            if (e == null) return "";
            if (e.isPlayer) return ModShips.factionKey((PlayerShip) e);
            String v35 = ModSector.factionOf(e);   // v35 pursuers, wings and patrols
            if (v35 != null) return v35;
            ModCapitals.Cap c = ModCapitals.cap(e);
            if (c != null && c.f != null) return c.f.key;
            if (e instanceof TransportCivilShip) return ModShips.factionKey(freighters.get(e));   // F1: Foundry Ironclad, Graywall Varn
            if (e instanceof Ennemis) {
                String n = ((Ennemis) e).specificName;
                if (n != null) {
                    ModFleet.Type ft = ModFleet.typeOfName(n);   // re-trace C4: names are translated now
                    if (ft != null) return ft.kretari ? "kretari" : "reaver";
                    if (n.startsWith("Reaver")) return "reaver";
                    if (n.startsWith("Kre'tari")) return "kretari";
                }
            }
        } catch (Throwable t) {
            // neutral
        }
        return "";
    }

    /** Own-faction weapon families (FLAK / LANCE / SPINE reskins map onto their parent family's TAG for now). */
    static boolean ownFamily(String key, int fam) {
        if (fam < 0 || key.length() == 0) return false;
        if ("spartan".equals(key)) return fam == RAIL;
        if ("warden".equals(key)) return fam == RAIL || fam == ARC;
        if ("reaver".equals(key) || "kretari".equals(key)) return fam == AUTO;
        if ("varn".equals(key)) return fam == DISINT;
        if ("ironclad".equals(key)) return fam == ARTY;
        if ("helion".equals(key)) return fam == BLAST;
        return false;
    }

    /** H1: neutral hull -15% with any faction family; faction hull -40% with another faction's family. */
    public static float weaponRule(String hullFaction, int fam) {
        if (fam < 0) return 1.0f;
        if (hullFaction.length() == 0) return 0.85f;
        return ownFamily(hullFaction, fam) ? 1.0f : 0.6f;
    }

    // ================================================================== weapon-fit UI (2026-11-14, owner: make H1 visible)
    static final int FIT_NONE = 0, FIT_OK = 1, FIT_NEUTRAL = 2, FIT_OFF = 3;

    /** Faction key of the hull the player has selected (PlayerGear, so it is right during ship changes too). */
    static String gearHullKey() {
        try {
            PlayerInfo pi = ObjectRegistry.INSTANCE.game.playerInfo;
            return ModShips.factionKey(ModShips.hullFor((fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec) pi.playerGear.playerShip.getGearSpec()));
        } catch (Throwable t) {
            return "";
        }
    }

    /** H1 state of a laser on a hull: no family (stock gun / beam), own family, neutral hull, other faction's family. */
    static int fitState(String key, fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec l) {
        int fam = l == null ? -1 : ModWeapons.family(l);
        if (fam < 0) return FIT_NONE;
        if (key.length() == 0) return FIT_NEUTRAL;
        return ownFamily(key, fam) ? FIT_OK : FIT_OFF;
    }

    /** {per-hit damage, fire rate} multipliers H1 applies (weaponRule + offFactionRate). */
    static float[] fitMult(int state) {
        if (state == FIT_NEUTRAL) return new float[]{0.85f, 1f};
        if (state == FIT_OFF) return new float[]{0.6f, 0.6f};
        return new float[]{1f, 1f};
    }

    /** H5 own-faction rail bonuses as a DPS multiplier: {per-hit (Spartan +10% rail damage), rate (Frontier rails reload 10% faster)}. */
    static float[] railBonus(String key, fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec l) {
        if (l == null || ModWeapons.family(l) != RAIL) return new float[]{1f, 1f};
        if ("spartan".equals(key)) return new float[]{1.1f, 1f};
        if ("warden".equals(key)) return new float[]{1f, 1f / 0.9f};
        return new float[]{1f, 1f};
    }

    static String factionName(String key) {
        for (ModCapitals.Faction f : ModCapitals.FACTIONS) if (f.key.equals(key)) return ModLang.tr(f.name);
        return key;
    }

    /** Families a faction hull fights best with, e.g. "Railgun / Arc Projector". */
    static String favored(String key) {
        StringBuilder b = new StringBuilder();
        for (int f = 0; f < ModWeapons.COUNT; f++) {
            if (!ownFamily(key, f)) continue;
            if (b.length() > 0) b.append(" / ");
            b.append(ModLang.tr(ModWeapons.familyName(f)));
        }
        return b.toString();
    }

    /** One readable line for the item card / equip warning ("" for stock guns and beams). */
    static String fitLine(String key, int state) {
        if (state == FIT_OK) return ModLang.trf("FITS: %s weapon family", factionName(key));
        if (state == FIT_NEUTRAL) return ModLang.tr("Neutral hull: -15% damage with faction weapons");
        if (state == FIT_OFF) return ModLang.trf("OFF-FACTION: -40%% damage, -40%% fire rate, -40%% range, no hull weapon bonuses. %s hulls use %s.", factionName(key), favored(key));
        return "";
    }

    /** H5: Frontier (warden) hulls reload rails 10% faster. From ModShips.apply after gear is applied. */
    public static void railReload(PlayerShip ps) {
        try {
            if (!"warden".equals(ModShips.factionKey(ps)) || ModWeapons.family(ps.laserSpec) != RAIL) return;
            ps.milleSecBetweenShots = (long) (ps.milleSecBetweenShots * 0.9f);
            if (ps.playerCannons != null) for (int k = 0; k < ps.playerCannons.length; k++) ps.playerCannons[k].timeBewteenShootInMilli = (int) (ps.playerCannons[k].timeBewteenShootInMilli * 0.9f);
        } catch (Throwable t) {
            // stock reload
        }
    }

    /** H1: a faction hull flying another faction's weapon family. */
    public static boolean offFaction(PlayerShip ps) {
        try {
            String k = ModShips.factionKey(ps);
            int fam = ModWeapons.family(ps.laserSpec);
            return k.length() > 0 && fam >= 0 && !ownFamily(k, fam);
        } catch (Throwable t) {
            return false;
        }
    }

    /** H1: off-faction weapons also fire 40% slower and their shots fly 40% slower, so range drops 40% too (damage -40% is per hit in damage()). */
    public static void offFactionRate(PlayerShip ps) {
        try {
            ps.milleSecBetweenShots = (long) (ps.milleSecBetweenShots / 0.6f);
            ps.shootSpeed *= 0.6f;
            if (ps.playerCannons != null) for (int k = 0; k < ps.playerCannons.length; k++) {
                ps.playerCannons[k].timeBewteenShootInMilli = (int) (ps.playerCannons[k].timeBewteenShootInMilli / 0.6f);
                ps.playerCannons[k].shootSpeed *= 0.6f;
            }
        } catch (Throwable t) {
            // stock reload
        }
    }

    /** H6: counter wheel x weapon-type resist, clamped to x0.5-x2.0. */
    public static float counter(String atk, String def, int fam) {
        float m = 1.0f;
        if (atk.length() > 0 && def.length() > 0 && !atk.equals(def)) {
            if (ModCounterData.beats(atk, def)) m *= 1.3f;          // the counter deals +30% to its rival
            else if (ModCounterData.beats(def, atk)) m *= 0.8f;     // and takes -20% from it
        }
        if (def.length() > 0 && fam >= 0) m *= ModCounterData.weaponTaken(def, fam);
        return Math.max(0.5f, Math.min(2.0f, m));
    }

    /**
     * v37 (owner): flagship and boss skills (shock waves, beams, auras) go through REA dodge and the pilot formula like
     * gunfire. A one-shot skill rolls the dodge; a per-frame skill takes the dodge as an average cut (no EVADED spam).
     */
    public static void skillHit(Element target, Element src, float dmg, boolean perFrame) {
        if (target == null || dmg <= 0) return;
        try {
            if (src != null) dmg = skillDamage(dmg, stat(src), stat(target), target.isPlayer && difficult(src), perFrame, Math.random());
            if (dmg <= 0) {
                if (target instanceof PlayerShip) Mod.floatText((PlayerShip) target, ModLang.tr("EVADED"), 0.6f, 0.9f, 1.0f);
                return;
            }
        } catch (Throwable t) {
            // raw skill damage
        }
        target.applyDamage(dmg, src, null);
    }

    /** Skill damage after REA dodge (only when {@code dodgeable}) and the pilot formula; 0 = evaded. */
    public static float skillDamage(float dmg, int atk, int def, boolean dodgeable, boolean perFrame, double roll) {
        if (dodgeable) {
            float d = dodge(def, atk);
            if (perFrame) dmg *= 1.0f - d;
            else if (roll < d) return 0f;
        }
        return dmg * pilot(atk, def);
    }

    /** v39 anchor wall (ModAnchor): a shot's damage as it would reach the player, pilot formula and counters, no dodge roll. */
    static float wallDamage(Element target, Projectile p, float raw) {
        try {
            if (p == null || p.sender == null || target == null) return raw;
            boolean neutral = ModPolice.isPolice(p.sender) || ModPolice.isPolice(target);   // owner 2026-11-14 06:16: police are neutral (as in damage())
            return raw * pilot(stat(p.sender), stat(target)) * (neutral ? 1.0f : counter(factionOf(p.sender), factionOf(target), ModWeapons.familyOf(p)));
        } catch (Throwable t) {
            return raw;
        }
    }

    /** Hook from ModLive.hit (before boss skills): dodge, pilot formula, counters, off-faction penalty. */
    public static float damage(Element target, float dmg, Projectile p) {
        try {
            if (p == null || target == null || dmg <= 0) return dmg;
            Element src = p.sender;
            if (src == null) return dmg;
            if (target.isPlayer && difficult(src) && Math.random() < dodge(stat(target), stat(src))) {
                PlayerShip ps = (PlayerShip) target;
                Mod.floatText(ps, ModLang.tr("EVADED"), 0.6f, 0.9f, 1.0f);
                return 0f;
            }
            // owner 2026-11-14 06:16: police are neutral entities whatever hull they fly: no faction counter and no family
            // resist/weak either way. The player's own weapon fit (below) still applies: it belongs to the ship (owner 06:16).
            boolean neutral = ModPolice.isPolice(src) || ModPolice.isPolice(target);
            int fam = ModWeapons.familyOf(p);
            String fa = factionOf(src), fd = factionOf(target);
            float out = dmg * pilot(stat(src), stat(target)) * (neutral ? 1.0f : counter(fa, fd, fam));
            if (src.isPlayer) {
                out *= weaponRule(fa, fam);
                if (fam == RAIL && "spartan".equals(fa)) out *= 1.1f;   // H5: Spartan hulls +10% rail damage
            }
            return out;
        } catch (Throwable t) {
            return dmg;
        }
    }
}
