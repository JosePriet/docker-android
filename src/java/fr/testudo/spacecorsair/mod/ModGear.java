package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.GearSpec;
import fr.testudo.spacecorsair.business.loot.stuff.Hyperdrive.HyperdriveEngineSpec;
import fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs;
import fr.testudo.spacecorsair.business.loot.stuff.booster.BoosterSpec;
import fr.testudo.spacecorsair.business.loot.stuff.missile.MissileSpec;
import fr.testudo.spacecorsair.business.loot.stuff.shield.ShieldSpec;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.player.Shield;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.business.projectiles.Projectile;

/**
 * Gear batch 1 (owner 2026-12-31): 22 late shields, boosters, warp drives and missiles. The 45 new guns are in ModWeapons
 * (EXTRA tiers).
 * - Late shields (level 22+) cut the damage they take: legendary 95%, exceptional 70%, rare 40%. The legendary ones also
 *   let 5% of the original damage through to the hull while they are up.
 * - Every missile the player fires scales with the hull class (CLASS_MISSILE); titans keep ModTitan.MISSILE_DAMAGE.
 * - Hullcracker torpedoes: x1.5 on battleships and bigger, x0.5 on frigates.
 * - Afterglow: the first 2 s of boost use no shield; the free time returns after 3 s without boosting.
 */
public final class ModGear {
    private ModGear() {}

    public static final int BULKHEAD = 0, FLICKER = 3, RAMPART = 6, PATROL = 9, SLIPSTREAM = 12, AFTERGLOW = 13, LONGSTRIDE = 14, FARWAKE = 15,
        HULLCRACKER = 16, OSMIUM = 19, COUNT = 22;

    /** Enum constant names, in spec order (hooks101_gear). */
    public static final String[] TYPES = {
        "modBulkhead1", "modBulkhead2", "modBulkhead3", "modFlicker1", "modFlicker2", "modFlicker3",
        "modRampart1", "modRampart2", "modRampart3", "modPatrolShield1", "modPatrolShield2", "modPatrolShield3",
        "modSlipstream", "modAfterglow", "modLongstride", "modFarwake",
        "modHullcracker1", "modHullcracker2", "modHullcracker3", "modOsmium1", "modOsmium2", "modOsmium3"};
    private static final String[] MK = {" I", " II", " III"};

    /** {level, strength, recharge per second, wait after a hit in ms}. */
    static final int[][] SHIELD = {
        {22, 8000, 135, 4000}, {30, 10500, 171, 4000}, {37, 13000, 207, 4000},
        {22, 3500, 300, 200}, {30, 4500, 380, 200}, {37, 5500, 460, 200},
        {22, 4800, 140, 2000}, {30, 6300, 165, 2000}, {37, 7800, 190, 2000},
        {22, 3600, 110, 2000}, {30, 4700, 125, 2000}, {37, 5800, 140, 2000}};
    private static final float[][] SHIELD_COLOR = {{0.35f, 0.55f, 0.95f}, {0.45f, 1.0f, 1.0f}, {0.95f, 0.65f, 0.2f}, {0.55f, 0.85f, 0.55f}};
    static final float CUT_LEGENDARY = 0.95f, CUT_EXCEPTIONAL = 0.70f, CUT_RARE = 0.40f, LEAK_LEGENDARY = 0.05f;

    /** {level, damage, reload ms, carried}. */
    static final int[][] MISSILE = {
        {10, 2400, 8000, 6}, {22, 4000, 8000, 6}, {35, 6000, 8000, 6},
        {22, 2000, 4000, 30}, {30, 2500, 4000, 30}, {37, 3000, 4000, 30}};
    static final float HC_BIG = 1.5f, HC_FRIGATE = 0.5f;
    /** By ModShips class index: frigate, destroyer, cruiser, battlecruiser, battleship, capital, titan (ModTitan's own x1.9), industrial. */
    static final float[] CLASS_MISSILE = {1.0f, 1.0f, 1.15f, 1.3f, 1.5f, 1.7f, ModTitan.MISSILE_DAMAGE, 1.0f};
    static final long FREE_MS = 2000, FREE_BACK_MS = 3000;

    private static final GearSpec[] SPECS = new GearSpec[COUNT];
    /** Hullcracker missiles carry this (empty) alteration object, so a flying torpedo is recognised on impact. */
    static final AlterationSpecs HC_TAG = new AlterationSpecs();

