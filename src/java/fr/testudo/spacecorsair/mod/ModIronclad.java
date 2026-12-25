package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.Mine;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.display.hud.InfoBar;
import fr.testudo.spacecorsair.engine.GameRenderer;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.textengine.TextSize;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import javax.microedition.khronos.opengles.GL10;

/**
 * v68 Ironclad armour and sub-turrets, whole faction (owner picks 2026-12-02, spec
 * space-corsair/proposals/ability-picks/specs/ironclad-armour.md; follow-ups ironclad + round 2 r2ironclad).
 * <ul>
 * <li>Player Ironclad hulls (ModShips faction "Ironclad Militia": Ironside, Sanctum, Tortoise, Tempest, Imperator,
 * Foundry Sentinel, plus Foundry): 250% hull = the base hull + armour worth 150% of it. While armour holds, each hit
 * puts 75% on the armour and 25% on the base hull. Hull regen and repair items touch the base hull only.</li>
 * <li>Armour comes back on death, or by a paid station repair: missing share x class base (cruisers and industrials
 * 10k, Tempest / Imperator 20k, Foundry Sentinel 30k) x level factor 0.5 (pilot level 1) to 1.0 (level 40), at most
 * 30k. Saved per owned hull (sector jumps, hull swaps, restarts).</li>
 * <li>Speed: +35% at zero armour, even steps on the way; a faint aura grows as the plates go. Heavy plates break off as
 * armour drops (any damage type) and leave fight marks.</li>
 * <li>Enemy and police Ironclad ships: 175% hull (armour 75%), same 75/25 split. Flagships and police titans (IMS
 * Bastion keeps its own shoot-off plates) and CCEF: none of this.</li>
 * <li>Sub-turrets on every Ironclad (player, enemy, police): 4 on cruisers / industrials and smaller, 6 on Tempest /
 * Imperator (battleships, battlecruisers), 8 on Foundry Sentinel. In combat each fires chip shots worth 5% of the
 * owner's gun DPS; kills a drone in 3 hits (34% of its max hull a hit, Kre'tari brood drones take 75% less); shoots
 * down incoming missiles and rockets within 900 (one hit each, then 1.5 s for that gun). Generic deck-gun sprites
 * placed by code until GPT's mounts arrive.</li>
 * </ul>
 * Numbers are ModTune keys (ironclad.*). Every entry point swallows its own errors. Emulator switch corsair_ironclad.
 */
public final class ModIronclad {
    private ModIronclad() {}

    static final String FACTION = "ironclad";
    static final String SENTINEL = "secret_ironclad";

    // ================================================================== numbers (owner picks; ModTune keys)
    static final float ARMOUR = 1.5f, ENEMY_ARMOUR = 0.75f, SPLIT = 0.75f, SPEED = 0.35f;
    static final float GUN_SHARE = 0.05f, DRONE_HIT = 0.34f, BROOD_CUT = 0.75f, RANGE = 900f;
    static final long MISSILE_MS = 1500;
    static final int REPAIR_S = 10000, REPAIR_M = 20000, REPAIR_L = 30000, REPAIR_CAP = 30000;
    static final float LV_LO = 0.5f;
    static final int LV_TOP = 40;
    static final long GUN_MS = 1000;        // [Claude pick, told] chip-shot cadence per sub-turret
    static final float SHOT_SPEED = 14f;    // [Claude pick, told] chip-shot speed (1,400 units/s)
    static final int BANDS = 8, ENEMY_BANDS = 4;   // [Claude pick, told] plate drops over the armour (player / NPC)

    static float armour() { return ModTune.f("ironclad.armour", ARMOUR, 0f, 5f); }
    static float enemyArmour() { return ModTune.f("ironclad.enemy_armour", ENEMY_ARMOUR, 0f, 5f); }
    static float splitShare() { return ModTune.f("ironclad.split", SPLIT, 0f, 1f); }
    static float speedMax() { return ModTune.f("ironclad.speed", SPEED, 0f, 2f); }
    static float gunShare() { return ModTune.f("ironclad.gun_share", GUN_SHARE, 0f, 1f); }
    static float droneHitShare() { return ModTune.f("ironclad.drone_hit", DRONE_HIT, 0f, 1f); }
    static float broodCut() { return ModTune.f("ironclad.brood_cut", BROOD_CUT, 0f, 1f); }
    static float range() { return ModTune.f("ironclad.range", RANGE, 100f, 5000f); }
    static long missileMs() { return (long) (1000 * ModTune.f("ironclad.missile_s", MISSILE_MS / 1000f, 0.1f, 30f)); }
    static long gunMs() { return (long) (1000 * ModTune.f("ironclad.gun_s", GUN_MS / 1000f, 0.1f, 30f)); }
    static int repairS() { return ModTune.i("ironclad.repair_s", REPAIR_S, 0, 1000000); }
    static int repairM() { return ModTune.i("ironclad.repair_m", REPAIR_M, 0, 1000000); }
    static int repairL() { return ModTune.i("ironclad.repair_l", REPAIR_L, 0, 1000000); }
    static int repairCap() { return ModTune.i("ironclad.repair_cap", REPAIR_CAP, 0, 1000000); }

    // ================================================================== pure rules (JVM test VIRON)
    /** One hit on armour {@code armour}: {hull part, armour left}. share goes to armour while it lasts, the rest and any overflow to the hull. */
    static float[] split(float dmg, float armour, float share) {
        if (dmg <= 0 || armour <= 0) return new float[] {Math.max(0f, dmg), Math.max(0f, armour)};
        float a = dmg * share, h = dmg - a;
        if (a > armour) { h += a - armour; a = armour; }
        return new float[] {h, armour - a};
    }

    /** Speed multiplier for an armour share left (1 = full): even steps to 1 + max at zero armour. */
    static float speedMult(float frac, float max) {
        return 1f + max * (1f - clamp01(frac));
    }

    /** Sub-turret count by hull class; the Foundry Sentinel (and anything bigger than a battleship) carries 8. */
    static int gunCount(int cls, boolean sentinel) {
        if (sentinel || cls == ModShips.TITAN || cls == ModShips.CAPITAL) return 8;
        if (cls == ModShips.BATTLESHIP || cls == ModShips.BATTLECRUISER) return 6;
        return 4;
    }

    /** Station repair base for a full armour refill by hull class. */
    static int repairBase(int cls, boolean sentinel, int s, int m, int l) {
        if (sentinel || cls == ModShips.TITAN || cls == ModShips.CAPITAL) return l;
        if (cls == ModShips.BATTLESHIP || cls == ModShips.BATTLECRUISER) return m;
        return s;
    }

    /** 0.5 at pilot level 1 rising evenly to 1.0 at level 40. */
    static float levelFactor(int lvl) {
        float t = clamp01((lvl - 1) / (float) (LV_TOP - 1));
        return LV_LO + (1f - LV_LO) * t;
    }

