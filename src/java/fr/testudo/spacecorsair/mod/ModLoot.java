package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.factory.GamePools;
import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObject;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.GearSpec;
import fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.ArrayList;

/**
 * Mod loot on top of the stock drop tables.
 * v30 rules (approved): the hull's size class and the enemy's level/type drive the drop; small hulls drop modestly even
 * at high level; elites (star before the name) always drop good or high-ranked gear; bosses always drop one item from
 * their own pool plus a chance of rare or secret loot; the sector's owner only changes the odds of high-rarity drops.
 * Wrecks the player destroys roll the same table (derelicts a little better). Drops fall into space as pickups
 * (with a light beam from Rare up, ModLive).
 */
public class ModLoot {
    private static final int[] ALIEN = {ModSpecs.F_BANSHEE, ModSpecs.F_REGENT, ModSpecs.F_ARWING, ModSpecs.F_HIVE};
    private static final int[] SPARTAN = {ModSpecs.F_BATTERY, ModSpecs.F_SALVO};

    /** Highest tier the pilot can already equip. */
    private static int tierForPilot() {
        int lvl = ObjectRegistry.INSTANCE.game.playerInfo.level;
        int t = 0;
        for (int i = 0; i < ModSpecs.TIER_LEVELS.length; i++) {
            if (ModSpecs.TIER_REQ[i] <= lvl) t = i;
        }
        return t;
    }

    private static String typeName(int family, int tier) {
        String base = ModSpecs.FAMILY_NAMES[family];
        return tier == 0 ? base : base + "L" + ModSpecs.TIER_LEVELS[tier];
    }

    private static SpaceObjectType family(int[] families, int tier) {
        int family = families[(int) (Math.random() * families.length)];
        return SpaceObjectType.valueOf(typeName(family, tier));
    }

    private static void toHold(SpaceObjectType t, String label, float r, float g, float b) {
        ObjectRegistry.INSTANCE.game.playerCurrentShipInventory.forceAddObject(SpaceObject.of(t));
        ObjectRegistry.INSTANCE.soundManager.playLoot();
        if (ObjectRegistry.INSTANCE.playerShip != null) {
            Mod.floatText(ObjectRegistry.INSTANCE.playerShip, label + t.getLocalizedLabel(), r, g, b);
        }
    }

    /** A pickup floating out of an element (or into the hold when there is no level). */
    private static void drop(Element at, SpaceObjectType t) {
        if (t == null) return;
        try {
            ObjectRegistry.INSTANCE.game.currentLevel.toAdd.add(GamePools.newLoot().init(at, t));
        } catch (Throwable e) {
            ModFault.log("ModLoot.drop", e);
            toHold(t, ModLang.tr("LOOT: "), 0.9f, 0.9f, 0.9f);
        }
    }

    // ------------------------------------------------------------------ gear index
    private static ArrayList<SpaceObjectType>[] byRarity;

    @SuppressWarnings("unchecked")
    private static void index() {
        if (byRarity != null) return;
        ArrayList<SpaceObjectType>[] b = new ArrayList[5];
        for (int i = 0; i < 5; i++) b[i] = new ArrayList<SpaceObjectType>();
        for (SpaceObjectType t : SpaceObjectType.values()) {
            try {
                if (!t.isEquipable() || t.isConsommable() || t.isMap()) continue;
                GearSpec g = t.getGearSpec();
                if (g == null || t.getRarety() == null) continue;
                // owner 2026-12-31: store gear can drop (ships never do); dev and debug items never drop; ship-locked gear only comes from its
                // mission, its shop or the boss drop
                if (g instanceof PlayerShipSpec || SpaceObjectType.ALL_SHIPS.contains(t)) continue;
                if (ModDev.isDev(t) || t.name().startsWith("dev") || t.name().startsWith("debug")) continue;
                if (ModLock.requiredShip(t) != null) continue;
                if (ModRep.secretIndex(t) >= 0) continue;            // faction secrets stay faction rewards
                b[t.getRarety().getRaretySort()].add(t);
            } catch (Throwable e) {
                ModFault.log("ModLoot.index", e);
                // skip odd entries
            }
        }
        byRarity = b;
    }