    static {
        for (int i = 0; i < SHIELD.length; i++) {
            ShieldSpec s = new ShieldSpec();
            s.rarety = i < RAMPART ? LootRarety.LEGENDARY : i < PATROL ? LootRarety.EXCEPTIONAL : LootRarety.RARE;
            s.level = SHIELD[i][0];
            s.capacity = SHIELD[i][1];
            s.reloadBySec = SHIELD[i][2];
            s.deadTime = SHIELD[i][3];
            float[] c = SHIELD_COLOR[i / 3];
            s.r = c[0];
            s.g = c[1];
            s.b = c[2];
            SPECS[i] = s;
        }
        SPECS[SLIPSTREAM] = booster(LootRarety.EXCEPTIONAL, 15, 2.8f, 4f);
        SPECS[AFTERGLOW] = booster(LootRarety.LEGENDARY, 30, 3.0f, 4f);
        SPECS[LONGSTRIDE] = drive(LootRarety.EXCEPTIONAL, 15, 1.5f);
        SPECS[FARWAKE] = drive(LootRarety.LEGENDARY, 30, 1.0f);
        for (int i = 0; i < MISSILE.length; i++) {
            boolean hc = i < OSMIUM - HULLCRACKER;
            MissileSpec m = new MissileSpec();
            m.rarety = hc ? LootRarety.EXCEPTIONAL : LootRarety.RARE;
            m.level = MISSILE[i][0];
            m.damage = MISSILE[i][1];
            m.radiusDamage = 0;               // the listed damage is the whole hit
            m.reloadSpeedInMilli = MISSILE[i][2];
            m.maxCountInventory = MISSILE[i][3];
            // flight: the stock level 12 torpedo (Hullcracker) and the stock level 13 Tungsten missile (Osmium)
            m.life = hc ? 100f : 30f;
            m.lifeTime = hc ? 25 : 12;
            m.maxTurnFactor = hc ? 2.0f : 1.3f;
            m.speedDeperdition = hc ? 1.06f : 1.07f;
            m.agility = hc ? 90 : 70;
            m.pousseeForce = 3.0f;
            m.timeAllume = 600;
            m.sendAndForget = false;
            if (hc) m.alteration = HC_TAG;
            SPECS[HULLCRACKER + i] = m;
        }
    }

    private static BoosterSpec booster(LootRarety r, int level, float power, float use) {
        BoosterSpec b = new BoosterSpec();
        b.gearType = GearSpec.Type.BOOSTER;   // not set by the constructor
        b.rarety = r;
        b.level = level;
        b.boostPower = power;
        b.shieldConsumeBySecInPourc = use;
        b.boosterEnabled = true;
        return b;
    }

    private static HyperdriveEngineSpec drive(LootRarety r, int level, float cells) {
        HyperdriveEngineSpec h = new HyperdriveEngineSpec();
        h.gearType = GearSpec.Type.HYPERDRIVE_ENGINE;
        h.rarety = r;
        h.level = level;
        h.energyCellsPerUnit = cells;
        h.enabled = true;
        return h;
    }

    /** Used by the hooks101_gear enum constants. */
    public static GearSpec spec(int i) {
        return SPECS[i];
    }

    static int indexOf(SpaceObjectType t) {
        if (t == null) return -1;
        String n = t.name();
        for (int i = 0; i < COUNT; i++) if (TYPES[i].equals(n)) return i;
        return -1;
    }

    /** One of the 67 items of gear batch 1 (these 22 and the 45 extra-tier guns). */
    static boolean batch1(SpaceObjectType t) {
        if (indexOf(t) >= 0) return true;
        GearSpec g = t == null ? null : t.getGearSpec();
        for (GearSpec[] f : ModWeapons.XSPECS) for (GearSpec s : f) if (s == g) return true;
        return false;
    }

    // ------------------------------------------------------------------ late shields
    private static int shieldIndex(ShieldSpec s) {
        if (s == null) return -1;
        for (int i = 0; i < SHIELD.length; i++) if (SPECS[i] == s) return i;
        return -1;
    }

    /** Share of the damage a shield cancels (0 for every older shield). */
    static float cut(ShieldSpec s) {
        int i = shieldIndex(s);
        return i < 0 ? 0f : i < RAMPART ? CUT_LEGENDARY : i < PATROL ? CUT_EXCEPTIONAL : CUT_RARE;
    }