    /** Credits for the missing armour (0 when full). */
    static int price(float frac, int base, int lvl, int cap) {
        float miss = 1f - clamp01(frac);
        if (miss <= 0.0005f) return 0;
        return Math.max(1, Math.min(cap, (int) Math.ceil(miss * base * levelFactor(lvl))));
    }

    /** Damage of one sub-turret hit on a drone. */
    static float droneHit(float droneMax, boolean brood, float hit, float cut) {
        return droneMax * hit * (brood ? 1f - cut : 1f);
    }

    /** Damage of one chip shot: share of the owner's DPS over one reload. */
    static float chip(float dps, float share, long reloadMs) {
        return Math.max(0f, dps * share * reloadMs / 1000f);
    }

    /** Plate bands lost (0..bands) at an armour share left. */
    static int band(float frac, int bands) {
        return Math.max(0, Math.min(bands, (int) Math.floor((1f - clamp01(frac)) * bands + 1e-4f)));
    }

    /** Hull-local spot of sub-turret i of n as fractions of the drawn width / height (+y = stern), mirrored pairs. */
    static float[] slot(int i, int n) {
        int rows = Math.max(1, (n + 1) / 2);
        int row = i / 2;
        float y0 = rows == 2 ? -0.14f : rows == 3 ? -0.24f : -0.28f;
        float y1 = rows == 2 ? 0.16f : rows == 3 ? 0.22f : 0.30f;
        float y = rows == 1 ? 0f : y0 + (y1 - y0) * row / (rows - 1);
        float x = row == 0 ? 0.13f : 0.17f;   // narrower toward the bow
        return new float[] {i % 2 == 0 ? -x : x, y};
    }

    static float clamp01(float v) { return v < 0 ? 0 : v > 1 ? 1 : v; }

    // ================================================================== state
    static final int MAXG = 8;

    static final class Arm {
        final boolean player;
        float frac = 1f;              // armour share left
        int guns;
        int bands;                    // plate bands already shed
        final AtomicInteger pending = new AtomicInteger();   // plates to shed on the next draw (game thread adds, GL takes)
        float hu, hv;                 // last hit, hull-local fraction of the hull canvas
            long checked;
        int cls = -1;
        final float[] aim = new float[MAXG];
        final long[] reload = new long[MAXG], flash = new long[MAXG], tracer = new long[MAXG];
        final float[] tx = new float[MAXG], ty = new float[MAXG];
        int shots, downs, droneHits;
        Arm(boolean player) {
            this.player = player;
            for (int i = 0; i < MAXG; i++) { reload[i] = 150L * i; flash[i] = -100000; tracer[i] = -100000; aim[i] = Float.NaN; }
        }
    }

    static final Arm P = new Arm(true);
    private static final Map<Element, Arm> NPC = Collections.synchronizedMap(new WeakHashMap<Element, Arm>());
    static long clock;   // game ms

    // per-frame target lists (game thread)
    private static final List<Missile> missiles = new ArrayList<Missile>();
    private static final List<Element> drones = new ArrayList<Element>();
    private static final List<Element> hostiles = new ArrayList<Element>();
    private static final List<Element> own = new ArrayList<Element>();   // NPC Ironclads this frame

    // ================================================================== who is an Ironclad
    /** One immutable look at the player's hull, published whole (game, GL and UI threads all read it). */
    private static final class Snap {
        final PlayerShip ps;
        final long at;
        final boolean on;
        final int cls;
        final boolean sentinel;
        Snap(PlayerShip ps, long at, boolean on, int cls, boolean sentinel) {
            this.ps = ps; this.at = at; this.on = on; this.cls = cls; this.sentinel = sentinel;
        }
    }

    private static volatile Snap snap = new Snap(null, Long.MIN_VALUE / 2, false, -1, false);
    static volatile boolean foundryOk = true;   // owner card: Foundry (industrial) counts as Ironclad

    /** The local player flies an Ironclad hull (cached 200 ms). The emulator switch "force" takes any hull. */
    static boolean playerOn(PlayerShip ps) {
        return snap(ps).on;
    }

    private static Snap snap(PlayerShip ps) {
        long now = System.currentTimeMillis();
        Snap s = snap;
        if (ps == s.ps && now - s.at < 200) return s;
        boolean on = false, sentinel = false;
        int cls = -1;
        try {
            if (ps != null && !ps.removed && ps.shipSpec != null && ps == ObjectRegistry.INSTANCE.playerShip) {
                ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
                cls = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
                sentinel = h != null && SENTINEL.equals(h.art);
                String tv = tv();
                if (tv != null && tv.contains("force")) { on = true; if (tv.contains("sentinel")) sentinel = true; }
                else on = h != null && FACTION.equals(ModShips.factionKey(h)) && (foundryOk || !"foundry".equals(h.art));
            }
        } catch (Throwable t) {
            on = false;
        }
        s = new Snap(ps, now, on, cls, sentinel);
        snap = s;
        return s;
    }

    private static final Map<Element, long[]> npcCache = Collections.synchronizedMap(new WeakHashMap<Element, long[]>());

    /** NPC / police Ironclad (not flagships, police titans, CCEF, drones, co-op stand-ins). Looked at again every 3 s. */
    static boolean npcIronclad(Element e) {
        if (!(e instanceof Ennemis) || e.isPlayer || e.removed) return false;
        long now = System.currentTimeMillis();
        long[] c = npcCache.get(e);
        if (c != null && now - c[1] < 3000) return c[0] != 0;
        boolean r = false;
        try {
            if (Mod.isDrone(e) || ModAegisDrones.isDrone(e) || ModLan.isProxy(e) || ModCapitals.cap(e) != null || ModPoliceTitan.isPoliceTitan(e)
                || ModCcef.isCcef(e) || ModBoss.isBrood(e)) r = false;
            else if (ModPolice.isPolice(e) || ModSector.sectorPolice(e)) r = ModPolice.policeFactionOf(e) == ModEnemyGuns.IRONCLAD;
            else r = FACTION.equals(ModV34.factionOf(e));
            if (!r && testNpc != null && testNpc.contains(e)) r = true;
        } catch (Throwable t) {
            r = false;
        }
        npcCache.put(e, new long[] {r ? 1 : 0, now});
        return r;
    }

    private static Arm npc(Element e) {
        if (!npcIronclad(e)) return null;
        Arm a = NPC.get(e);
        if (a == null) {
            a = new Arm(false);
            int cls = -1;
            try { cls = ModV35.enemyClass((Ennemis) e); } catch (Throwable t) { /* default */ }
            a.cls = cls;
            a.guns = gunCount(cls, false);
            NPC.put(e, a);
        } else if (a.frac < 1f && e.life >= e.maxLife * 0.999f && e.maxLife > 0) {
            a.frac = 1f; a.bands = 0; a.pending.set(0);   // pooled ship respawned at full hull: fresh armour
        }
        return a;
    }

