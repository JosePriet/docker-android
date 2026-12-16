package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.ennemis.EnnemisSpec;
import fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel;
import fr.testudo.spacecorsair.business.player.PlayerCanon;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.projectiles.LaserBeam;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.GameRenderer;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;

import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v65 Spartan drone boats (owner picks 2026-12-02, space-corsair/proposals/ability-picks/specs/spartan-drones.md; picks page
 * mantis B/B/B, verdant A/C/C; follow-ups "drones" q1 B, q2 A, q3 A, q4 A, q5 A, q6 A).
 * <ul>
 * <li>Mantis feathers: s3 one pair (40% of one turret's damage per second each), s4 a stronger pair (55%), s5 two pairs
 * (45% each). Each feather has 9% of the ship's hull. They leave the hull when something on screen was shot by the ship
 * or shot it in the last 5 s, orbit close and fire the equipped turret's shot (family, colour, ModShots look). At 0 hull
 * a feather is disabled: it flies home smoking and sparking, clamps on and repairs for 6 s (green ring) before it can
 * launch again.</li>
 * <li>Verdant wings: one wing at s1-s3, two at s4-s5. A docked wing launches on its own at the target the ship is
 * shooting when it is within 2,500 units, dives orange-hot with an ion trail and blows: radius 500, damage = 4 s of the
 * ship's gun damage per second x 40 / 55 / 70 / 85 / 100% by stage, at most 1.5% of a titan, flagship, capital or boss
 * hull, knockback 700 on destroyers and smaller, flipbook, shockwave, debris, a small shake near the player. Wing hull
 * 15% of the ship's. A glowing stub regrows on the hull: 11 s after a blast, 7 s when it was shot down.</li>
 * <li>Refits (follow-up q1 B): drone hull +50% and repair / regrow time -15% at refit level 10, evenly from level 1.</li>
 * <li>Enemies keep aiming at the ship; their shots hit drones in the way. Enemy and police Mantis s5 launch four
 * feathers at the player (same numbers, their own gun). Co-op: the host flies the guest's drones next to its stand-in
 * (ModLan MSG_DRONES: the guest sends its gun, the host sends the slot states back for the guest's own hull).</li>
 * <li>Sanctum / Ironclad sub-turrets (v68): every drone here is a {@link Drone}; {@link #subTurretHit} takes 34% of its
 * hull (3 hits).</li>
 * </ul>
 * Parts are cut from the current stage art by src/gendrones65.py (GPT feathers replace them later). Numbers are ModTune
 * keys (drones.*). Every entry point swallows its own errors.
 */
public final class ModDrones {
    private ModDrones() {}

    static final int NONE = -1, MANTIS = 0, VERDANT = 1;
    static final String[] ARTS = {"mantis", "verdant"};

    // ================================================================== numbers (owner spec; ModTune keys)
    static final float M_SHARE_S3 = 0.40f, M_SHARE_S4 = 0.55f, M_SHARE_S5 = 0.45f;
    static final float M_HULL = 0.09f;
    static final long M_REPAIR_MS = 6000;
    static final float V_RANGE = 2500f, V_RADIUS = 500f, V_PUSH = 700f, V_SECONDS = 4f, V_BIG_PCT = 0.015f, V_HULL = 0.15f;
    static final long V_REGROW_MS = 11000, V_DOWN_MS = 7000;
    static final float[] V_STAGE = {0.40f, 0.55f, 0.70f, 0.85f, 1.00f};
    static final float REFIT_HULL = 0.50f, REFIT_TIME = 0.15f;
    static final long MEMORY_MS = 5000;
    static final float SUB_HIT = 0.34f;          // ironclad spec: Sanctum / Ironclad sub-turrets kill a drone in 3 hits
    // [Claude picks, told in thread]
    static final long RECALL_MS = 3000;          // feathers fly home 3 s after the last valid target
    static final float ORBIT = 0.62f;            // feather orbit radius: this x the hull size + 140
    static final float ORBIT_S = 9f;             // one orbit every 9 s
    static final long ENGAGED_MS = 2000;         // Verdant "the target you are shooting" = hit by you in the last 2 s
    static final long DIVE_MAX_MS = 4000;        // a wing blows at most 4 s after launch
    static final long LAUNCH_GAP_MS = 450;       // the second wing / feather leaves this long after the first

    static float shareMantis(int s) {
        if (s >= 5) return ModTune.f("drones.mantis_s5", M_SHARE_S5, 0f, 5f);
        if (s == 4) return ModTune.f("drones.mantis_s4", M_SHARE_S4, 0f, 5f);
        return ModTune.f("drones.mantis_s3", M_SHARE_S3, 0f, 5f);
    }
    static float mantisHull() { return ModTune.f("drones.mantis_hull", M_HULL, 0.001f, 1f); }
    static long repairMs() { return (long) (1000 * ModTune.f("drones.mantis_repair_s", M_REPAIR_MS / 1000f, 0.5f, 60f)); }
    static float verdantRange() { return ModTune.f("drones.verdant_range", V_RANGE, 200f, 10000f); }
    static float verdantRadius() { return ModTune.f("drones.verdant_radius", V_RADIUS, 50f, 3000f); }
    static float verdantPush() { return ModTune.f("drones.verdant_push", V_PUSH, 0f, 5000f); }
    static float verdantSeconds() { return ModTune.f("drones.verdant_dps_s", V_SECONDS, 0f, 60f); }
    static float verdantBigPct() { return ModTune.f("drones.verdant_big_pct", V_BIG_PCT, 0f, 1f); }
    static float verdantHull() { return ModTune.f("drones.verdant_hull", V_HULL, 0.001f, 1f); }
    static long regrowMs() { return (long) (1000 * ModTune.f("drones.verdant_regrow_s", V_REGROW_MS / 1000f, 0.5f, 120f)); }
    static long downMs() { return (long) (1000 * ModTune.f("drones.verdant_down_s", V_DOWN_MS / 1000f, 0.5f, 120f)); }
    static float verdantStage(int s) {
        int i = Math.max(1, Math.min(5, s));
        return ModTune.f("drones.verdant_s" + i, V_STAGE[i - 1], 0f, 5f);
    }
    static float refitHull() { return ModTune.f("drones.refit_hull", REFIT_HULL, 0f, 5f); }
    static float refitTime() { return ModTune.f("drones.refit_time", REFIT_TIME, 0f, 0.9f); }
    static long memoryMs() { return (long) (1000 * ModTune.f("drones.memory_s", MEMORY_MS / 1000f, 0.5f, 60f)); }

    /** Hull info line (ModShips.Hull.skillText), EN + ES (i18n/gpt/v65_drones_es.json); null for other hulls. */
    static String skillText(String art) {
        int k = kindOf(art);
        if (k == MANTIS) return ModLang.tr("<b>Feather drones</b> (Mantis): from refit stage 3 the rear feathers launch at anything on screen you shot or that shot you in the last 5 s and fire your turret's shots: one pair at 40% of a turret at stage 3, a stronger pair at 55% at stage 4, two pairs at 45% at stage 5. Each feather has 9% of your hull; a disabled one flies home and repairs for 6 s. Refits up to level 10: +50% drone hull, 15% faster repairs.");
        if (k == VERDANT) return ModLang.tr("<b>Kamikaze wings</b> (Verdant): a wing launches on its own at the target you are shooting within 2,500 and blows up: radius 500, 4 s of your gun damage (40 / 55 / 70 / 85 / 100% by refit stage; at most 1.5% of a titan, flagship, capital or boss), throws destroyers and smaller back. One wing at stages 1-3, two at 4-5; each has 15% of your hull and regrows in 11 s (7 s if shot down). Refits up to level 10: +50% wing hull, 15% faster regrowth.");
        return null;
    }

    // ================================================================== pure rules (JVM test VDRONE)
    static int kindOf(String art) {
        for (int i = 0; i < ARTS.length; i++) if (ARTS[i].equals(art)) return i;
        return NONE;
    }

    /** Drones a hull flies at a refit stage: Mantis 2/2/4 at s3/s4/s5; Verdant 1 at s1-s3, 2 at s4-s5. */
    static int count(int kind, int stage) {
        if (kind == MANTIS) return stage >= 5 ? 4 : stage >= 3 ? 2 : 0;
        if (kind == VERDANT) return stage >= 4 ? 2 : stage >= 1 ? 1 : 0;
        return 0;
    }

    /** Drone hull multiplier at refit level 0-10: +50% at 10, evenly from level 1 (owner follow-up q1 B). */
    static float hullMul(int refit, float hi) {
        return 1f + hi * Math.max(0, Math.min(10, refit)) / 10f;
    }

    /** Repair / regrow time multiplier at refit level 0-10: -15% at 10, evenly from level 1. */
    static float timeMul(int refit, float lo) {
        return 1f - lo * Math.max(0, Math.min(10, refit)) / 10f;
    }

    /** One drone's hull: Mantis 9% of the ship each, Verdant 15%; times the refit bonus. */
    static float droneHull(int kind, float shipHull, int refit, float mantisShare, float verdantShare, float hi) {
        return Math.max(1f, shipHull * (kind == VERDANT ? verdantShare : mantisShare) * hullMul(refit, hi));
    }

    /** Verdant blast damage: seconds x gun damage per second x the stage scale. */
    static float blast(float gunDps, float seconds, float stageScale) {
        return Math.max(0f, gunDps * seconds * stageScale);
    }

    /** Blast on one target: at most pct of a big target's hull. */
    static float blastOn(float dmg, boolean big, float maxLife, float pct) {
        return big ? Math.min(dmg, maxLife * pct) : dmg;
    }

    /** Repair progress 0..1 of a slot with left of total ms. */
    static float progress(long left, long total) {
        return total <= 0 ? 1f : Math.max(0f, Math.min(1f, 1f - left / (float) total));
    }

    // ================================================================== state
    static final int DOCK = 0, OUT = 1, HOME = 2, FIX = 3, GROW = 4;

    static final class Slot {
        final int k;
        int state = DOCK;
        long left, total, since;
        float hp, hpMax, hp0;
        boolean down;
        Drone e;
        float x, y, vx, vy, rot;
        long reload;
        Element tgt;
        float tx, ty;
        final float[] trail = new float[16];   // Verdant ion trail: 8 points
        int trailN;
        Slot(int k) { this.k = k; }
    }

    static final class Carrier {
        Element owner;
        int kind = NONE, stage, refit;
        boolean hostile, guest, police;
        Slot[] slots = new Slot[0];
        float D = 400, hull;
        long clock, lastTgt = -1000000, nextLaunch;
        final Map<Element, long[]> recent = new WeakHashMap<Element, long[]>();
        Element engaged;
        long engagedAt = -1000000;
        // gun: one turret shot
        float shot, speed = 20, range = 2000, r = 1, g = 1, b = 1, gunDps;
        long reloadMs = 400;
        int lifeS = 1, fam = -1;
        PlayerCanon canon;
        String sig = "";
        int launches, shots, blasts, downs, repairs, level = 1;

        void drop() {
            for (Slot s : slots) removeEl(s);
        }
    }

    /** Every drone on the field is one of these (Ennemis, so shots and collisions find it). */
    public static final class Drone extends ModFleet.Fighter {
        boolean friendly;
        Carrier c;
        Slot s;
    }

    static final Carrier P = new Carrier();
    static final Carrier G = new Carrier();   // host: the co-op guest's drones, flown next to its stand-in
    private static final Map<Element, Carrier> ENEMY = Collections.synchronizedMap(new WeakHashMap<Element, Carrier>());
    private static final Map<Element, Object> SEEN = Collections.synchronizedMap(new WeakHashMap<Element, Object>());   // enemy -> the texture last checked for a Mantis hull
    static { G.guest = true; }

    // ================================================================== sides (Mod.isDrone, ModAegisDrones.isDrone)
    /** Friendly drones are on the player's side (Mod.isDrone). */
    static boolean friendly(Element e) {
        return e instanceof Drone && ((Drone) e).friendly;
    }

    /** Hostile drones count as skill drones (no loot, parts, salvage, bounty; ModAegisDrones.isDrone). */
    static boolean hostileDrone(Object e) {
        return e instanceof Drone && !((Drone) e).friendly;
    }

    /** v68 Sanctum / Ironclad sub-turrets: any Mantis feather or Verdant wing, either side. */
    public static boolean isAbilityDrone(Element e) {
        return e instanceof Drone && !e.removed;
    }

    /** v68 Sanctum / Ironclad sub-turrets: one hit takes 34% of the drone's hull (3 hits). Returns the damage to apply. */
    public static float subTurretHit(Element e) {
        if (!(e instanceof Drone)) return 0f;
        Slot s = ((Drone) e).s;
        return s == null ? 0f : s.hpMax * ModTune.f("drones.sub_hit", SUB_HIT, 0.01f, 1f);
    }

    // ================================================================== who flies drones
    private static String tvCache;
    private static long tvAt;

    /** corsair_drones test switch (never present on a phone), read at most once a second. */
    static String tv() {
        long now = System.currentTimeMillis();
        if (now - tvAt > 1000) { tvAt = now; tvCache = ModDev.testValue("corsair_drones"); }
        return tvCache;
    }

    /** Test switch "mantis3".."mantis5" / "verdant1".."verdant5": that drone boat's rules on the flown hull. */
    private static int[] testKind() {
        String tv = tv();
        if (tv == null) return null;
        for (int k = 0; k < ARTS.length; k++) {
            int i = tv.indexOf(ARTS[k]);
            if (i < 0) continue;
            int st = 5;
            if (i + ARTS[k].length() < tv.length()) {
                char c = tv.charAt(i + ARTS[k].length());
                if (c >= '1' && c <= '5') st = c - '0';
            }
            return new int[] {k, st};
        }
        return null;
    }

    private static boolean duel() {
        return ModLan.connected && (ModLan.pvp || ModLan.pvpRoom);
    }

    /** Builds or keeps a carrier's slots for kind / stage / refit / ship hull. */
    static void configure(Carrier c, Element owner, int kind, int stage, int refit, float shipHull, int level) {
        String sig = kind + "/" + stage + "/" + refit;
        if (c.owner != owner || !sig.equals(c.sig)) {
            c.drop();
            c.owner = owner; c.kind = kind; c.stage = stage; c.refit = refit; c.sig = sig;
            int n = count(kind, stage);
            c.slots = new Slot[n];
            for (int i = 0; i < n; i++) c.slots[i] = new Slot(i);
            c.hull = -1;
            c.recent.clear();
            c.engaged = null;
            c.level = level;
        }
        c.level = level;
        if (shipHull > 0 && shipHull != c.hull) {
            float hm = droneHull(kind, shipHull, refit, mantisHull(), verdantHull(), refitHull());
            for (Slot s : c.slots) {
                float f = s.hpMax > 0 ? s.hp / s.hpMax : 1f;
                s.hpMax = hm;
                s.hp = s.hpMax * f;
                if (s.e != null) s.e.maxLife = hm;
            }
            c.hull = shipHull;
        }
    }

    // ================================================================== per frame (ModCaps.tick, game thread)
    static void tick(PlayerShip ps, long j) {
        try {
            if (j < 0) j = 0;
            if (j > 100) j = 100;
            test(ps);
            if (ModLan.guestActive()) {   // co-op guest: its sector is empty; the host flies these drones
                if (P.kind != NONE) { P.drop(); P.kind = NONE; P.sig = ""; P.owner = null; }
                guestSend(ps);
            } else {
                playerTick(ps, j);
            }
            hostGuestTick(j);
            enemyTick(ps, j);
            logLine(ps);
        } catch (Throwable t) {
            if (errLogs++ < 5) log("tick error " + t);
        }
    }

    private static void playerTick(PlayerShip ps, long j) {
        int kind = NONE, stage = 0, refit = 0;
        boolean ok = ps != null && !ps.removed && ps.life > 0 && ps.shipSpec != null && !ps.isDocked
            && !ObjectRegistry.INSTANCE.game.mapMode && !duel();
        if (ok) {
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            refit = ModV35.level(ModV35.currentShip());
            stage = ModV35.stage(refit);
            kind = h == null ? NONE : kindOf(h.art);
            int[] tk = testKind();
            if (tk != null) { kind = tk[0]; stage = tk[1]; }
            if (count(kind, stage) == 0) kind = NONE;
        }
        if (kind == NONE) {
            if (P.kind != NONE) { P.drop(); P.kind = NONE; P.sig = ""; }
            return;
        }
        configure(P, ps, kind, stage, refit, ps.maxLife, ObjectRegistry.INSTANCE.game.playerInfo.level);
        Drawable hd = ps.getDrawableObject();
        if (hd != null && hd.dimensions != null && hd.dimensions.x > 0) P.D = hd.dimensions.x;
        gunOf(P, ps);
        run(P, j);
    }

    /** The local player's gun: the first turret's shot (drones fire it), all turrets' damage per second (Verdant). */
    private static void gunOf(Carrier c, PlayerShip ps) {
        c.canon = null;
        if (ps.playerCannons == null || ps.playerCannons.length == 0 || ps.playerCannons[0] == null) return;
        PlayerCanon k = ps.playerCannons[0];
        c.canon = k;
        c.shot = k.shootDamage;
        c.speed = Math.abs(k.shootSpeed);   // stock canons store it negative
        c.lifeS = Math.max(1, k.shootLifeTime);
        c.range = c.speed * 100f * c.lifeS;
        c.reloadMs = Math.max(60, k.timeBewteenShootInMilli);
        c.r = k.bulletR; c.g = k.bulletG; c.b = k.bulletB;
        c.fam = ModWeapons.family(ps.laserSpec);
        c.gunDps = ModSkill.laserDps(ps);
    }

    private static void run(Carrier c, long j) {
        c.clock += j;
        prune(c);
        Element t0 = anyTarget(c);
        if (t0 != null) c.lastTgt = c.clock;
        for (Slot s : c.slots) {
            if (c.kind == VERDANT) wing(c, s, j);
            else feather(c, s, j);
        }
    }

    // ================================================================== targets
    /** ModLive.hit (start): who the drone ships shot, and who shot them. */
    static void onHit(Element target, Projectile p) {
        try {
            if (p == null || target == null) return;
            Element s = p.sender;
            if (s == null || target == s) return;
            mark(P, s, target);
            mark(G, s, target);
        } catch (Throwable t) { /* no memory */ }
    }

    private static void mark(Carrier c, Element s, Element target) {
        if (c.kind == NONE || c.owner == null) return;
        if (s == c.owner && ModV35.standing(target) == -1 && !(target instanceof Drone && ((Drone) target).c == c)) {
            put(c, target);
            c.engaged = target;
            c.engagedAt = c.clock;
        } else if (target == c.owner && ModV35.standing(s) == -1) {
            put(c, s);
        }
    }

    private static void put(Carrier c, Element e) {
        long[] t = c.recent.get(e);
        if (t == null) c.recent.put(e, new long[] {c.clock});
        else t[0] = c.clock;
    }

    private static void prune(Carrier c) {
        long mem = memoryMs();
        for (Iterator<Map.Entry<Element, long[]>> it = c.recent.entrySet().iterator(); it.hasNext(); ) {
            Map.Entry<Element, long[]> en = it.next();
            Element e = en.getKey();
            if (e == null || !alive(e) || c.clock - en.getValue()[0] > mem) it.remove();
        }
    }

    static float dist(Vector2 p, float x, float y) {
        float dx = p.x - x, dy = p.y - y;
        return (float) Math.sqrt(dx * dx + dy * dy);
    }

    static boolean alive(Element e) {
        return e != null && !e.removed && e.life > 0;
    }

    /** On the screen of the carrier's player: the local view, or the co-op guest's view (host side). */
    private static boolean onScreen(Carrier c, Element e) {
        if (c.guest) return !ModLan.outsideGuestView(e.position);
        return !ModView.outside(e.position, -radiusOf(e) - EDGE_PAD);   // any part of it visible, edge margin included
    }

    /** ModView.outside keeps a 15% inner margin; a hull at the very edge of the screen still counts as on screen. */
    static final float EDGE_PAD = 200f;

    private static boolean valid(Carrier c, Element e) {
        if (!alive(e)) return false;
        if (c.hostile) return true;
        return onScreen(c, e);
    }

    private static Element anyTarget(Carrier c) {
        if (c.hostile) return hostileTarget(c);
        for (Element e : c.recent.keySet()) if (valid(c, e)) return e;
        return null;
    }

    /** Nearest valid target to (x, y). */
    private static Element nearest(Carrier c, float x, float y) {
        if (c.hostile) return hostileTarget(c);
        Element best = null;
        float bd = Float.MAX_VALUE;
        for (Element e : c.recent.keySet()) {
            if (!valid(c, e)) continue;
            float dx = e.position.x - x, dy = e.position.y - y, d = dx * dx + dy * dy;
            if (d < bd) { bd = d; best = e; }
        }
        return best;
    }

    /** Enemy / police Mantis: their ship's target when it is the player or the co-op stand-in, within 3,000. */
    private static Element hostileTarget(Carrier c) {
        if (!(c.owner instanceof Ennemis)) return null;
        Element at = ((Ennemis) c.owner).attackTarget;
        if (!alive(at) && testMark()) at = ObjectRegistry.INSTANCE.playerShip;
        if (!alive(at)) return null;
        boolean player = at == ObjectRegistry.INSTANCE.playerShip || ModLan.isProxy(at) || friendly(at);
        if (!player || at.position.distance(c.owner.position) > 3000f) return null;
        return at;
    }

    /** Verdant: the target the ship is shooting (hit in the last 2 s), within 2,500 of the ship. */
    private static Element wingTarget(Carrier c) {
        if (c.hostile) return null;
        Element e = c.engaged;
        if (!alive(e) || c.clock - c.engagedAt > ENGAGED_MS || !onScreen(c, e)) return null;
        if (e.position.distance(c.owner.position) > verdantRange()) return null;
        return e;
    }

    // ================================================================== Mantis feathers
    private static void feather(Carrier c, Slot s, long j) {
        Element o = c.owner;
        float tm = timeMul(c.refit, refitTime());
        switch (s.state) {
            case DOCK: {
                if (s.hp < s.hpMax) s.hp = s.hpMax;
                if (c.clock - c.lastTgt < 200 && c.clock >= c.nextLaunch) {
                    c.nextLaunch = c.clock + LAUNCH_GAP_MS;
                    launch(c, s);
                }
                return;
            }
            case OUT: {
                if (s.e == null || s.e.removed) { lost(c, s, tm); return; }
                if (s.hp <= 0) { disable(c, s); return; }
                if (c.clock - c.lastTgt > RECALL_MS) { s.state = HOME; s.since = c.clock; return; }
                Element t = nearest(c, s.x, s.y);
                float ang = (float) Math.toRadians(slotAngle(c, s) + c.clock / (ORBIT_S * 1000f) * 360f * (c.hostile ? -1 : 1));
                float R = ORBIT * c.D + 140f;
                float gx = o.position.x + (float) Math.cos(ang) * R, gy = o.position.y + (float) Math.sin(ang) * R;
                move(s, gx, gy, 2600f, 5f, j);
                if (t != null) {
                    s.rot = turn(s.rot, (float) Math.toDegrees(Math.atan2(t.position.y - s.y, t.position.x - s.x)) + 90f, 540f * j / 1000f);
                    s.reload -= j;
                    if (s.reload <= 0 && dist(t.position, s.x, s.y) <= c.range * 0.95f) {
                        fire(c, s, t);
                        s.reload = c.reloadMs;
                    }
                } else {
                    s.rot = turn(s.rot, o.spin, 360f * j / 1000f);
                }
                place(s);
                return;
            }
            case HOME: {
                if (s.e == null || s.e.removed) { lost(c, s, tm); return; }
                attach(c, s, tmp);
                move(s, tmp.x, tmp.y, s.down ? 1700f : 3000f, 7f, j);
                s.rot = turn(s.rot, o.spin, 420f * j / 1000f);
                place(s);
                float d = dist(tmp, s.x, s.y);
                if (d < 36f || c.clock - s.since > 5000) dock(c, s, tm);
                else if (!s.down && c.clock - c.lastTgt < 200 && s.hp > 0) s.state = OUT;   // a new target before it clamped on
                return;
            }
            case FIX: {
                s.left -= j;
                s.hp = s.hp0 + (s.hpMax - s.hp0) * progress(s.left, s.total);
                if (s.left <= 0) {
                    s.state = DOCK; s.hp = s.hpMax; s.down = false;
                    c.repairs++;
                    if (!c.hostile && c == P) ModSound.play("repair", 0.25f, 1.5f, 400);
                }
                return;
            }
            default:
                s.state = DOCK;
        }
    }

    /** Slot k's home angle on the orbit: pairs spread evenly around the ship. */
    private static float slotAngle(Carrier c, Slot s) {
        int n = Math.max(1, c.slots.length);
        return o0(c) + s.k * 360f / n;
    }

    private static float o0(Carrier c) {
        return c.owner == null ? 0 : c.owner.spin + 90f;
    }

    private static void disable(Carrier c, Slot s) {
        s.down = true;
        s.hp = 0;
        s.state = HOME;
        s.since = c.clock;
        c.downs++;
        ModFx.part("fx_glow", s.x, s.y, 0, 0, 260, 30, c.D * 0.35f, 1.0f, 0.7f, 0.35f, 0.8f, true, true);
        for (int i = 0; i < 8; i++) {
            float a = (float) (Math.random() * Math.PI * 2), sp = ModFx.rnd(500, 1300);
            ModFx.part("fx_spark", s.x, s.y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 380, 20, 6, 1.0f, 0.8f, 0.45f, 1.0f, true, true);
            ModFx.lastStretch(0.05f);
            ModFx.lastDrag(2.5f);
        }
        log((c.hostile ? "enemy" : c.guest ? "guest" : "player") + " feather " + s.k + " disabled");
    }

    /** The drone element vanished (sector, pool): it is home and repairing. */
    private static void lost(Carrier c, Slot s, float tm) {
        s.e = null;
        if (c.kind == VERDANT) { grow(c, s, downMs(), tm); return; }
        s.hp0 = Math.max(0, Math.min(s.hp, s.hpMax));
        s.state = FIX; s.total = s.left = (long) (repairMs() * tm);
    }

    private static void dock(Carrier c, Slot s, float tm) {
        removeEl(s);
        if (s.down || s.hp < s.hpMax) {
            s.hp0 = Math.max(0, s.hp);
            s.state = FIX;
            s.total = s.left = (long) (repairMs() * tm);
        } else {
            s.state = DOCK;
        }
        s.down = false;
    }

    // ================================================================== Verdant wings
    private static void wing(Carrier c, Slot s, long j) {
        float tm = timeMul(c.refit, refitTime());
        switch (s.state) {
            case DOCK: {
                if (s.hp < s.hpMax) s.hp = s.hpMax;
                if (c.clock < c.nextLaunch) return;
                Element t = wingTarget(c);
                if (t == null) return;
                c.nextLaunch = c.clock + LAUNCH_GAP_MS;
                s.tgt = t;
                launch(c, s);
                return;
            }
            case OUT: {
                if (s.e == null || s.e.removed) { lost(c, s, tm); return; }
                if (s.hp <= 0) { shotDown(c, s, tm); return; }
                if (!alive(s.tgt)) {
                    Element n = wingTarget(c);
                    s.tgt = n;
                }
                if (alive(s.tgt)) { s.tx = s.tgt.position.x; s.ty = s.tgt.position.y; }
                long age = c.clock - s.since;
                float sp = Math.min(3000f, 600f + 3200f * age / 1000f);
                float dx = s.tx - s.x, dy = s.ty - s.y, d = (float) Math.sqrt(dx * dx + dy * dy);
                float want = (float) Math.toDegrees(Math.atan2(dy, dx)) + 90f;
                s.rot = turn(s.rot, want, (age < 250 ? 120f : 420f) * j / 1000f);
                double rr = Math.toRadians(s.rot - 90f);
                s.vx = (float) Math.cos(rr) * sp;
                s.vy = (float) Math.sin(rr) * sp;
                s.x += s.vx * j / 1000f;
                s.y += s.vy * j / 1000f;
                trail(s);
                place(s);
                float reach = 40f + sp * j / 1000f + (alive(s.tgt) ? radiusOf(s.tgt) : 0f);   // this frame's step: no overshoot
                if (d <= reach || age > DIVE_MAX_MS) { blow(c, s); grow(c, s, regrowMs(), tm); }
                return;
            }
            case GROW: {
                s.left -= j;
                if (s.left <= 0) { s.state = DOCK; s.hp = s.hpMax; s.down = false; }
                return;
            }
            default:
                s.state = DOCK;
        }
    }

    private static void grow(Carrier c, Slot s, long ms, float tm) {
        removeEl(s);
        s.state = GROW;
        s.total = s.left = (long) (ms * tm);
        s.hp = 0;
        s.tgt = null;
        s.trailN = 0;
    }

    private static void shotDown(Carrier c, Slot s, float tm) {
        c.downs++;
        ModFx.part("fx_glow", s.x, s.y, 0, 0, 240, 30, c.D * 0.4f, 1.0f, 0.6f, 0.25f, 0.85f, true, true);
        if (ModArt.ready(ModVfx.BOOM_SMALL) != null) ModLive.fx(ModVfx.BOOM_SMALL, 8, 64, s.x, s.y, c.D * 0.35f, 600, 1.0f, 0.95f, 0.9f, true);
        else ModFx.boom(s.x, s.y, c.D * 0.3f, 500, 1.0f, 0.7f, 0.4f);
        log((c.guest ? "guest" : "player") + " wing " + s.k + " shot down");
        grow(c, s, downMs(), tm);
    }

    private static final ArrayList<Element> hostiles = new ArrayList<Element>();
    private static LaserBeam shotBeam;

    /** The wing blows: damage in the radius (big targets capped), knockback, look. */
    private static void blow(Carrier c, Slot s) {
        float x = s.x, y = s.y, R = verdantRadius();
        float dmg = blast(c.gunDps, verdantSeconds(), verdantStage(c.stage));
        c.blasts++;
        int hit = 0;
        try {
            Mod.enemiesInto(hostiles);
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (e != null && !e.removed && e instanceof CivilShip && ModV35.standing(e) == -1) hostiles.add(e);
            }
            for (int i = 0; i < hostiles.size(); i++) {
                Element e = hostiles.get(i);
                if (!alive(e) || ModLan.isProxy(e)) continue;
                float d = dist(e.position, x, y);
                if (d > R + radiusOf(e)) continue;
                boolean big = ModSkill.big(e);
                hitWith(c.owner, e, blastOn(dmg, big, e.maxLife, verdantBigPct()));
                hit++;
                if (e instanceof Ennemis && !big && ModWreck.sizeClass(e) <= 1 && d > 1) {   // Overload Burst knockback rule
                    Ennemis en = (Ennemis) e;
                    en.speed.x += (e.position.x - x) / d * verdantPush();
                    en.speed.y += (e.position.y - y) / d * verdantPush();
                }
            }
        } catch (Throwable t) {
            if (errLogs++ < 5) log("blast error " + t);
        } finally {
            hostiles.clear();   // no dead hulls kept between blasts
        }
        log((c.guest ? "guest" : "player") + " wing " + s.k + " blast dmg=" + Math.round(dmg) + " hits=" + hit);
        // look: flipbook, shockwave, debris, sparks, heat; a small shake only near the player
        float sz = R * 1.1f;
        ModFx.part("fx_glow", x, y, 0, 0, 220, sz * 0.3f, sz * 1.3f, 1.0f, 0.65f, 0.3f, 0.75f, true, true);
        if (ModArt.ready(ModVfx.BOOM_MEDIUM) != null) ModLive.fx(ModVfx.BOOM_MEDIUM, 8, 64, x, y, sz * 1.2f, 850, 1.0f, 0.9f, 0.8f, true);
        else ModFx.boom(x, y, sz, 700, 1.0f, 0.7f, 0.4f);
        String ring = ModArt.ready("fx_ring_shock") != null ? "fx_ring_shock" : "fx_shock";
        ModFx.part(ring, x, y, 0, 0, 520, sz * 0.2f, R * 2.2f, 1.0f, 0.75f, 0.45f, 0.7f, true, true);
        if (ModArt.ready(ModVfx.DEBRIS) != null) ModLive.fx(ModVfx.DEBRIS, 8, 64, x, y, sz * 1.1f, 800, 1.0f, 0.62f, 0.3f, true);
        for (int i = 0; i < 14; i++) {
            float a = (float) (Math.random() * Math.PI * 2), sp = ModFx.rnd(700, 2200);
            ModFx.part("fx_spark", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 420, 26, 8, 1.0f, 0.75f, 0.4f, 1.0f, true, true);
            ModFx.lastStretch(0.05f);
            ModFx.lastDrag(2.2f);
        }
        for (int i = 0; i < 6; i++) {
            float a = (float) (Math.random() * Math.PI * 2), sp = ModFx.rnd(250, 800);
            ModFx.part("fx_fire", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 800, sz * 0.12f, sz * 0.03f, 1.0f, 0.6f, 0.25f, 0.9f, true, true);
            ModFx.lastDrag(1.5f);
        }
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        float pd = ps == null ? 1e9f : dist(ps.position, x, y);
        float gain = Math.max(0, 1f - pd / 4000f);
        if (gain > 0.05f) ModSound.play("titan_blast", 0.45f * gain, 1.6f, 200);
        if (pd < 1500f) ModQol.addShake(0.18f);
    }

    /** One blast hit through the normal hit path (mitigation, aggro, kill credit), like ModSkill.hit. */
    private static void hitWith(Element sender, Element e, float dmg) {
        if (dmg <= 0) return;
        if (shotBeam == null) shotBeam = new LaserBeam();
        shotBeam.sender = sender;
        shotBeam.level = sender == null ? 1 : sender.level;
        shotBeam.position.setSameAs(e.position);
        shotBeam.destroyedOnImpact = false;
        shotBeam.ignoreImactDecalOnTarget = true;
        shotBeam.mass = 0.0f;
        shotBeam.alterationSpecs = fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs.DEFAULT;
        shotBeam.resolveAlteration();
        shotBeam.damage = dmg;
        e.applyProjectileHit(shotBeam);
    }

    private static void trail(Slot s) {
        if (s.trailN > 0) {
            float lx = s.trail[0], ly = s.trail[1];
            if ((lx - s.x) * (lx - s.x) + (ly - s.y) * (ly - s.y) < 60f * 60f) return;
        }
        for (int i = Math.min(7, s.trailN); i > 0; i--) { s.trail[2 * i] = s.trail[2 * i - 2]; s.trail[2 * i + 1] = s.trail[2 * i - 1]; }
        s.trail[0] = s.x; s.trail[1] = s.y;
        s.trailN = Math.min(8, s.trailN + 1);
    }

    // ================================================================== flight
    private static final Vector2 tmp = new Vector2(), tmp2 = new Vector2();

    /** Part k's resting place on the hull (world). */
    static Vector2 attach(Carrier c, Slot s, Vector2 out) {
        float[] ce = centre(c.kind, c.stage, s.k);
        ModFx.local(c.owner.position, c.owner.spin, ModSpriteSpace.local(ce[0], c.D), ModSpriteSpace.local(ce[1], c.D), out);
        return out;
    }

    /** Spring toward (gx, gy): speed at most max (units/s), k = stiffness per s. */
    private static void move(Slot s, float gx, float gy, float max, float k, long j) {
        float dt = j / 1000f;
        float wx = (gx - s.x) * k, wy = (gy - s.y) * k;
        float w = (float) Math.sqrt(wx * wx + wy * wy);
        if (w > max) { wx *= max / w; wy *= max / w; }
        float bl = Math.min(1f, dt * 6f);
        s.vx += (wx - s.vx) * bl;
        s.vy += (wy - s.vy) * bl;
        s.x += s.vx * dt;
        s.y += s.vy * dt;
    }

    private static float turn(float from, float to, float maxDeg) {
        float d = ModLive.normDelta(to - from);
        if (d > maxDeg) d = maxDeg;
        if (d < -maxDeg) d = -maxDeg;
        return from + d;
    }

    /** The element follows the slot (the game's own physics never moves a drone: speed 0, AI off). */
    private static void place(Slot s) {
        Drone e = s.e;
        if (e == null) return;
        e.position.set(s.x, s.y);
        e.speed.set(0f, 0f);
        e.spin = s.rot;
        e.maxLife = Math.max(1f, s.hpMax);
        e.life = Math.max(1f, s.hp);
        e.lifeInPourc = 100f * Math.max(0f, s.hp) / Math.max(1f, s.hpMax);
        e.removed = false;
        e.updateSapCoords();
    }

    private static Drawable stand;

    private static void launch(Carrier c, Slot s) {
        attach(c, s, tmp);
        s.x = tmp.x; s.y = tmp.y;
        s.rot = c.owner.spin;
        // outward kick from the hull, plus the ship's own drift
        tmp2.set(tmp.x - c.owner.position.x, tmp.y - c.owner.position.y);
        float l = Math.max(1f, (float) Math.sqrt(tmp2.x * tmp2.x + tmp2.y * tmp2.y));
        float kick = c.kind == VERDANT ? 500f : 700f;
        s.vx = tmp2.x / l * kick + c.owner.speed.x * 100f;
        s.vy = tmp2.y / l * kick + c.owner.speed.y * 100f;
        s.reload = 250 + (long) (Math.random() * 300);
        s.since = c.clock;
        s.down = false;
        s.trailN = 0;
        if (s.e != null) removeEl(s);
        s.e = spawn(c, s);
        if (s.e == null) return;
        s.state = OUT;
        c.launches++;
        if (c == P) ModSound.play("bay_launch", 0.3f, c.kind == VERDANT ? 1.2f : 1.5f, 250);
        ModFx.part("fx_glow", s.x, s.y, 0, 0, 220, 20, c.D * 0.3f, 0.45f, 0.85f, 1.0f, 0.6f, true, true);
        log((c.hostile ? "enemy" : c.guest ? "guest" : "player") + (c.kind == VERDANT ? " wing " : " feather ") + s.k + " launched hp=" + Math.round(s.hp));
    }

    private static Drone spawn(Carrier c, Slot s) {
        try {
            if (ObjectRegistry.INSTANCE.game.currentLevel == null) return null;
            Drawable d = standIn();
            if (d == null) return null;
            EnnemisSpec[] t = EnnemisSpecByLevel.BasciEnnemisSpec;
            int lvl = Math.max(1, c.level);
            int idx = Math.max(0, Math.min(t.length - 1, lvl));
            Drone f = new Drone();
            f.friendly = !c.hostile;
            f.c = c;
            f.s = s;
            f.d = d;
            float ph = Math.max(60f, c.D * (c.kind == VERDANT ? 0.28f : 0.22f));
            f.phys = new Vector2(ph, ph);
            ModV34.want(lvl);
            f.initLevelConfig(t[idx], idx);
            f.disableIa = true;                                  // flown here, never by the stock AI
            f.attackTarget = null;
            f.milleSecBetweenShots = Long.MAX_VALUE / 4;         // the stock gun stays silent; drones fire the turret shot
            f.bulletDamage = 0;
            f.maxLife = Math.max(1f, s.hpMax);
            f.life = Math.max(1f, s.hp);
            f.lifeInPourc = 100f * f.life / f.maxLife;
            f.xp = 0;                                            // a skill, not a ship: no XP, no loot
            f.lootConfig = fr.testudo.spacecorsair.business.loot.LootConfig.NONE;
            f.specificName = null;
            if (f.friendly) { f.radarColorR = 0.3f; f.radarColorG = 0.85f; f.radarColorB = 1.0f; }
            f.position.set(s.x, s.y);
            f.spin = s.rot;
            f.speed.set(0f, 0f);
            f.updateSapCoords();
            f.addToCurrentLevel();
            return f;
        } catch (Throwable t) {
            if (errLogs++ < 5) log("spawn error " + t);
            return null;
        }
    }

    /** The stock drawable a drone element carries (never drawn: ModLive.draw hands drones to {@link #draw}). */
    private static Drawable standIn() {
        if (stand == null) {
            Texture t = ModArt.lazyTex("drone_aegis");
            if (t == null) return null;
            stand = new ModArt.Art(new Vector2(170, 170), t, false);
        }
        return stand;
    }

    static void removeEl(Slot s) {
        Drone e = s.e;
        s.e = null;
        if (e != null && !e.removed) {
            try { e.remove(); } catch (Throwable t) { e.removed = true; }
        }
    }

    static float radiusOf(Element e) {
        try {
            Vector2 d = e.getPhysicDimension();
            return d == null ? 40 : Math.max(d.x, d.y) / 2;
        } catch (Throwable x) {
            return 40;
        }
    }

    // ================================================================== feather shots
    private static void fire(Carrier c, Slot s, Element t) {
        float share = shareMantis(c.stage);
        float dmg = c.shot * share;
        if (dmg <= 0 || c.speed <= 0) return;
        float ft = dist(t.position, s.x, s.y) / (c.speed * 100f);
        float ax = t.position.x + t.speed.x * 100f * ft, ay = t.position.y + t.speed.y * 100f * ft;
        float ang = (float) Math.toDegrees(Math.atan2(ay - s.y, ax - s.x)) + 90;
        EnergyBullet p;
        Element sender = c.owner;
        if (c.canon != null && c == P) {
            PlayerCanon k = c.canon;
            p = fr.testudo.spacecorsair.business.factory.GamePools.newEnnergyBullet()
                .init(dmg, k.shootLifeTime, sender, k.bulletA, k.bulletR, k.bulletG, k.bulletB, k.alterationSpecs);
        } else {
            fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs tag = c.fam >= 0 && c.fam < ModWeapons.TAG.length ? ModWeapons.TAG[c.fam] : null;
            p = fr.testudo.spacecorsair.business.factory.GamePools.newEnnergyBullet()
                .init(dmg, Math.max(1, c.lifeS), sender, 1.0f, c.r, c.g, c.b, tag);
            p.lifeTimeInMilli = (long) (c.range * 1.15f / (c.speed * 0.1f));
        }
        p.position.set(s.x, s.y);
        p.speed.set(0.0f, -c.speed).applyRotatation(Math.toRadians(ang));
        p.spin = ang;
        List<Object> toAdd = (List<Object>) (List) ObjectRegistry.INSTANCE.game.currentLevel.toAdd;
        if (c == P) Mod.addBullet(toAdd, p);   // the player's turret family: tag, colour, range, bolt form
        else toAdd.add(p);
        c.shots++;
        ModFx.part("fx_core", s.x, s.y, 0, 0, 110, 16, 70, c.r, c.g, c.b, 1.0f, true, true);
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        float gain = ps == null ? 0 : Math.max(0, 1f - dist(ps.position, s.x, s.y) / 4000f);
        if (gain > 0.05f) {
            String snd = c.fam >= 0 && c.fam < ModWeapons.SOUND.length ? ModWeapons.SOUND[c.fam] : "gun_medium";
            ModSound.play(snd, 0.22f * gain, 1.3f, 120);
        }
    }

    // ================================================================== damage (ModResolute.enemyDamage, Element.applyDamage)
    /** Every hit on a drone lands on its own hull here; the element itself never dies. Returns 0 for the stock path. */
    static float damage(Drone d, float f, Element sender, Projectile p) {
        try {
            Slot s = d.s;
            if (s == null || f <= 0) return 0f;
            if (s.state != OUT) return 0f;   // a disabled feather flying home takes nothing more
            s.hp -= f;
            if (s.hp < 0) s.hp = 0;
            d.life = Math.max(1f, s.hp);
            d.lifeInPourc = 100f * Math.max(0f, s.hp) / Math.max(1f, s.hpMax);
            if (Math.random() < 0.35) ModFx.part("fx_spark", d.position.x, d.position.y, ModFx.rnd(-400, 400), ModFx.rnd(-400, 400), 200, 14, 4, 1.0f, 0.85f, 0.5f, 1.0f, true, true);
        } catch (Throwable t) { /* no damage */ }
        return 0f;
    }

    // ================================================================== enemy and police Mantis s5
    /** ModPolice.build: police Mantis hulls (CCEF included: they are police). Feathers at s5 only. */
    static void policeBuilt(Ennemis e, String art, boolean ccef) {
        try {
            if (!"mantis".equals(art)) return;
            Carrier c = enemyCarrier(e);
            c.police = true;
        } catch (Throwable t) { /* a plain police hull */ }
    }

    /** ModV35.skin: an enemy Mantis; at s5 it is a drone boat and draws the hull without its feathers. */
    static String enemySkin(Element e, String art, String n) {
        try {
            if (!"mantis".equals(art) || !(e instanceof Ennemis) || e instanceof Drone) return n;
            if (ModV35.enemyStage(e) < 5 && !testEnemy()) return n;
            enemyCarrier((Ennemis) e);
            if ("mantis_stage5_hull".equals(n) && partsShip(MANTIS, 5)) return "mantis_stage5_dhull";
        } catch (Throwable t) { /* stock look */ }
        return n;
    }

    private static boolean testEnemy() {
        String tv = tv();
        return tv != null && tv.contains("enemy");
    }

    /** Test switch "foe" (emulator only): any plain enemy is flown as an enemy Mantis s5 (no Mantis spawner there). */
    private static boolean testFoe() {
        String tv = tv();
        return tv != null && tv.contains("foe");
    }

    private static Carrier enemyCarrier(Ennemis e) {
        Carrier c = ENEMY.get(e);
        if (c == null) {
            c = new Carrier();
            c.hostile = true;
            ENEMY.put(e, c);
        }
        return c;
    }

    static void forget(Element e) {
        Carrier c = ENEMY.remove(e);
        SEEN.remove(e);
        if (c != null) c.drop();
    }

    private static void enemyTick(PlayerShip ps, long j) {
        if (ENEMY.isEmpty()) return;
        Object[] ks;
        synchronized (ENEMY) { ks = ENEMY.keySet().toArray(); }
        for (Object o : ks) {
            Ennemis e = (Ennemis) o;
            Carrier c = e == null ? null : ENEMY.get(e);
            if (c == null) continue;
            if (e.removed || e.life <= 0) { forget(e); continue; }
            int st = testEnemy() ? 5 : ModV35.enemyStage(e);
            if (st < 5) { if (c.kind != NONE) { c.drop(); c.kind = NONE; c.sig = ""; } continue; }
            configure(c, e, MANTIS, 5, 0, e.maxLife, e.level);
            Drawable d = e.getDrawableObject();
            if (d != null && d.dimensions != null && d.dimensions.x > 0) c.D = d.dimensions.x;
            int fi = c.police ? ModPolice.policeFactionOf(e) : 0;   // police: the sector owner's guns; else Spartan rails
            ModCapitals.Gun gun = ModCapitals.GUNS[fi >= 0 && fi < ModCapitals.GUNS.length ? fi : 0][0];
            c.shot = e.bulletDamage;
            c.reloadMs = Math.max(150, e.milleSecBetweenShots);
            c.speed = gun.speed;
            c.range = gun.range;
            c.lifeS = 6;
            c.r = gun.r; c.g = gun.g; c.b = gun.b;
            c.fam = gun.fam;
            run(c, j);
        }
    }

    // ================================================================== co-op (ModLan MSG_DRONES = 17)
    // guest -> host, every 500 ms: kind, stage, refit, hull size, turret shot, reload, speed, life, gun dps, colour, family.
    // host -> guest, on change (at most every 200 ms, else every 1 s): kind, stage, then per slot state + progress.
    private static long sendAt;
    private static String sentSig = "";
    static volatile byte[] guestInfo;        // host: the guest's last report
    static volatile long guestInfoAt;
    static volatile byte[] remote;           // guest: the host's last slot report
    static volatile long remoteAt;

    /** Guest: report this ship's drone boat and gun to the host. */
    private static void guestSend(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now - sendAt < 500 || ps == null || ps.shipSpec == null) return;
        sendAt = now;
        try {
            Carrier c = new Carrier();
            int kind = NONE, stage = 0, refit = ModV35.level(ModV35.currentShip());
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            stage = ModV35.stage(refit);
            kind = h == null ? NONE : kindOf(h.art);
            int[] tk = testKind();
            if (tk != null) { kind = tk[0]; stage = tk[1]; }
            if (count(kind, stage) == 0) kind = NONE;
            gunOf(c, ps);
            Drawable hd = ps.getDrawableObject();
            float D = hd != null && hd.dimensions != null ? hd.dimensions.x : 400;
            ModLan.sendDrones(encodeInfo(kind, stage, refit, D, c.shot, c.reloadMs, c.speed, c.lifeS, c.gunDps, c.r, c.g, c.b, c.fam));
        } catch (Throwable t) { /* sent again in 500 ms */ }
    }

    static ByteArrayOutputStream encodeInfo(int kind, int stage, int refit, float D, float shot, long reload, float speed, int life, float dps, float r, float g, float b, int fam) throws java.io.IOException {
        ByteArrayOutputStream bo = new ByteArrayOutputStream(48);
        DataOutputStream o = new DataOutputStream(bo);
        o.writeByte(0);   // 0 = guest info
        o.writeByte(kind); o.writeByte(stage); o.writeByte(refit);
        o.writeFloat(D); o.writeFloat(shot); o.writeInt((int) Math.min(Integer.MAX_VALUE, reload)); o.writeFloat(speed);
        o.writeByte(Math.max(0, Math.min(60, life))); o.writeFloat(dps); o.writeFloat(r); o.writeFloat(g); o.writeFloat(b); o.writeByte(fam);
        return bo;
    }

    /** ModLan reader (MSG_DRONES): host gets the guest's info, the guest gets the slot states. b = the whole message body. */
    static void lanIn(boolean host, byte[] b) {
        if (b == null || b.length < 1) return;
        if (host && b[0] == 0) { guestInfo = b; guestInfoAt = System.currentTimeMillis(); }
        else if (!host && b[0] == 1) { remote = b; remoteAt = System.currentTimeMillis(); }
    }

    static void lanReset() {
        guestInfo = null; remote = null; sentSig = "";
        G.drop(); G.kind = NONE; G.sig = ""; G.owner = null;
    }

    /** Host: the guest's report checked against its declared hull and build; null = no drones for the guest. */
    static float[] checkInfo(byte[] b, int declKind, int declStage, int declRefit, float maxShot, float maxDps) {
        try {
            DataInputStream in = new DataInputStream(new java.io.ByteArrayInputStream(b));
            if (in.readByte() != 0) return null;
            int kind = in.readByte(), stage = in.readByte(), refit = in.readByte();
            float D = in.readFloat(), shot = in.readFloat();
            int reload = in.readInt();
            float speed = in.readFloat();
            int life = in.readByte();
            float dps = in.readFloat(), r = in.readFloat(), g = in.readFloat(), bl = in.readFloat();
            int fam = in.readByte();
            float[] v = {kind, stage, refit, D, shot, reload, speed, life, dps, r, g, bl, fam};
            for (float x : v) if (Float.isNaN(x) || Float.isInfinite(x)) return null;
            if (kind == NONE) return null;
            if (declKind >= 0 && (kind != declKind || stage != declStage || refit != declRefit)) return null;   // only the declared hull and refit
            v[3] = Math.max(50f, Math.min(3000f, D));
            v[4] = Math.max(0f, maxShot > 0 ? Math.min(shot, maxShot) : shot);
            v[5] = Math.max(60, Math.min(10000, reload));
            v[6] = Math.max(1f, Math.min(100f, speed));
            v[7] = Math.max(1, Math.min(10, life));
            v[8] = Math.max(0f, maxDps > 0 ? Math.min(dps, maxDps) : dps);
            v[9] = Math.max(0f, Math.min(1f, r)); v[10] = Math.max(0f, Math.min(1f, g)); v[11] = Math.max(0f, Math.min(1f, bl));
            v[12] = fam >= 0 && fam < ModWeapons.TAG.length ? fam : -1;
            if (count(kind, stage) == 0) return null;
            return v;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void hostGuestTick(long j) {
        Ennemis px = ModLan.proxy;
        byte[] info = guestInfo;
        boolean on = ModLan.connected && ModLan.role == ModLan.HOST && px != null && !px.removed && info != null
            && System.currentTimeMillis() - guestInfoAt < 3000 && !duel();
        float[] v = null;
        if (on) {
            ModLanCheck.Decl d = ModLan.lastDecl;
            ModLanCheck.Limits lm = ModLan.limitsNow();
            int dk = NONE, ds = 0, dr = 0;
            if (d != null) {
                try {
                    fr.testudo.spacecorsair.business.loot.stuff.GearSpec gs = ModLanCheck.spec(d.ship);
                    if (gs instanceof fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec) {
                        ModShips.Hull h = ModShips.hullFor((fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec) gs);
                        dk = h == null ? NONE : kindOf(h.art);
                    }
                    dr = Math.max(0, Math.min(10, d.refit));
                    ds = ModV35.stage(dr);
                } catch (Throwable t) { dk = NONE; }
            }
            boolean testLan = tv() != null && tv().contains("lan");   // emulator: the forced hull on both phones
            // no declaration, no ceilings or no reported hull yet: no guest drones (never unclamped numbers or 0 hp drones)
            if (d == null || lm == null || lm.expShot <= 0 || lm.expDps <= 0 || ModLan.guestMaxHull() <= 0 || (dk == NONE && !testLan)) v = null;
            else v = checkInfo(info, testLan ? -1 : dk, ds, dr, lm.expShot * 1.05f, lm.expDps * 1.05f);
        }
        if (v == null) {
            if (G.kind != NONE) { G.drop(); G.kind = NONE; G.sig = ""; G.owner = null; }
            sendSlots(G, false);
            return;
        }
        configure(G, px, (int) v[0], (int) v[1], (int) v[2], ModLan.guestMaxHull(), ModLan.lastDecl == null ? 1 : ModLan.lastDecl.level);
        G.D = v[3]; G.shot = v[4]; G.reloadMs = (long) v[5]; G.speed = v[6]; G.lifeS = (int) v[7];
        G.range = G.speed * 100f * G.lifeS;
        G.gunDps = v[8]; G.r = v[9]; G.g = v[10]; G.b = v[11]; G.fam = (int) v[12];
        G.canon = null;
        run(G, j);
        sendSlots(G, true);
    }

    static ByteArrayOutputStream encodeSlots(Carrier c) throws java.io.IOException {
        ByteArrayOutputStream bo = new ByteArrayOutputStream(16);
        DataOutputStream o = new DataOutputStream(bo);
        o.writeByte(1);   // 1 = slot states
        o.writeByte(c.kind); o.writeByte(c.stage);
        int n = c.kind == NONE ? 0 : c.slots.length;
        o.writeByte(n);
        for (int i = 0; i < n; i++) {
            Slot s = c.slots[i];
            o.writeByte(s.state);
            float p = s.state == FIX || s.state == GROW ? progress(s.left, s.total) : 1f;
            o.writeByte(Math.round(p * 20) * 255 / 20);   // 5% steps: fewer messages
        }
        return bo;
    }

    private static void sendSlots(Carrier c, boolean any) {
        try {
            if (!ModLan.connected || ModLan.role != ModLan.HOST) return;
            if (!any && "".equals(sentSig)) return;
            ByteArrayOutputStream bo = encodeSlots(c);
            String sig = java.util.Arrays.toString(bo.toByteArray());
            long now = System.currentTimeMillis();
            if ((sig.equals(sentSig) && now - sendAt < 1000) || now - sendAt < 200) return;
            sendAt = now;
            sentSig = any ? sig : "";
            ModLan.sendDrones(bo);
        } catch (Throwable t) { /* next frame */ }
    }

    /** Guest: slot states from the host (fresh within 3 s), as {kind, stage, state0, prog0, ...}; null = none. */
    static int[] remoteSlots() {
        byte[] b = remote;
        if (b == null || System.currentTimeMillis() - remoteAt > 3000 || b.length < 4) return null;
        int n = Math.max(0, Math.min(4, b[3]));
        if (b.length < 4 + 2 * n || b[1] < 0 || b[1] >= ARTS.length || b[2] < 1 || b[2] > 5) return null;
        int[] r = new int[2 + 2 * n];
        r[0] = b[1]; r[1] = b[2];
        for (int i = 0; i < n; i++) { r[2 + 2 * i] = b[4 + 2 * i]; r[3 + 2 * i] = b[5 + 2 * i] & 255; }
        return r;
    }

    // ================================================================== art
    /** Part centres in the 1024 px stage art (src/gendrones65.py output; #21 GPT parts: alpha centroid): [kind][stage][k] = {x, y}. */
    static final float[][][][] CENTRE = {
        {   // mantis
            null, null, null,
            {{330, 708}, {694, 707}},   // #21 GPT feathers (owner Keep 2026-12-08)
            {{307, 681}, {718, 681}},   // #21 GPT feathers
            {{304, 647}, {719, 647}, {337, 480}, {685, 479}},   // v89: GPT-drawn s5 wings + band recut from the GPT hull
        },
        {   // verdant
            null,
            {{182, 574}},   // #21 GPT wings (s1-s3; s4 stays on the cut stand-in until its wings are redrawn)
            {{176, 573}},
            {{177, 578}},
            {{156, 583}, {868, 584}},   // v89: round-4 Verdant outer pods (src/genverdant48.py)
            {{162, 567}, {862, 568}},   // v89: round-4 Verdant s5 outer pods = ModWings parts
        },
    };
    private static final float[] MID = {512, 512};

    static float[] centre(int kind, int stage, int k) {
        try {
            float[][] c = CENTRE[kind][stage];
            return c != null && k < c.length ? c[k] : MID;
        } catch (Throwable t) {
            return MID;
        }
    }

    /** Part sprite: s5 pair 0/1 = the stage5 wings (ModWings); else the cut parts. */
    static String part(int kind, int stage, int k) {
        String a = ARTS[kind];
        if (stage >= 5 && k < 2) return a + (k == 0 ? "_stage5_wingL" : "_stage5_wingR");
        return a + "_stage" + stage + "_d" + k;
    }

    static boolean partsShip(int kind, int stage) {
        int n = count(kind, stage);
        if (n == 0) return false;
        for (int k = 0; k < n; k++) if (!ModV35.art(part(kind, stage, k))) return false;
        return true;
    }

    /** ModV35.playerArt: the hull drawn without its drone parts (they are drawn apart), or null for the usual art. */
    static String hullArt(String art, int stage) {
        try {
            int kind = kindOf(art);
            if (kind == NONE || count(kind, stage) == 0) return null;
            if (kind == VERDANT && stage >= 5) return null;   // ModWings: verdant_stage5_hull + wings
            String n = art + "_stage" + stage + "_dhull";
            if (stage >= 5 && !ModWings.useParts(art, 5)) return null;
            return ModV35.art(n) && partsShip(kind, stage) ? n : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /** ModWings: the s5 wing on side left is away (out, flying home, regrowing): ModWings skips it. owner null = player. */
    static boolean wingAway(Element owner, boolean left) {
        try {
            int k = left ? 0 : 1;
            if (owner == null) {
                int[] rs = ModLan.guestActive() ? remoteSlots() : null;
                if (rs != null) {
                    if (rs[1] < 5 || 2 + 2 * k >= rs.length) return false;
                    int st = rs[2 + 2 * k];
                    return st != DOCK && st != FIX;
                }
                return away(P, k);
            }
            Carrier c = ENEMY.get(owner);
            return c != null && away(c, k);
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean away(Carrier c, int k) {
        if (c.kind == NONE || c.stage < 5 || k >= c.slots.length) return false;
        int st = c.slots[k].state;
        return st != DOCK && st != FIX;
    }

    // ================================================================== drawing
    /** ModCaps.drawUnder (before the hull): docked parts, repair rings, regrowing stubs of the player's drone boat. */
    public static void under(PlayerShip ps) {
        try {
            if (ps == null || ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            Drawable hd = ps.getDrawableObject();
            if (hd == null || hd.dimensions == null) return;
            float D = hd.dimensions.x;
            Vector2 sc = GameRenderer.screenCenter;
            int kind, stage, n;
            int[] st = null;
            if (ModLan.guestActive()) {
                int[] rs = remoteSlots();
                if (rs == null) return;
                kind = rs[0]; stage = rs[1]; n = (rs.length - 2) / 2;
                st = rs;
            } else {
                if (P.kind == NONE || P.owner != ps) return;
                kind = P.kind; stage = P.stage; n = P.slots.length;
            }
            // Draw only the slots cut out of this form. The actual carrier keeps all slots.
            stage = ModV35.form(ARTS[kind], stage);
            if (hullArt(ARTS[kind], stage) == null && !ModWings.useParts(ARTS[kind], stage)) return;
            n = Math.min(n, count(kind, stage));
            ModFx.relative = true;
            try {
                for (int k = 0; k < n; k++) {
                    int state = st != null ? st[2 + 2 * k] : P.slots[k].state;
                    float prog = st != null ? st[3 + 2 * k] / 255f : (state == FIX || state == GROW ? progress(P.slots[k].left, P.slots[k].total) : 1f);
                    docked(kind, stage, k, state, prog, sc.x, sc.y, ps.spin, D, P.clock);
                }
            } finally {
                ModFx.relative = false;
            }
        } catch (Throwable t) {
            ModFx.relative = false;
        }
    }

    /** ModLive.draw (under the enemy hull): an enemy Mantis s5's docked mid feathers and repair rings. */
    static void underEnemy(Element e) {
        try {
            if (e instanceof Ennemis && !(e instanceof Drone)) {   // first sight (or a pooled hull with new art): is it a Mantis?
                Drawable d = e.getDrawableObject();
                Object tex = d == null ? null : d.myTexture;
                if (tex != null && SEEN.get(e) != tex) {
                    SEEN.put(e, tex);
                    String a = ModArt.artOf(d.myTexture);
                    Carrier had = ENEMY.get(e);
                    boolean foe = testFoe() && !ModAegisDrones.isDrone(e) && !ModBoss.isBoss(e);
                    if (("mantis".equals(a) || foe) && !Mod.isDrone(e) && !ModLan.isProxy(e)) enemyCarrier((Ennemis) e);
                    else if (had != null && !had.police) { ENEMY.remove(e); had.drop(); }
                }
            }
            if (ENEMY.isEmpty()) return;
            Carrier c = ENEMY.get(e);
            if (c == null || c.kind == NONE || e.removed) return;
            for (int k = 0; k < c.slots.length; k++) {
                Slot s = c.slots[k];
                docked(c.kind, c.stage, k, s.state, s.state == FIX ? progress(s.left, s.total) : 1f, e.position.x, e.position.y, e.spin, c.D, c.clock);
            }
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** One part on the hull at (cx, cy): docked, repairing (green ring) or regrowing (glowing stub). */
    private static void docked(int kind, int stage, int k, int state, float prog, float cx, float cy, float spin, float D, long clock) {
        if (state == OUT || state == HOME) return;
        boolean s5wing = stage >= 5 && k < 2;
        String n = part(kind, stage, k);
        boolean art = ModV35.art(n);
        float[] ce = centre(kind, stage, k);
        tmp2.set(cx, cy);
        ModFx.local(tmp2, spin, ModSpriteSpace.local(ce[0], D), ModSpriteSpace.local(ce[1], D), tmp);
        float px = tmp.x, py = tmp.y;
        if (state == GROW) {
            float a = prog * prog;
            if (art) {
                ModFx.sprR(n, cx, cy, D, D, spin, 1, 1, 1, a, false);
                Texture t = ModArt.ready(n);
                if (t != null) {   // hot regrowth: an orange silhouette fading as it hardens
                    ModFx.flatNext = true;
                    ModFx.sprTex(t, cx, cy, D, D, spin, 1.0f, 0.55f, 0.2f, 0.55f * (1f - prog) + 0.1f, true, 0, 0, 1, 1);
                }
            }
            float pu = 0.75f + 0.25f * (float) Math.sin(clock / 120.0);
            ModFx.spr("fx_glow", px, py, D * (0.12f + 0.16f * prog), D * (0.12f + 0.16f * prog), 0, 1.0f, 0.6f, 0.25f, (0.75f - 0.5f * prog) * pu, true);
            ModFx.spr("fx_core", px, py, D * 0.05f, D * 0.05f, 0, 1.0f, 0.85f, 0.55f, 0.9f - 0.6f * prog, true);
            return;
        }
        if (art && !s5wing) {
            ModFx.sprR(n, cx, cy, D, D, spin, 1, 1, 1, 1, false);
            if (ModV35.art(n + "_glow_l")) ModFx.sprR(n + "_glow_l", cx, cy, D, D, spin, 1, 1, 1, 0.55f + 0.25f * (float) Math.sin(clock / 700.0), true);
        }
        if (state == FIX) {   // green repair ring: a dot ring that fills clockwise
            float R = D * 0.09f + 22f;
            int dots = 20, lit = Math.round(prog * dots);
            for (int i = 0; i < dots; i++) {
                double an = Math.toRadians(-90 + i * 360.0 / dots);
                float x = px + (float) Math.cos(an) * R, y = py + (float) Math.sin(an) * R;
                boolean on = i < lit;
                ModFx.spr("fx_core", x, y, on ? 14 : 9, on ? 14 : 9, 0, 0.35f, 1.0f, 0.45f, on ? 0.95f : 0.25f, true);
            }
            ModFx.spr("fx_glow", px, py, R * 2.2f, R * 2.2f, 0, 0.3f, 1.0f, 0.4f, 0.12f + 0.08f * (float) Math.sin(clock / 150.0), true);
        }
    }

    /** ModLive.draw: a flying drone (its stock sprite is never queued). */
    static void draw(Drone e) {
        try {
            Carrier c = e.c;
            Slot s = e.s;
            if (c == null || s == null || c.kind == NONE || ObjectRegistry.INSTANCE.game.mapMode) return;
            float D = c.D, x = e.position.x, y = e.position.y, rot = e.spin;
            long t = c.clock;
            int visual = ModV35.form(ARTS[c.kind], c.stage);
            String n = part(c.kind, visual, s.k);
            boolean dive = c.kind == VERDANT && s.state == OUT;
            if (dive) {   // ion trail behind the hot wing
                String strip = ModArt.ready("fx_verdant_ion_trail_strip") != null ? "fx_verdant_ion_trail_strip" : "fx_beam";
                for (int i = 0; i + 1 < s.trailN; i++) {
                    float a = 0.65f * (1f - i / 8f);
                    ModFx.strip(strip, s.trail[2 * i], s.trail[2 * i + 1], s.trail[2 * i + 2], s.trail[2 * i + 3], D * 0.12f, 0.45f, 0.85f, 1.0f, a, true);
                }
                if (s.trailN > 0) ModFx.strip(strip, x, y, s.trail[0], s.trail[1], D * 0.13f, 0.5f, 0.9f, 1.0f, 0.7f, true);
            }
            if (ModV35.art(n)) {
                float[] ce = centre(c.kind, visual, s.k);
                // the 1024 px part sits off-centre: draw the canvas so the part's centre lands on the drone
                tmp.set(-ModSpriteSpace.local(ce[0], D), -ModSpriteSpace.local(ce[1], D)).applyRotatation(Math.toRadians(rot)).add(x, y);
                float dim = s.down ? 0.6f : 1f;
                ModFx.sprR(n, tmp.x, tmp.y, D, D, rot, dim, dim, dim, 1, false);
                if (ModV35.art(n + "_glow_l") && !s.down) ModFx.sprR(n + "_glow_l", tmp.x, tmp.y, D, D, rot, 1, 1, 1, 0.75f, true);
                if (dive) {
                    Texture tx = ModArt.ready(n);
                    if (tx != null) {   // orange-hot in the dive
                        float heat = Math.min(1f, (t - s.since) / 600f);
                        ModFx.flatNext = true;
                        ModFx.sprTex(tx, tmp.x, tmp.y, D, D, rot, 1.0f, 0.5f, 0.15f, 0.55f * heat, true, 0, 0, 1, 1);
                    }
                }
            } else {   // the stage art is not downloaded: the stand-in drone sprite
                float sz = D * (c.kind == VERDANT ? 0.3f : 0.24f);
                ModFx.sprR("drone_aegis", x, y, sz, sz, rot, s.down ? 0.6f : 0.8f, s.down ? 0.6f : 0.95f, s.down ? 0.6f : 1.0f, 1, false);
            }
            if (dive) {
                String g = ModArt.ready("fx_verdant_dive_glow") != null ? "fx_verdant_dive_glow" : "fx_glow";
                float L = D * 0.45f;
                ModFx.spr(g, x, y, L * 0.5f, L, rot, 1.0f, 0.6f, 0.25f, 0.85f, true);
                ModFx.spr("fx_glow", x, y, D * 0.25f, D * 0.25f, 0, 1.0f, 0.55f, 0.2f, 0.45f, true);
            } else if (!s.down) {   // thruster glow of a working feather
                ModFx.spr("fx_glow", x, y, D * 0.14f, D * 0.14f, 0, c.hostile ? 1.0f : 0.45f, c.hostile ? 0.45f : 0.85f, c.hostile ? 0.3f : 1.0f, 0.35f, true);
            }
            if (s.down) {   // disabled: smoking and sparking on the way home
                if (Math.random() < 0.35) ModLive.fx("fx_smoke_sheet", 4, 16, x + ModFx.rnd(-20, 20), y + ModFx.rnd(-20, 20), D * 0.16f, 1100, 0.45f, 0.45f, 0.45f, true);
                if (Math.random() < 0.18) ModLive.fx("fx_sparks_sheet", 4, 16, x, y, D * 0.12f, 380, 1.0f, 0.85f, 0.5f, true);
            } else if (s.hp < s.hpMax * 0.5f && Math.random() < 0.12) {
                ModLive.fx("fx_smoke_sheet", 4, 16, x, y, D * 0.12f, 900, 0.5f, 0.5f, 0.5f, true);
            }
        } catch (Throwable th) {
            // visuals never break the frame
        }
    }

    // ================================================================== sector change, death
    /** ModCaps (sector change): drone elements went with the old sector; parts are home (damaged ones repair). */
    static void onLevel() {
        try {
            reset(P);
            reset(G);
            synchronized (ENEMY) {
                for (Carrier c : ENEMY.values()) c.drop();
                ENEMY.clear();
            }
            SEEN.clear();
        } catch (Throwable t) { /* next frame rebuilds */ }
    }

    private static void reset(Carrier c) {
        float tm = timeMul(c.refit, refitTime());
        for (Slot s : c.slots) {
            boolean was = s.state == OUT || s.state == HOME;
            removeEl(s);
            if (was) {
                if (c.kind == VERDANT) { s.state = DOCK; s.hp = s.hpMax; }
                else if (s.down || s.hp < s.hpMax) { s.hp0 = Math.max(0, s.hp); s.state = FIX; s.total = s.left = (long) (repairMs() * tm); s.down = false; }
                else s.state = DOCK;
            }
        }
        c.recent.clear();
        c.engaged = null;
    }

    // ================================================================== emulator switch corsair_drones
    // Values (any mix): "mantis3".."mantis5" / "verdant1".."verdant5" = those rules on the flown hull; "log" = one line a
    // second; "god" = the hull never drops under 30%; "mark" = the nearest enemy within 2,500 counts as shot by the player
    // and an idle enemy carrier targets the player (the emulator ship cannot aim); "enemy" = every enemy Mantis counts as s5; "foe" = any plain enemy
    // seen from now on is an enemy Mantis carrier (with "enemy": s5); "lan" = co-op host
    // accepts a forced guest hull. Never present on a phone.
    private static long logNext;
    private static String testSeen;

    private static void test(PlayerShip ps) {
        String tv = tv();
        if (tv == null || ps == null) return;
        if (tv.contains("god") && ps.life < ps.maxLife * 0.3f) ps.life = ps.maxLife * 0.3f;
        if (!tv.equals(testSeen)) { testSeen = tv; log("test switch " + tv); }
        if (tv.contains("mark") && P.kind != NONE) {   // emulator: the nearest enemy within 2,500 counts as shot by the player
            testList.clear();
            Mod.enemiesInto(testList);
            Element best = null;
            float bd = 2500f;
            for (int i = 0; i < testList.size(); i++) {
                Element e = testList.get(i);
                if (!alive(e) || e instanceof Drone || ModV35.standing(e) != -1 || !onScreen(P, e)) continue;
                float d = e.position.distance(ps.position);
                if (d < bd) { bd = d; best = e; }
            }
            testList.clear();
            if (best != null) { put(P, best); P.engaged = best; P.engagedAt = P.clock; }
        }
    }

    private static final ArrayList<Element> testList = new ArrayList<Element>();

    /** Emulator "mark": an enemy carrier whose ship is not attacking the player still targets it within 3,000. */
    private static boolean testMark() {
        String tv = tv();
        return tv != null && tv.contains("mark");
    }

    private static void logLine(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now < logNext) return;
        String tv = tv();
        if (tv == null || !tv.contains("log")) return;
        logNext = now + 1000;
        StringBuilder sb = new StringBuilder("drones p kind=").append(P.kind).append(" stage=").append(P.stage).append(" refit=").append(P.refit)
            .append(" D=").append(Math.round(P.D)).append(" shot=").append(Math.round(P.shot)).append(" dps=").append(Math.round(P.gunDps))
            .append(" targets=").append(P.recent.size()).append(" launches=").append(P.launches).append(" shots=").append(P.shots)
            .append(" blasts=").append(P.blasts).append(" downs=").append(P.downs).append(" repairs=").append(P.repairs);
        for (Slot s : P.slots) sb.append(" [").append(s.k).append(":").append(s.state).append(" hp=").append(Math.round(s.hp)).append("/").append(Math.round(s.hpMax)).append(" left=").append(s.left).append("]");
        synchronized (ENEMY) {
            for (Map.Entry<Element, Carrier> en : ENEMY.entrySet()) {
                Carrier c = en.getValue();
                sb.append(" | enemy kind=").append(c.kind).append(" launches=").append(c.launches).append(" shots=").append(c.shots).append(" downs=").append(c.downs);
                for (Slot s : c.slots) sb.append(" [").append(s.k).append(":").append(s.state).append(" hp=").append(Math.round(s.hp)).append("]");
            }
        }
        if (G.kind != NONE) sb.append(" | guest kind=").append(G.kind).append(" stage=").append(G.stage).append(" launches=").append(G.launches).append(" shots=").append(G.shots).append(" blasts=").append(G.blasts);
        if (ps != null) sb.append(" hull=").append(Math.round(ps.life)).append("/").append(Math.round(ps.maxLife));
        android.util.Log.i("CorsairMod", sb.toString());
    }

    private static int logs, errLogs;

    static void log(String s) {
        if (logs++ < 400) android.util.Log.i("CorsairMod", "drones " + s);
    }
}