    static float leak(ShieldSpec s) {
        int i = shieldIndex(s);
        return i >= 0 && i < RAMPART ? LEAK_LEGENDARY : 0f;
    }

    /**
     * Smali hook (hooks101_gear) in PlayerShip.applyDamage, in place of shield.applyDamage: returns the damage that reaches the hull.
     * The part of a hit left over when the shield breaks reaches the hull in full. The booster's shield use does not pass here.
     */
    public static float shieldHit(Shield s, float dmg, Projectile p) {
        float cut = cut(s.spec);
        if (cut <= 0 || dmg <= 0 || s.currentValue <= 0) return s.applyDamage(dmg, p);
        float over = s.applyDamage(dmg * (1f - cut), p);
        float past = Math.min(dmg, Math.max(0f, over) / (1f - cut));
        return past + (dmg - past) * leak(s.spec);
    }

    /** What a hit takes off the shield (same rule as shieldHit, changes nothing). */
    static float shieldLoss(Shield s, float dmg) {
        return s == null || dmg <= 0 ? 0f : Math.min(Math.max(0f, s.currentValue), dmg * (1f - cut(s.spec)));
    }

    /** What a hit takes off the hull behind this shield (same rule as shieldHit, changes nothing). */
    static float hullLoss(Shield s, float dmg) {
        if (s == null || dmg <= 0) return Math.max(0f, dmg);
        float held = Math.min(dmg, Math.max(0f, s.currentValue) / (1f - cut(s.spec)));
        return dmg - held + held * leak(s.spec);
    }

    /** The hit that takes exactly this much off the hull behind this shield. */
    static float hitFor(Shield s, float hull) {
        if (s == null) return hull;
        float held = Math.max(0f, s.currentValue) / (1f - cut(s.spec)), leak = leak(s.spec);
        return hull < held * leak ? hull / leak : hull + held * (1f - leak);
    }

    /** Co-op host: damage one point of the guest's declared shield holds (1 for every older shield). */
    static float declaredHold(ModLanCheck.Decl d) {
        GearSpec g = d == null ? null : ModLanCheck.spec(d.shield);
        return g instanceof ShieldSpec ? 1f / (1f - cut((ShieldSpec) g)) : 1f;
    }

    // ------------------------------------------------------------------ boosters
    private static long freeUsed, idle;

    /** Game thread, every frame (ModCaps.tick, game time): the free boost returns after 3 s without boosting. */
    static void tick(long j) {
        if (j <= 0 || freeUsed <= 0) return;
        idle += j;
        if (idle >= FREE_BACK_MS) freeUsed = 0;
    }

    /** Smali hook (hooks101_gear) in PlayerShip's thrust code: % of the shield the booster uses per second, this frame. */
    public static float boostUse(PlayerShip ps, long j) {
        BoosterSpec b = ps.boosterSpec;
        if (b != SPECS[AFTERGLOW] || !ps.isBoosterEnabled) return b.shieldConsumeBySecInPourc;
        idle = 0;
        if (freeUsed >= FREE_MS) return b.shieldConsumeBySecInPourc;
        freeUsed += Math.max(1, j);
        return 0f;
    }

    // ------------------------------------------------------------------ missiles
    static float classMissile(PlayerShip ps) {
        int c = ps == null || ps.shipSpec == null ? -1 : ModShips.classOf(ps.shipSpec);
        return c < 0 || c >= CLASS_MISSILE.length || c == ModShips.TITAN ? 1.0f : CLASS_MISSILE[c];   // titans: ModTitan.onMissile
    }

    /** From ModTitan.onMissile, for every player hull that is not a titan. */
    static void launched(PlayerShip ps, Missile m) {
        float k = classMissile(ps);
        m.damage *= k;
        m.radiusDamage *= k;
    }

    /** Class of a target; bosses count as at least a battleship, -1 = structures and unknown. */
    static int targetClass(Element e) {
        if (ModLan.isProxy(e)) return ModLanCheck.shipClass(ModLan.lastDecl);   // a duel: the other player's real hull
        if (e instanceof PlayerShip) return ((PlayerShip) e).shipSpec == null ? -1 : ModShips.classOf(((PlayerShip) e).shipSpec);
        if (ModCapitals.cap(e) != null || ModTitan.isTitanClass(e)) return ModShips.TITAN;
        if (ModPolice.isPolice(e)) return ModPolice.classOf(e);
        int c = e instanceof Ennemis ? ModV35.enemyClass((Ennemis) e) : -1;
        return ModBoss.isBoss(e) ? Math.max(ModShips.BATTLESHIP, c) : c;
    }