    // ================================================================== damage hook
    /**
     * Smali hook (hooks68_ironclad) in Element.applyDamage after ModResolute.enemyDamage, before ModScars.damage: the
     * part of a hit that reaches the base hull. The player's own applyDamage ends here after its shield, so this is
     * hull damage on every path (gunfire, skills, burns, mines, collisions, co-op host damage).
     */
    public static float damage(Element e, float f, Element sender, Projectile p) {
        try {
            if (e == null || f <= 0 || e.invincible || e instanceof Projectile) return f;
            Arm a;
            float max;
            if (e instanceof PlayerShip) {
                PlayerShip ps = (PlayerShip) e;
                if (!playerOn(ps) || ps.life <= 0) return f;
                a = P;
                max = armour() * ps.maxLife;
            } else {
                if (e.isPlayer || e.life <= 0) return f;
                a = npc(e);
                if (a == null) return f;
                max = enemyArmour() * e.maxLife;
            }
            if (max <= 0 || a.frac <= 0) return f;
            float[] r = split(f, a.frac * max, splitShare());
            a.frac = clamp01(r[1] / max);
            int b = band(a.frac, a.player ? BANDS : ENEMY_BANDS);
            if (b > a.bands) {
                a.pending.addAndGet(b - a.bands);
                a.bands = b;
                hitSpot(e, a, sender, p);
            }
            if (a.player) armourChanged = true;
            return r[0];
        } catch (Throwable t) {
            return f;
        }
    }

    private static final Vector2 tmp = new Vector2(), tmp2 = new Vector2();     // GL thread (draw, shed)
    private static final Vector2 gTmp = new Vector2(), gTmp2 = new Vector2();   // game thread (damage, guns)

    private static void hitSpot(Element e, Arm a, Element sender, Projectile p) {
        try {
            Vector2 at = p != null && p.position != null ? p.position : sender != null && sender != e ? sender.position : null;
            Drawable d = e.getDrawableObject();
            if (at == null || d == null) { a.hu = (float) (Math.random() - 0.5) * 0.6f; a.hv = (float) (Math.random() - 0.5) * 0.6f; return; }
            float W = ModScars.dimW(d), H = ModScars.dimH(d);
            if (W <= 0 || H <= 0) return;
            gTmp.set(at.x - e.position.x, at.y - e.position.y).applyRotatation(-Math.toRadians(e.spin));
            a.hu = Math.max(-0.4f, Math.min(0.4f, gTmp.x / W));
            a.hv = Math.max(-0.4f, Math.min(0.4f, gTmp.y / H));
        } catch (Throwable t) {
            // a plate still drops at the centre
        }
    }

    /** Hull info line (Ships screen / refit), EN + ES. */
    static String skillText() {
        return ModLang.tr("<b>Ironclad armour</b> (faction passive): armour worth 150% of the hull takes 75% of every hit until it is gone (250% hull in all). Plates break off as it drops and the ship gets faster, up to +35% at no armour. Armour comes back on death or by a station repair. Sub-turrets chip at anything in range, kill drones in 3 hits and shoot down incoming missiles.");
    }

    // ================================================================== save per owned hull
    private static String curKey;
    private static float savedFrac = -1;
    private static long saveAt;
    static volatile boolean armourChanged;
    private static long onAt = Long.MIN_VALUE / 2;   // game clock of the last live frame in the Ironclad (curKey)

    private static float load(String key) {
        SharedPreferences p = ModQol.prefs();
        if (p == null || key == null) return 1f;
        return clamp01(ModQol.saved(p, key, 1000) / 1000f);
    }

    /** Writes the flown hull's armour; true = stored (or nothing to store), false = held back, try again later. */
    private static boolean save(boolean now) {
        try {
            if (curKey == null) return true;
            if (Math.abs(P.frac - savedFrac) < 0.0005f) return true;
            if (!now && clock - saveAt < 2000) return false;
            SharedPreferences p = ModQol.prefs();
            if (p == null) return false;
            p.edit().putInt(curKey, Math.round(P.frac * 1000)).apply();
            savedFrac = P.frac;
            saveAt = clock;
            return true;
        } catch (Throwable t) {
            return false;   // saved next time
        }
    }

    /** The flown hull changed (or first frame): the old one is saved, the new one's armour is read. */
    private static void sync(PlayerShip ps) {
        String k = keyNow();
        if (k == null ? curKey == null : k.equals(curKey)) return;
        save(true);
        curKey = k;
        P.frac = load(k);
        savedFrac = P.frac;
        P.bands = band(P.frac, BANDS);
        P.pending.set(0);
        log("hull " + k + " armour=" + P.frac);
    }

    /** Smali hook (hooks68b) in PlayerShip.onDestroyed: the local player's ship blew up. */
    public static void playerDestroyed(PlayerShip ps) {
        try {
            if (ps != null && ps == ObjectRegistry.INSTANCE.playerShip) ModTestKit.playerDied();   // dev test kit (test profile only)
            if (ps != null && ps == ObjectRegistry.INSTANCE.playerShip) playerDied();
        } catch (Throwable t) {
            // ModCaps.tick still tries
        }
    }

    /** ModCaps.tick / playerDestroyed: the player died; the armour comes back (owner: on death). */
    static void playerDied() {
        try {
            // died in another hull: the Ironclad keeps its armour state. The hull is read from the last live frame, since
            // the current ship can read as none (or the next one) once the player is dead.
            if (curKey == null || clock - onAt > 1500) return;
            if (P.frac < 1f) log("death: armour restored from " + P.frac);
            P.frac = 1f; P.bands = 0; P.pending.set(0);
            save(true);
        } catch (Throwable t) {
            // restored next frame anyway
        }
    }

    // ================================================================== station repair (ModUi station toolbar)
    private static int classNow(PlayerShip ps) {
        return snap(ps).cls;
    }

    private static String keyNow() {
        SpaceObjectType t = ModV35.currentShip();
        return t == null ? null : "v68_armour_" + t.name();
    }

    /** Armour share of the flown hull: the live value, or the saved one when the hull was swapped since the last frame. */
    private static float fracNow() {
        String k = keyNow();
        return k != null && k.equals(curKey) ? P.frac : load(k);
    }