    /** Random gear of a rarity near a level (falls back to lower rarities, then any level). */
    static SpaceObjectType pick(LootRarety r, int level) {
        index();
        for (int rs = r.getRaretySort(); rs >= 0; rs--) {
            ArrayList<SpaceObjectType> l = byRarity[rs];
            if (l.isEmpty()) continue;
            for (int tries = 0; tries < 24; tries++) {
                SpaceObjectType t = l.get((int) (Math.random() * l.size()));
                int gl = t.getGearSpec().level;
                if (gl <= level + 2 && gl >= level - 6) return t;
            }
            for (int tries = 0; tries < 24; tries++) {
                SpaceObjectType t = l.get((int) (Math.random() * l.size()));
                if (t.getGearSpec().level <= level + 2) return t;
            }
        }
        return null;
    }

    // ------------------------------------------------------------------ tables
    /** Sector owner -> multiplier on Rare+ odds (pirate and alien space richer, policed space poorer). */
    static float sectorMod() {
        try {
            int f = ModMap.owner(ObjectRegistry.INSTANCE.game.currentLevel.id);
            if (f < 0) return 1.2f;                                // unclaimed frontier
            String k = ModCapitals.FACTIONS[f].key;
            if ("reaver".equals(k)) return 1.3f;
            if ("kretari".equals(k)) return 1.4f;
            if ("varn".equals(k)) return 1.25f;
            if ("helion".equals(k)) return 1.15f;
            if ("ironclad".equals(k)) return 1.1f;
            if ("warden".equals(k)) return 0.9f;
            return 1.0f;                                           // spartan
        } catch (Throwable t) {
            ModFault.log("ModLoot.sectorMod", t);
            return 1.0f;
        }
    }

    /**
     * v30 faction loot tables: the sector owner's signature weapons (FACTIONS order). Part of every v30 drop comes from the
     * owner's table; unclaimed space draws from everything.
     */
    private static final int[][] FACTION_FAMILIES = {
        {ModWeapons.RAIL, ModWeapons.BLAST},      // spartan
        {ModWeapons.AUTO, ModWeapons.ARTY},       // reaver
        {},                                        // kretari: no local guns (alien gear is ship-locked)
        {ModWeapons.DISINT, ModWeapons.RAIL},     // varn
        {ModWeapons.ARTY, ModWeapons.AUTO},       // ironclad
        {ModWeapons.BLAST, ModWeapons.DISINT},    // helion
        {ModWeapons.ARC, ModWeapons.RAIL},        // warden
    };

    /** An item from the sector owner's table, or null in unclaimed space. */
    static SpaceObjectType factionItem() {
        try {
            int f = ModMap.owner(ObjectRegistry.INSTANCE.game.currentLevel.id);
            if (f < 0 || f >= FACTION_FAMILIES.length) return null;
            int tier = tierForPilot();
            int[] fam = FACTION_FAMILIES[f];
            if (fam.length == 0) return null;                      // kretari: its gear only fits alien ships (owner 2026-12-31)
            return SpaceObjectType.valueOf(ModWeapons.typeName(fam[(int) (Math.random() * fam.length)], tier));
        } catch (Throwable t) {
            ModFault.log("ModLoot.factionItem", t);
            return null;
        }
    }

    /** The sector owner's gun as a legendary near a level (Vanguard, Paragon or Siege), or null in unclaimed and Kre'tari space. */
    static SpaceObjectType factionLegendary(int level) {
        try {
            int f = ModMap.owner(ObjectRegistry.INSTANCE.game.currentLevel.id);
            if (f < 0 || f >= FACTION_FAMILIES.length || FACTION_FAMILIES[f].length == 0) return null;
            int[] fam = FACTION_FAMILIES[f];
            int tier = level + 2 >= ModSpecs.TIER_REQ[3] ? 3 : level + 2 >= ModWeapons.EXTRA_REQ[1] ? ModWeapons.EXTRA_FIRST + 1 : ModWeapons.EXTRA_FIRST;
            return SpaceObjectType.valueOf(ModWeapons.typeName(fam[(int) (Math.random() * fam.length)], tier));
        } catch (Throwable t) {
            ModFault.log("ModLoot.factionLegendary", t);
            return null;
        }
    }

    private static final float[] CLASS_Q ={0, 3, 7, 12};
    private static final float[] CLASS_CHANCE = {0.04f, 0.08f, 0.22f, 0.6f};