    static float hullcracker(int cls) {
        if (cls == ModShips.FRIGATE) return HC_FRIGATE;
        return cls == ModShips.BATTLESHIP || cls == ModShips.CAPITAL || cls == ModShips.TITAN ? HC_BIG : 1.0f;
    }

    /** From ModLive.hit, before every other step. */
    static float hitIn(Element target, float dmg, Projectile p) {
        if (!(p instanceof Missile) || p.alterationSpecs != HC_TAG) return dmg;
        return dmg * hullcracker(targetClass(target));
    }

    /** Co-op host (ModLan.fireShot): the tag for a guest's missile when the guest declared a Hullcracker launcher, else null. */
    static AlterationSpecs remoteTag(Projectile p, ModLanCheck.Decl d) {
        if (!(p instanceof Missile) || d == null || d.missile == null) return null;
        return d.missile.startsWith("modHullcracker") ? HC_TAG : null;
    }

    // ------------------------------------------------------------------ texts
    public static String label(SpaceObjectType t) {
        int i = indexOf(t);
        if (i < 0) return null;
        if (i < RAMPART) return ModLang.tr(i < FLICKER ? "Bulkhead" : "Flicker") + MK[i % 3];
        if (i < SLIPSTREAM) return (i < PATROL ? ModLang.tr("Rampart") : ModLang.tr("Patrol Shield")) + MK[i % 3];
        switch (i) {
            case SLIPSTREAM: return ModLang.tr("Slipstream");
            case AFTERGLOW: return ModLang.tr("Afterglow");
            case LONGSTRIDE: return ModLang.tr("Longstride");
            case FARWAKE: return ModLang.tr("Farwake");
            default: return i < OSMIUM ? ModLang.tr("Hullcracker") + MK[i - HULLCRACKER] : ModLang.tr("Osmium Missile") + MK[i - OSMIUM];
        }
    }

    public static String desc(SpaceObjectType t) {
        int i = indexOf(t);
        if (i < 0) return null;
        String d;
        if (i < FLICKER) d = ModLang.tr("<b>Bulkhead</b>: a heavy shield that soaks up a huge amount of fire but recharges slowly, and only after 4 s without a hit.")
            + legendaryShield();
        else if (i < RAMPART) d = ModLang.tr("<b>Flicker</b>: a light shield that starts recharging almost at once after a hit.") + legendaryShield();
        else if (i < PATROL) d = ModLang.tr("<b>Rampart</b>: a sturdy all-round shield.") + "<br><br>" + ModLang.tr("Cuts all damage it takes by 70%.");
        else if (i < SLIPSTREAM) d = ModLang.tr("<b>Patrol Shield</b>: standard issue for long patrols.") + "<br><br>" + ModLang.tr("Cuts all damage it takes by 40%.");
        else if (i == SLIPSTREAM) d = ModLang.tr("<b>Slipstream</b>: a strong booster that is easy on the shield.");
        else if (i == AFTERGLOW) d = ModLang.tr("<b>Afterglow</b>: the strongest booster. The first 2 s of boost use no shield. The free time comes back after 3 s without boosting.");
        else if (i == LONGSTRIDE) d = ModLang.tr("<b>Longstride</b>: a warp drive that needs only 1.5 energy cells per unit of distance.");
        else if (i == FARWAKE) d = ModLang.tr("<b>Farwake</b>: the most efficient warp drive, 1 energy cell per unit of distance.");
        else if (i < OSMIUM) d = ModLang.tr("<b>Hullcracker</b>: a slow homing torpedo built to break big ships. 1.5x damage to battleships and bigger, half damage to frigates.") + missileClass();
        else d = ModLang.tr("<b>Osmium Missile</b>: a dense warhead for steady fire at long range.") + missileClass();
        return d + ModLang.tr("<br><br><font color='#c8c8c8'><b>Found:</b> dropped by enemies around level ") + SPECS[i].level + ".</font>";
    }

    private static String legendaryShield() {
        return "<br><br>" + ModLang.tr("Cuts all damage it takes by 95%. While it is up, another 5% of each hit reaches the hull.");
    }

    private static String missileClass() {
        return "<br><br>" + ModLang.tr("Bigger ships fire stronger missiles: cruiser x1.15, battlecruiser x1.3, battleship x1.5, capital x1.7, titan x1.9.");
    }
}