    /** Credits to refill the flown hull's armour now, -1 = nothing to repair here. Any thread (reads only). */
    static int repairPrice() {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            Snap s = snap(ps);
            if (ps == null || !s.on) return -1;
            int lvl = ModV34.playerLevel();
            int pr = price(fracNow(), repairBase(s.cls, s.sentinel, repairS(), repairM(), repairL()), lvl, repairCap());
            return pr <= 0 ? -1 : pr;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** Station toolbar label, null = hide the button. */
    static String repairLabel() {
        int pr = repairPrice();
        if (pr < 0) return null;
        return ModLang.fmt("Repair armour ({0} cr)", ModFaction.credits(pr));
    }

    static void repairAsk(final Activity a) {
        try {
            final int pr = repairPrice();
            if (pr < 0) return;
            int pct = Math.round(fracNow() * 100);
            new AlertDialog.Builder(a).setTitle(ModLang.tr("Repair armour?"))
                .setMessage(ModLang.fmt("Armour at {0}%. Refit the missing plates for {1} credits?", pct, ModFaction.credits(pr)))
                .setPositiveButton(ModLang.tr("Repair"), new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface d, int w) {
                        ModGameQueue.submit(new java.util.concurrent.Callable<String>() {
                            public String call() { return repairNow(); }
                        }, new ModGameQueue.Reply(a) {
                            void done(String msg) {
                                if (msg != null) android.widget.Toast.makeText(a, msg, android.widget.Toast.LENGTH_SHORT).show();
                                ModUi.refreshBar(a);
                            }
                        });
                    }
                })
                .setNegativeButton(ModLang.tr("Not now"), null).show();
        } catch (Throwable t) {
            // no dialog
        }
    }

    private static String repairNow() {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (ps == null || !ps.isDocked) return ModLang.tr("Dock at a station to repair armour.");
            if (!playerOn(ps)) return null;
            sync(ps);   // game thread (or a paused game): the hull swapped at this station is the one repaired
            int pr = repairPrice();
            if (pr < 0) return null;
            fr.testudo.spacecorsair.business.player.Inventory inv = ObjectRegistry.INSTANCE.game.playerCurrentShipInventory;
            if (inv.getCredit() < pr) return ModLang.tr("Not enough credits for the armour repair.");
            if (ModPrologue.active || !ModJournal.current().repair(curKey, pr)) return null;
            float was = P.frac;
            P.frac = 1f; P.bands = 0; P.pending.set(0);
            savedFrac = P.frac;
            saveAt = clock;
            ModDev.ev("ironclad", "armour repaired " + Math.round(was * 100) + "% -> 100% for " + pr + " cr");
            return ModLang.tr("Armour repaired.");
        } catch (Throwable t) {
            return null;
        }
    }

    // ================================================================== speed (+35% at no armour)
    private static PlayerShip forcePs;
    private static float forceBase = -1, forceSet = -1, forceWant = -1;

    private static void speed(PlayerShip ps, boolean on) {
        float f = ps.maxPouseeForce;
        if (forcePs != ps) { forcePs = ps; forceBase = f; }
        else if (f != forceSet && f != forceWant) forceBase = f;   // gear applied again, or another skill set its own force
        if (forceBase <= 0) { forceSet = f; return; }              // anchored: leave it
        float want = forceBase * (on ? speedMult(P.frac, speedMax()) : 1f);
        if (f > 0 && want != f) ps.maxPouseeForce = want;
        forceWant = want;
        forceSet = ps.maxPouseeForce;
    }

    // ================================================================== per frame (ModCaps.tick, game thread)
    private static float dpsCache;
    private static long dpsAt = -10000;

    static void tick(PlayerShip ps, long j) {
        try {
            if (j < 0) j = 0;
            clock += j;
            test(ps);
            if (ps == null) return;
            boolean on = playerOn(ps) && !ps.removed;
            if (on) { sync(ps); if (ps.life > 0) onAt = clock; }
            speed(ps, on && ps.life > 0);
            if (on) {
                Snap s = snap(ps);
                P.guns = gunCount(s.cls, s.sentinel);
                if (armourChanged || ps.isDocked) {
                    armourChanged = false;
                    if (!save(ps.isDocked)) armourChanged = true;   // held back by the 2 s throttle: try next frame
                }
            }
            if (ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            lists(ps);
            if (on && !ps.isDocked && ps.life > 0) {
                if (clock - dpsAt > 1000) { dpsAt = clock; dpsCache = Math.max(0f, ModFitting.fittedDps(ps)); }
                guns(ps, P, j, true, dpsCache);
            }
            for (int k = 0; k < own.size(); k++) {
                Element e = own.get(k);
                Arm a = NPC.get(e);
                if (a == null) continue;
                Ennemis en = (Ennemis) e;
                if (!engaged(en)) { aimIdle(a, j); continue; }
                float dps = en.milleSecBetweenShots > 0 ? en.bulletDamage * 1000f / en.milleSecBetweenShots : 0;
                guns(e, a, j, false, dps);
            }
            logLine(ps);
        } catch (Throwable t) {
            if (errLogs++ < 5) log("tick error " + t);
        }
    }

    private static boolean alive(Element e) {
        return e != null && !e.removed && e.life > 0;
    }

    private static boolean missileAlive(Missile m) {
        return m != null && !m.removed && m.lifeTimeInMilli > 0;
    }

    /** Player side: the player, its drones, the co-op stand-in. */
    private static boolean playerSide(Element e) {
        return e != null && (e.isPlayer || Mod.isDrone(e));
    }

    /** Kre'tari brood drones (owner: 75% less from sub-turrets): the Hive Bay's alien drones and the Empress's brood. */
    static boolean brood(Element e) {
        try {
            return (Mod.isDrone(e) && !ModLan.isAlly(e)) || ModBoss.isBrood(e);
        } catch (Throwable t) {
            return false;
        }
    }

    /** One pass over the level: missiles, drones, things hostile to the player, NPC Ironclads. */
    private static void lists(PlayerShip ps) {
        missiles.clear(); drones.clear(); hostiles.clear(); own.clear();
        List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (e == null || e.removed) continue;
            if (e instanceof Missile) { if (missileAlive((Missile) e)) missiles.add((Missile) e); continue; }
            if (e instanceof Projectile || e.isParticule || e instanceof Mine || e.life <= 0 || e == ps) continue;
            boolean drone = (Mod.isDrone(e) && !ModLan.isAlly(e)) || ModAegisDrones.isDrone(e) || ModBoss.isBrood(e);
            if (drone) { drones.add(e); continue; }
            if (e instanceof Ennemis && npcIronclad(e)) { if (npc(e) != null) own.add(e); }
            if (!playerSide(e) && ModV35.standing(e) == -1) hostiles.add(e);
        }
    }

    /** An NPC Ironclad is in combat while its target is the player's side. */
    private static boolean engaged(Ennemis en) {
        Element t = en.attackTarget;
        return alive(t) && playerSide(t) && t.position.distance(en.position) < 2500;
    }

    private static Element lastHitByPlayer;
    private static long lastHitAt;

    /** ModLive.hit: the player's hits mark the ship it is fighting (police / faction ships count only then). */
    static void playerHit(Element target, Projectile p) {
        try {
            Long fired = p != null ? chips.remove(p) : null;   // sub-turret rounds never start a fight with police / faction ships
            if (fired != null && clock - fired <= 250 + (long) (range() * 1.15f / (SHOT_SPEED * 0.1f))) return;
            if (p != null && p.sender != null && p.sender.isPlayer && target != null && !target.isPlayer) { lastHitByPlayer = target; lastHitAt = clock; }
        } catch (Throwable t) { /* none */ }
    }

    /** Sub-turret rounds in flight, by fire time. Bullets are pooled: a mark older than a round's flight is stale (the bullet was reused). */
    private static final Map<Projectile, Long> chips = Collections.synchronizedMap(new WeakHashMap<Projectile, Long>());

    /** The player's sub-turrets may shoot e: hostile, and police / faction / CCEF ships only once they fight the player. */
    private static boolean playerMayShoot(Element e) {
        if (!(e instanceof Ennemis)) return true;   // hostile flagships, freighters chasing the player
        Ennemis en = (Ennemis) e;
        boolean lawful = ModPolice.isPolice(e) || ModSector.sectorPolice(e) || ModCcef.isCcef(e);
        if (!lawful) return true;
        return playerSide(en.attackTarget) || (e == lastHitByPlayer && clock - lastHitAt < 4000);
    }

    private static void guns(Element self, Arm a, long j, boolean player, float dps) {
        int n = Math.min(MAXG, a.guns);
        if (n <= 0) return;
        float R = range();
        Drawable d = self.getDrawableObject();
        float W = d == null ? 200 : ModScars.dimW(d), H = d == null ? 200 : ModScars.dimH(d);
        for (int i = 0; i < n; i++) {
            a.reload[i] -= j;
            if (a.reload[i] > 0) continue;
            float[] sl = slot(i, n);
            ModFx.local(self.position, self.spin, sl[0] * W, sl[1] * H, gTmp2);
            float gx = gTmp2.x, gy = gTmp2.y;
            Missile m = missile(self, player, R);
            if (m != null) { down(self, a, i, gx, gy, m); a.reload[i] = missileMs(); continue; }
            Element dr = drone(self, player, R);
            if (dr != null) { hitDrone(self, a, i, gx, gy, dr); a.reload[i] = gunMs(); continue; }
            Element t = player ? hostile(self, R) : enemyTarget((Ennemis) self, R);
            if (t != null && dps > 0) { shoot(self, a, i, gx, gy, t, chip(dps, gunShare(), gunMs())); a.reload[i] = gunMs(); continue; }
            a.reload[i] = 200;   // nothing in range: look again soon
        }
    }

    private static void aimIdle(Arm a, long j) {
        for (int i = 0; i < MAXG; i++) if (a.reload[i] > 0) a.reload[i] -= j;
    }

    /** Nearest incoming missile or rocket within range of the owner fired by the other side. */
    private static Missile missile(Element self, boolean player, float R) {
        Missile best = null;
        float bd = R;
        for (int k = 0; k < missiles.size(); k++) {
            Missile m = missiles.get(k);
            if (!missileAlive(m) || m.sender == null || m.sender == self) continue;
            if (player ? playerSide(m.sender) : !playerSide(m.sender)) continue;
            Element mt = m.target;   // incoming = aimed at this ship (the player: at its side), or unguided
            if (mt != null && mt != self && !(player && playerSide(mt))) continue;
            float dd = m.position.distance(self.position);
            if (dd < bd) { bd = dd; best = m; }
        }
        return best;
    }

    private static Element drone(Element self, boolean player, float R) {
        Element best = null;
        float bd = R;
        for (int k = 0; k < drones.size(); k++) {
            Element e = drones.get(k);
            if (!alive(e)) continue;
            boolean mine = Mod.isDrone(e);   // the player's (Hive Bay) drones
            if (player == mine) continue;
            if (player && ModAegisDrones.isDrone(e) && !playerSide(((Ennemis) e).attackTarget)) continue;   // police escorts that leave the player alone
            float dd = e.position.distance(self.position);
            if (dd < bd) { bd = dd; best = e; }
        }
        return best;
    }

    private static Element hostile(Element self, float R) {
        Element lh = lastHitByPlayer;
        if (alive(lh) && clock - lastHitAt < 4000 && lh.position.distance(self.position) < R && hostiles.contains(lh) && playerMayShoot(lh)) return lh;
        Element best = null;
        float bd = R;
        for (int k = 0; k < hostiles.size(); k++) {
            Element e = hostiles.get(k);
            if (!alive(e) || !playerMayShoot(e)) continue;
            float dd = e.position.distance(self.position);
            if (dd < bd) { bd = dd; best = e; }
        }
        return best;
    }

    private static Element enemyTarget(Ennemis en, float R) {
        Element t = en.attackTarget;
        if (alive(t) && playerSide(t) && t.position.distance(en.position) < R) return t;
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (alive(ps) && !ps.isDocked && ps.position.distance(en.position) < R) return ps;
        return null;
    }

    private static float angTo(float x, float y, float tx, float ty) {
        return (float) Math.toDegrees(Math.atan2(ty - y, tx - x)) + 90;   // sprite / bullet rotation: local -y points at it
    }

    private static void down(Element self, Arm a, int i, float gx, float gy, Missile m) {
        a.aim[i] = angTo(gx, gy, m.position.x, m.position.y);
        a.tx[i] = m.position.x; a.ty[i] = m.position.y; a.tracer[i] = clock; a.flash[i] = clock;
        m.radiusDamage = 0;
        m.damage = 0;
        m.lifeTimeInMilli = 0;   // gone next physics step, harmless
        a.downs++;
        ModFx.part("fx_core", m.position.x, m.position.y, 0, 0, 220, 30, 140, 1.0f, 0.75f, 0.35f, 1.0f, true, true);
        ModLive.fx("fx_sparks_sheet", 4, 16, m.position.x, m.position.y, 90, 360, 1.0f, 0.8f, 0.45f, true);
        ModSound.play("wpn_auto", self.isPlayer ? 0.35f : 0.22f, 1.5f, 120);
        if (a.downs <= 20) log((a.player ? "player" : "npc") + " shot down " + m.getClass().getSimpleName() + " at " + Math.round(m.position.distance(self.position)));
    }

    private static void hitDrone(Element self, Arm a, int i, float gx, float gy, Element dr) {
        a.aim[i] = angTo(gx, gy, dr.position.x, dr.position.y);
        a.tx[i] = dr.position.x; a.ty[i] = dr.position.y; a.tracer[i] = clock; a.flash[i] = clock;
        float dmg = droneHit(dr.maxLife, brood(dr), droneHitShare(), broodCut());
        float before = dr.life;
        float ad = abilityDroneHit(dr);
        if (ad > 0) dmg = ad;   // Spartan drone: its own hp, ModResolute routes the hit into ModDrones
        dr.applyDamage(dmg, self, null);
        a.droneHits++;
        ModLive.fx("fx_sparks_sheet", 4, 16, dr.position.x, dr.position.y, 70, 300, 1.0f, 0.8f, 0.45f, true);
        ModSound.play("wpn_auto", self.isPlayer ? 0.35f : 0.22f, 1.4f, 120);
        if (a.droneHits <= 20) log((a.player ? "player" : "npc") + " drone hit " + Math.round(before) + " -> " + Math.round(dr.life) + "/" + Math.round(dr.maxLife) + (brood(dr) ? " brood" : ""));
    }

    private static java.lang.reflect.Method subTurretHit;
    private static boolean subTurretLooked;

    /**
     * Spartan drones (v65, ModDrones) keep their hp outside the element: ModDrones.subTurretHit gives one sub-turret
     * hit (34% of the drone's own hull), 0 for anything else. Looked up by name so this builds with or without v65.
     */
    private static float abilityDroneHit(Element e) {
        try {
            if (!subTurretLooked) {
                subTurretLooked = true;
                Class<?> c = Class.forName("fr.testudo.spacecorsair.mod.ModDrones", false, ModIronclad.class.getClassLoader());
                subTurretHit = c.getDeclaredMethod("subTurretHit", Element.class);
                subTurretHit.setAccessible(true);
            }
            if (subTurretHit == null || !"Drone".equals(e.getClass().getSimpleName())) return 0f;
            Object r = subTurretHit.invoke(null, e);
            return r instanceof Number ? ((Number) r).floatValue() : 0f;
        } catch (Throwable t) {
            return 0f;   // no v65 in this build
        }
    }

    @SuppressWarnings("unchecked")
    private static void shoot(Element self, Arm a, int i, float gx, float gy, Element t, float dmg) {
        if (dmg <= 0) return;
        float dist = (float) Math.hypot(t.position.x - gx, t.position.y - gy);
        float tt = dist / (SHOT_SPEED * 100f);
        float ax = t.position.x + t.speed.x * 100f * tt, ay = t.position.y + t.speed.y * 100f * tt;
        float ang = angTo(gx, gy, ax, ay);
        a.aim[i] = ang;
        EnergyBullet p = fr.testudo.spacecorsair.business.factory.GamePools.newEnnergyBullet()
            .init(dmg, 2, self, 1.0f, 1.0f, 0.75f, 0.35f, ModWeapons.TAG[ModWeapons.AUTO]);
        p.lifeTimeInMilli = (long) (range() * 1.15f / (SHOT_SPEED * 0.1f));
        p.position.set(gx, gy);
        p.speed.set(0.0f, -SHOT_SPEED).applyRotatation(Math.toRadians(ang));
        p.spin = ang;
        ((List<Object>) (List) ObjectRegistry.INSTANCE.game.currentLevel.toAdd).add(p);
        if (a.player) chips.put(p, clock);
        a.flash[i] = clock;
        a.shots++;
        ModSound.play("wpn_auto", self.isPlayer ? 0.25f : 0.15f, 1.6f, 160);
    }

    // ================================================================== drawing
    private static String gunTex() {
        String n = ModArt.familyTurretName(ModWeapons.AUTO, ModShips.FRIGATE);
        return n != null ? n : "fx_core";
    }

    /** Sub-turrets, tracers, muzzle flashes, plates breaking off (world coordinates). */
    private static void draw(Element e, Arm a, Drawable d) {
        float W = ModScars.dimW(d), H = ModScars.dimH(d), side = Math.max(W, H);
        if (side <= 0) return;
        for (int k = a.pending.getAndSet(0); k > 0; k--) shed(e, a, W, H, side);
        int n = Math.min(MAXG, a.guns);
        if (n <= 0) return;
        String tex = gunTex();
        float gs = Math.max(14f, Math.min(42f, side * 0.075f));
        for (int i = 0; i < n; i++) {
            float[] sl = slot(i, n);
            ModFx.local(e.position, e.spin, sl[0] * W, sl[1] * H, tmp2);
            float gx = tmp2.x, gy = tmp2.y;
            float rot = Float.isNaN(a.aim[i]) || clock - a.flash[i] > 3000 ? e.spin : a.aim[i];   // idle guns face forward
            ModFx.spr(tex, gx, gy, gs, gs, rot, 0.85f, 0.82f, 0.78f, 1f, false);
            float fl = Math.max(0f, 1f - (clock - a.flash[i]) / 110f);
            if (fl > 0) {
                tmp.set(0, -gs * 0.55f).applyRotatation(Math.toRadians(rot));
                ModFx.spr("fx_core", gx + tmp.x, gy + tmp.y, gs * 0.8f * fl, gs * 0.8f * fl, 0, 1.0f, 0.75f, 0.35f, fl, true);
            }
            float tr = Math.max(0f, 1f - (clock - a.tracer[i]) / 90f);
            if (tr > 0) ModFx.strip("fx_beam", gx, gy, a.tx[i], a.ty[i], gs * 0.18f, 1.0f, 0.8f, 0.45f, 0.8f * tr, true);
        }
    }

    /** Heavy plates break off where the last hit landed and tumble away; the bared hull gets a fight mark. */
    private static void shed(Element e, Arm a, float W, float H, float side) {
        if (ModVfx.quality() == ModVfx.LOW) return;
        ModFx.local(e.position, e.spin, a.hu * W * 0.8f, a.hv * H * 0.8f, tmp2);
        float hx = tmp2.x, hy = tmp2.y;
        float ox = hx - e.position.x, oy = hy - e.position.y;
        float ol = (float) Math.sqrt(ox * ox + oy * oy);
        if (ol < 1) { ox = 0; oy = 1; ol = 1; }
        ox /= ol; oy /= ol;
        boolean art = ModArt.lazyTex("fx_hull_plate_1") != null;
        int pieces = side > 400 ? 3 : 2;
        float size = side * (side > 400 ? 0.11f : 0.15f);
        for (int k = 0; k < pieces; k++) {
            double ang = Math.atan2(oy, ox) + (Math.random() - 0.5) * 1.4;
            float sp = side * (0.2f + 0.3f * (float) Math.random());
            float px = hx + (float) (Math.random() - 0.5) * size * 0.5f, py = hy + (float) (Math.random() - 0.5) * size * 0.5f;
            float vx = e.speed.x * 100 + (float) Math.cos(ang) * sp, vy = e.speed.y * 100 + (float) Math.sin(ang) * sp;
            float sz = size * (0.75f + 0.5f * (float) Math.random());
            if (art) ModScars.debris("fx_hull_plate_" + (1 + (int) (Math.random() * 4)), 1, 1, 0, px, py, sz, 3200, vx, vy);
            else ModScars.debris("debris_sheet", 4, 4, (int) (Math.random() * 16), px, py, sz, 3200, vx, vy);
        }
        if (ModArt.lazyTex("fx_armour_chip_01") != null) {
            for (int k = 0; k < 4; k++) {
                int c = 1 + (int) (Math.random() * 24);
                double ang = Math.atan2(oy, ox) + (Math.random() - 0.5) * 2.0;
                float sp = side * (0.4f + 0.4f * (float) Math.random());
                ModFx.part(c < 10 ? "fx_armour_chip_0" + c : "fx_armour_chip_" + c, hx, hy, (float) Math.cos(ang) * sp, (float) Math.sin(ang) * sp, 700, side * 0.03f, side * 0.02f, 1, 1, 1, 1, false, true);
            }
        }
        ModLive.fx("fx_sparks_sheet", 4, 16, hx, hy, size * 1.3f, 420, 1.0f, 0.7f, 0.4f, true);
        ModScars.plateMark(e, hx, hy);
        ModSound.play("hull_breach", 0.3f, 1.3f, 400);
    }

    // ------------------------------------------------------------------ #21 armour look (GPT art, owner Keep 2026-12-08)
    /** Per hull texture: {<art>_armoured, <art>_stripped}, or an empty array when the pair does not ship. */
    private static final Map<Texture, String[]> PLATES = Collections.synchronizedMap(new WeakHashMap<Texture, String[]>());
    private static final String[] NO_PLATES = new String[0];

    private static String[] plateArt(Texture t) {
        String[] n = PLATES.get(t);
        if (n == null) {
            String a = ModArt.artOf(t);
            if (a == null) a = ModArt.nameOf(t);
            n = a != null && ModV35.art(a + "_armoured") && ModV35.art(a + "_stripped") ? new String[] {a + "_armoured", a + "_stripped"} : NO_PLATES;
            if (ModArt.listed()) PLATES.put(t, n);
        }
        return n;
    }

    /**
     * Right after the hull, before marks and lights: the stripped hull, with the armoured hull over it at the armour share
     * left (so the plates fade off as armour is lost). Only once both are on the GPU (asset packs); else the plain hull.
     */
    private static void plates(Drawable d, float frac, float x, float y, float spin) {
        Texture t = d.myTexture;
        if (t == null) return;
        String[] n = plateArt(t);
        if (n.length == 0) return;
        Texture arm = ModArt.ready(n[0]), str = ModArt.ready(n[1]);
        if (arm == null || str == null) return;
        float w = ModScars.dimW(d), h = ModScars.dimH(d);
        if (w <= 0 || h <= 0) return;
        float f = clamp01(frac);
        if (f < 0.995f) ModFx.sprTex(str, x, y, w, h, spin, 1f, 1f, 1f, 1f, false, 0, 0, 1, 1);
        if (f > 0.005f) ModFx.sprTex(arm, x, y, w, h, spin, 1f, 1f, 1f, f, false, 0, 0, 1, 1);
    }

    /** ModCaps.drawOver, first: the player's armour look (camera-relative, like the hull). */
    static void skin(PlayerShip ps) {
        try {
            if (!playerOn(ps) || ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            Drawable d = ps.getDrawableObject();
            if (d == null) return;
            Vector2 c = GameRenderer.screenCenter;
            try {
                ModFx.relative = true;
                plates(d, P.frac, c.x, c.y, ps.spin);
            } finally {
                ModFx.relative = false;
            }
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain, right after the hull: an NPC Ironclad's armour look (not while it warps out). */
    static void skinEnemy(Element e) {
        try {
            Arm a = NPC.get(e);
            if (a == null || e.removed || ModWarpOut.active(e) || !npcIronclad(e)) return;
            Drawable d = e.getDrawableObject();
            if (d != null) plates(d, a.frac, e.position.x, e.position.y, e.spin);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModCaps.drawUnder: the player's speed aura, fainter the more armour is left. */
    static void under(PlayerShip ps) {
        try {
            if (!playerOn(ps) || ps.removed || ps.life <= 0) return;
            float lost = 1f - P.frac;
            if (lost < 0.02f) return;
            Drawable d = ps.getDrawableObject();
            if (d == null) return;
            float side = ModLive.sizeOf(d);
            float pulse = 0.85f + 0.15f * (float) Math.sin(clock / 260.0);
            float al = (0.06f + 0.3f * lost) * pulse;
            float sz = side * (1.35f + 0.25f * lost);
            if (ModArt.lazyTex("fx_ironclad_speed_aura") != null) {
                ModFx.spr("fx_ironclad_speed_aura", ps.position.x, ps.position.y, sz, sz, ps.spin, 1.0f, 0.82f, 0.45f, al, true);   // tail = stern
            } else {
                ModFx.spr("fx_glow", ps.position.x, ps.position.y, sz * 1.05f, sz * 1.05f, 0, 1.0f, 0.8f, 0.45f, al * 0.7f, true);
            }
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModCaps.drawOver: the player's sub-turrets and falling plates. */
    static void over(PlayerShip ps, Drawable d) {
        try {
            if (d == null || !playerOn(ps) || ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            draw(ps, P, d);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain after the hull: an NPC Ironclad's sub-turrets and falling plates. */
    static void overEnemy(Element e) {
        try {
            Arm a = NPC.get(e);
            if (a == null || e.removed || !npcIronclad(e)) return;
            Drawable d = e.getDrawableObject();
            if (d != null) draw(e, a, d);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** FX batch 2 (read only): armour share left, 1 = full; player only when it flies an Ironclad, -1 = no armour tracked. */
    static float armourFrac(Element e) {
        if (e instanceof PlayerShip) return e == ObjectRegistry.INSTANCE.playerShip && "ironclad".equals(ModShips.factionKey((PlayerShip) e)) ? P.frac : -1;
        Arm a = e == null ? null : NPC.get(e);
        return a == null ? -1 : a.frac;
    }

    /** ModWreck.onDestroyed: an NPC's armour state goes with it (pooled ships come back with full armour). */
    static void died(Element e) {
        try {
            if (e != null && !(e instanceof PlayerShip)) { NPC.remove(e); npcCache.remove(e); }
        } catch (Throwable t) { /* gone anyway */ }
    }

    // ================================================================== HUD armour bar (owner card pending: recommended "thin bar")
    static volatile boolean hudBar = true;
    private static InfoBar bar;
    private static Object barFor;
    private static String barText;
    private static int barA = -1, barB = -1;

    /** ModQol.drawHud (GL thread): a thin steel bar with the armour number over the hull bar. */
    static void hud(GL10 gl, PlayerShip ps) {
        try {
            if (!hudBar || ps == null || !playerOn(ps) || GameRenderer.lifeBar == null) return;
            InfoBar lb = GameRenderer.lifeBar;
            if (bar == null || barFor != lb) {
                bar = new InfoBar(new Vector2(lb.centerPosition.x, lb.centerPosition.y - lb.height / 2f - 5f), (int) lb.witdh, 6);
                bar.setValueColor(0.95f, 0.78f, 0.80f, 0.86f);
                barFor = lb;
            }
            bar.setValue(100f * P.frac);
            bar.draw(gl);
            int a0 = Math.round(P.frac * armour() * ps.maxLife), a1 = Math.round(armour() * ps.maxLife);
            if (barText == null || a0 != barA || a1 != barB) { barText = ModLang.tr("ARMOUR") + " " + a0 + " / " + a1; barA = a0; barB = a1; }
            int x = (int) (lb.centerPosition.x + lb.witdh / 2.0f + 10.0f);
            GameRenderer.drawText(gl, barText, x, GameRenderer.screenWidthY - (int) (lb.centerPosition.y - lb.height / 2f - 5f) - 7,
                0.95f, 0.78f, 0.80f, 0.86f, true, TextSize.LITTLE);
        } catch (Throwable t) {
            // HUD is cosmetic
        }
    }

    // ================================================================== emulator switch corsair_ironclad
    // Values (comma list): "force" = rules on any flown hull ("sentinel" = 8 guns, 30k base); "log" = one line a second;
    // "god" = the hull never drops under 30%; "npc" = enemies within 2500 become Ironclads; "half" = armour set to 50% once;
    // "missile" = a hostile missile is launched at the player every 4 s; "hit" = every 1.5 s the player takes 30% of its hull
    // and test NPCs 20% (through applyDamage); "aggro" = test NPCs attack the player.
    private static long logNext, missileNext, hitNext;
    private static String tvCache, testSeen;
    private static long tvAt;
    private static boolean halfDone;
    private static List<Element> testNpc;
    private static int logs, errLogs;

    private static String tv() {
        long now = System.currentTimeMillis();
        if (now - tvAt > 1000) { tvAt = now; tvCache = ModDev.testValue("corsair_ironclad"); }
        return tvCache;
    }

    private static void test(PlayerShip ps) {
        String tv = tv();
        if (tv == null || ps == null) return;
        if (!tv.equals(testSeen)) { testSeen = tv; log("test switch " + tv); }
        if (tv.contains("god") && ps.life < ps.maxLife * 0.3f) ps.life = ps.maxLife * 0.3f;
        if (tv.contains("half") && !halfDone && playerOn(ps)) { halfDone = true; sync(ps); P.frac = 0.5f; P.bands = band(0.5f, BANDS); armourChanged = true; log("test armour 50%"); }
        if (tv.contains("npc")) {
            if (testNpc == null) testNpc = new ArrayList<Element>();
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Ennemis) || !alive(e) || testNpc.contains(e) || Mod.isDrone(e) || ModAegisDrones.isDrone(e)) continue;
                if (e.position.distance(ps.position) > 2500 || testNpc.size() > 12) continue;
                testNpc.add(e);
                npcCache.remove(e);
                log("test npc ironclad " + e.getClass().getSimpleName() + " hull=" + Math.round(e.maxLife));
            }
        }
        long now = System.currentTimeMillis();
        if (tv.contains("aggro") && !ps.isDocked && ps.life > 0) {
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (e instanceof Ennemis && alive(e) && !Mod.isDrone(e) && e.position.distance(ps.position) < 2500) ((Ennemis) e).attackTarget = ps;
            }
        }
        if (tv.contains("hit") && now >= hitNext && !ps.isDocked && ps.life > 0) {
            hitNext = now + 1500;
            testHits(ps);
        }
        if (tv.contains("missile") && now >= missileNext && !ps.isDocked && ps.life > 0) {
            missileNext = now + 4000;
            testMissile(ps);
        }
    }

    /** "hit": the player takes 30% of its hull through applyDamage (shield first, then the hook), test NPCs take 20%. */
    private static void testHits(PlayerShip ps) {
        try {
            float a0 = P.frac;
            float l0 = ps.life;
            float dmg = ps.maxLife * 0.3f;
            if (tv().contains("god") && P.frac <= 0) dmg = Math.min(dmg, ps.life - ps.maxLife * 0.31f);   // god: no armour left, the hull stops at 31%
            if (dmg > 0) ps.applyDamage(dmg, null, null);
            log("test hit player armour " + Math.round(a0 * 1000) / 10f + "% -> " + Math.round(P.frac * 1000) / 10f + "% hull " + Math.round(l0) + " -> " + Math.round(ps.life) + " bands=" + P.bands + " price=" + repairPrice());
            if (testNpc == null) return;
            for (int i = 0; i < testNpc.size(); i++) {
                Element e = testNpc.get(i);
                if (!alive(e)) continue;
                Arm a = NPC.get(e);
                float f0 = a == null ? 1f : a.frac, h0 = e.life;
                e.applyDamage(e.maxLife * 0.2f, ps, null);
                a = NPC.get(e);
                log("test hit npc " + e.getClass().getSimpleName() + " armour " + Math.round(f0 * 100) + "% -> " + (a == null ? "none" : Math.round(a.frac * 100) + "%")
                    + " hull " + Math.round(h0) + " -> " + Math.round(e.life) + "/" + Math.round(e.maxLife) + (a == null ? "" : " bands=" + a.bands));
            }
        } catch (Throwable t) {
            log("test hit failed " + t);
        }
    }

    private static void testMissile(PlayerShip ps) {
        try {
            Element from = null;
            float bd = 1e9f;
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Ennemis) || !alive(e) || Mod.isDrone(e)) continue;
                float d = e.position.distance(ps.position);
                if (d < bd) { bd = d; from = e; }
            }
            boolean ok = from != null && ModMissile.policeMissile(from, 1f);
            log("test missile launched=" + ok);
        } catch (Throwable t) {
            log("test missile failed " + t);
        }
    }

    private static void logLine(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now < logNext) return;
        String tv = tv();
        if (tv == null || !tv.contains("log")) return;
        logNext = now + 1000;
        Snap sn = snap(ps);
        StringBuilder sb = new StringBuilder("ironclad p on=").append(sn.on).append(" cls=").append(sn.cls)
            .append(" armour=").append(Math.round(P.frac * 1000) / 10f).append("% hull=").append(Math.round(ps.life)).append("/").append(Math.round(ps.maxLife))
            .append(" force=").append(ps.maxPouseeForce).append(" base=").append(forceBase).append(" guns=").append(P.guns)
            .append(" shots=").append(P.shots).append(" downs=").append(P.downs).append(" droneHits=").append(P.droneHits)
            .append(" price=").append(repairPrice()).append(" missiles=").append(missiles.size()).append(" drones=").append(drones.size())
            .append(" hostiles=").append(hostiles.size());
        P.shots = 0;
        synchronized (NPC) {
            for (Map.Entry<Element, Arm> en : NPC.entrySet()) {
                Arm a = en.getValue();
                Element e = en.getKey();
                if (e == null || e.removed) continue;
                sb.append(" | npc ").append(e.getClass().getSimpleName()).append(" armour=").append(Math.round(a.frac * 100)).append("% life=")
                    .append(Math.round(e.life)).append("/").append(Math.round(e.maxLife)).append(" guns=").append(a.guns).append(" shots=").append(a.shots)
                    .append(" downs=").append(a.downs).append(" droneHits=").append(a.droneHits);
                a.shots = 0;
            }
        }
        android.util.Log.i("CorsairMod", sb.toString());
    }

    private static void log(String s) {
        if (logs++ < 300) android.util.Log.i("CorsairMod", "ironclad " + s);
    }
}