    /** The rarity odds {rare, exceptional, legendary} of one roll (the sector already applied). */
    static float[] odds(int level, int cls, boolean elite, int bonus) {
        cls = Math.max(0, Math.min(3, cls));
        float q = level + CLASS_Q[cls] + bonus * 4;
        float pR = clamp(0.02f + q * 0.012f, 0, 0.45f);
        float pE = clamp((q - 8) * 0.008f, 0, 0.25f);
        float pL = clamp((q - 18) * 0.004f, 0, 0.08f);
        if (cls == 0 && !elite) { pR *= 0.35f; pE *= 0.15f; pL = 0; }
        if (elite) { pR = Math.max(pR, 0.55f); pE = Math.max(pE, 0.3f); pL = Math.max(pL, 0.06f); }
        float m = sectorMod();
        return new float[] {pR * m, pE * m, pL * m};
    }

    /** Rarity roll: size class and level drive it; elites never roll below Rare; the sector scales Rare+ odds. */
    static LootRarety roll(int level, int cls, boolean elite, int bonus) {
        float[] o = odds(level, cls, elite, bonus);
        float pR = o[0], pE = o[1], pL = o[2];
        double r = Math.random();
        if (r < pL) return LootRarety.LEGENDARY;
        if (r < pL + pE) return LootRarety.EXCEPTIONAL;
        if (r < pL + pE + pR || elite) return LootRarety.RARE;
        return Math.random() < 0.5 ? LootRarety.FINE : LootRarety.BASIC;
    }

    // ------------------------------------------------------------------ pity meters
    /*
     * Owner 2026-12-30 (pick A): a hidden meter per rarity (legendary, exceptional) works like drawing from a bag without
     * putting back. Every enemy kill adds its chance of that rarity (drop chance x rarity odds); one payout hides at a
     * random spot on the meter, and the kill that passes it drops an item of that rarity. When the meter is full a new
     * bag starts with a new spot. The normal lucky rolls stay and leave the meter alone, so payouts come on top. Only
     * kills fill it (no wrecks). New and existing saves start half full with the spot in the empty half. Each phone keeps
     * its own (the co-op guest rolls drops() for itself). Nothing is kept during the prologue, which never saves.
     */
    static final int M_LEG = 0, M_EXC = 1;
    static final float[] meterFill = new float[2], meterSpot = new float[2];
    static boolean metersLoaded;
    private static final String[] FILL_KEY = {"pity_leg_fill", "pity_exc_fill"};
    private static final String[] SPOT_KEY = {"pity_leg_spot", "pity_exc_spot"};

    private static void loadMeters() {
        if (metersLoaded) return;
        metersLoaded = true;
        android.content.SharedPreferences p = ModQol.prefs();
        for (int m = 0; m < 2; m++) {
            float f = -1f, s = -1f;
            try {
                if (p != null) { f = p.getFloat(FILL_KEY[m], -1f); s = p.getFloat(SPOT_KEY[m], -1f); }
            } catch (Throwable t) {
                ModFault.log("ModLoot.loadMeters", t);              // odd saved value: start fresh
            }
            if (!(f >= 0f && f < 1f && s > 0f && s <= 1f)) {        // no meter yet (new or older save, or bad value): half full
                f = 0.5f;
                s = 0.5f + 0.5f * (float) Math.random();
                if (s <= f) s = 1f;
            }
            meterFill[m] = f;
            meterSpot[m] = s;
        }
        saveMeters();
    }

    private static void saveMeters() {
        try {
            android.content.SharedPreferences p = ModQol.prefs();
            if (p == null) return;
            p.edit().putFloat(FILL_KEY[0], meterFill[0]).putFloat(SPOT_KEY[0], meterSpot[0])
                    .putFloat(FILL_KEY[1], meterFill[1]).putFloat(SPOT_KEY[1], meterSpot[1]).apply();
        } catch (Throwable t) {
            ModFault.log("ModLoot.saveMeters", t);
        }
    }

    /** Pure meter step: adds chance c to meter m; true when this kill passes the hidden spot. */
    static boolean meterStep(int m, double c) {
        if (!(c > 0)) return false;
        float before = meterFill[m];
        float after = before + (float) Math.min(c, 1.0);
        boolean hit = before < meterSpot[m] && after >= meterSpot[m];
        if (after >= 1f) {                                         // bag used up: a new one with a new spot
            after -= 1f;
            float s = (float) Math.random();
            if (s <= 0f) s = Float.MIN_VALUE;
            if (s <= after) {
                if (hit) s = after + (1f - after) * (float) Math.random();   // one payout per kill: keep it ahead
                else hit = true;
            }
            meterSpot[m] = Math.max(s, Float.MIN_VALUE);
        }
        meterFill[m] = after;
        return hit;
    }

    /** Fills both meters for one kill; returns {legendary payout, exceptional payout}. */
    static boolean[] meters(float dropChance, float[] o) {
        boolean[] out = new boolean[2];
        if (ModPrologue.active) return out;
        loadMeters();
        out[M_LEG] = meterStep(M_LEG, dropChance * o[2]);
        out[M_EXC] = meterStep(M_EXC, dropChance * o[1]);
        if (dropChance * (o[1] + o[2]) > 0) saveMeters();
        return out;
    }

    /** One item of a meter's rarity; 3 in 10 are the sector owner's gun (legendary: always a legendary one, owner 2026-12-31). */
    private static void payout(Ennemis e, LootRarety r) {
        SpaceObjectType t = null;
        int lvl = Math.max(e.level, 1);
        if (Math.random() < 0.3) t = r == LootRarety.LEGENDARY ? factionLegendary(lvl) : factionItem();
        if (t == null) t = pick(r, lvl);
        if (r == LootRarety.LEGENDARY && (t == null || t.getRarety() != LootRarety.LEGENDARY)) t = legendaryAbove(lvl);   // owner 2026-12-31 pick A
        if (t == null) t = pick(r, 999);
        drop(e, t);
    }

    /** Owner 2026-12-31 (pick A): no legendary fits the level, so one of the closest legendaries above it (kept until equippable). */
    static SpaceObjectType legendaryAbove(int level) {
        index();
        ArrayList<SpaceObjectType> l = byRarity[LootRarety.LEGENDARY.getRaretySort()];
        int best = Integer.MAX_VALUE;
        for (SpaceObjectType t : l) {
            int gl = t.getGearSpec().level;
            if (gl > level + 2 && gl < best) best = gl;
        }
        ArrayList<SpaceObjectType> near = new ArrayList<SpaceObjectType>();
        for (SpaceObjectType t : l) if (t.getGearSpec().level == best) near.add(t);
        return near.isEmpty() ? null : near.get((int) (Math.random() * near.size()));
    }

    private static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : v > hi ? hi : v;
    }

    /** Hook: an enemy was destroyed by the player (or a drone). */
    public static void onEnemyKilled(Ennemis e) {
        if (ModAegisDrones.isDrone(e)) return;   // v43a-6: drones are a skill, not ships: no loot, parts, salvage or bounty
        ModRep.enemyKilled(e);
        ModLan.killed(e);   // v45: the co-op guest rolls its own loot for this kill
        drops(e);
    }

    /** The mod's drop rolls for one destroyed enemy (v45: also run on the co-op guest's phone, for its own loot). */
    static void drops(Ennemis e) {
        try {
            if (e == null || ModBoss.isBoss(e) || ModPolice.isPolice(e)) return;   // v42 owner: police pay a flat bounty only
            // v30 table (alien and Megatron gear no longer drops here, owner 2026-12-31: missions, shops and bosses only)
            int cls = ModWreck.sizeClass(e);
            float p = e.elite ? 1.0f : Math.min(0.9f, (CLASS_CHANCE[cls] + e.level * 0.002f * (cls + 1)) * ModV35.lootMult());   // v35: Varn refit trait
            boolean[] pity = meters(p, odds(e.level, cls, e.elite, 0));   // owner 2026-12-30: pity meters, on top of the rolls
            if (pity[M_LEG]) payout(e, LootRarety.LEGENDARY);
            if (pity[M_EXC]) payout(e, LootRarety.EXCEPTIONAL);
            if (Math.random() < p) {
                LootRarety r = roll(e.level, cls, e.elite, 0);
                SpaceObjectType t = null;
                if (r.getRaretySort() >= LootRarety.RARE.getRaretySort() && Math.random() < 0.3) t = factionItem();   // the owner's table
                if (t == null) t = pick(r, Math.max(e.level, 1));
                if (t == null) t = pick(r, 999);
                drop(e, t);
            }
            if (Math.random() < (e.elite ? 0.05d : 0.012d)) {
                // v18 weapon families also drop, at the pilot's tier
                int f = (int) (Math.random() * ModWeapons.COUNT);
                drop(e, SpaceObjectType.valueOf(ModWeapons.typeName(f, tierForPilot())));
            }
        } catch (Exception ex) {
            ModFault.log("ModLoot.drops", ex);
            // never break a kill
        }
    }

    /** A wreck piece the player destroyed. */
    static void fromWreck(ModWreck w) {
        try {
            if (w.group != null) {                      // one roll per destroyed hull, not per piece
                if (w.group[0]) return;
                w.group[0] = true;
            }
            if (w.lootKey != null) ModSector.looted(w.lootKey);   // v35: kept wrecks and wreck fields remember it
            int lvl = Math.max(1, w.srcLevel > 0 ? w.srcLevel : ObjectRegistry.INSTANCE.game.playerInfo.level);
            boolean field = w.lootKey != null && w.lootKey.startsWith("field:");   // owner 2026-10-22: wreck-field hulls always hold loot
            if (field && ModEvents.fieldStripped) return;   // salvage race lost: rivals took this visit's salvage
            float p = w.srcBoss || field ? 1.0f : Math.min(1.0f, (w.husk ? 0.15f : w.derelict ? 0.6f : w.srcElite ? 0.7f : 0.35f) * ModV35.lootMult());   // v35: Varn refit trait; husks a small roll (owner)
            if (Math.random() >= p) return;
            int bonus = (w.derelict ? 1 : 0) + (w.srcBoss ? 2 : 0);
            LootRarety wr = roll(lvl, w.husk ? 1 : Math.max(2, w.srcClass), w.srcElite, bonus);   // husks roll as a destroyer kill
            SpaceObjectType wt = wr.getRaretySort() >= LootRarety.RARE.getRaretySort() && Math.random() < (w.derelict ? 0.5 : 0.3) ? factionItem() : null;
            drop(w, wt != null ? wt : pick(wr, lvl));
            if (field && ModEvents.salvageDouble) drop(w, pick(wr, lvl));   // salvage race won: a second item per hull
            if (!w.husk && Math.random() < 0.12) drop(w, SpaceObjectType.valueOf(ModWeapons.typeName((int) (Math.random() * ModWeapons.COUNT), tierForPilot())));
        } catch (Throwable t) {
            ModFault.log("ModLoot.fromWreck", t);
            // ignore
        }
    }

    /** A faction secret item (not a hull), for boss secret loot; null if none. */
    static SpaceObjectType secretItem() {
        ArrayList<SpaceObjectType> l = new ArrayList<SpaceObjectType>();
        for (SpaceObjectType t : SpaceObjectType.values()) {
            try {
                if (ModRep.secretIndex(t) >= 0 && !SpaceObjectType.ALL_SHIPS.contains(t) && t.getGearSpec() != null) l.add(t);
            } catch (Throwable e) {
                ModFault.log("ModLoot.secretItem", e);
            }
        }
        return l.isEmpty() ? null : l.get((int) (Math.random() * l.size()));
    }

    /** Boss down (on top of the mission reward): one item of its own pool for sure, then a chance of rare or secret loot. */
    public static void bossBonus(int kind) {
        ModV35.bossCores(kind);   // v35: faction cores (owner 2026-10-22)
        try {
            int tier = tierForPilot();
            toHold(family(kind == ModBoss.GUARDIAN ? SPARTAN : ALIEN, tier), ModLang.tr("BOSS DROP: "), 0.82f, 0.45f, 1.0f);
            int lvl = Math.max(1, ObjectRegistry.INSTANCE.game.playerInfo.level);
            double r = Math.random() / sectorMod();   // richer sectors: better odds
            if (r < 0.06) {
                SpaceObjectType t = secretItem();
                if (t == null) t = pick(LootRarety.LEGENDARY, lvl + 2);
                if (t != null) toHold(t, ModLang.tr("SECRET LOOT: "), 1.0f, 0.8f, 0.25f);
            } else if (r < 0.35) {
                SpaceObjectType t = pick(LootRarety.EXCEPTIONAL, lvl + 1);
                if (t != null) toHold(t, ModLang.tr("RARE DROP: "), 0.82f, 0.1f, 1.0f);
            }
        } catch (Exception ex) {
            ModFault.log("ModLoot.bossBonus", ex);
            // ignore
        }
    }
}
