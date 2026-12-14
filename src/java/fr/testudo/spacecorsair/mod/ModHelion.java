package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.Asteroid;
import fr.testudo.spacecorsair.business.world.Mine;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.business.world.civil.CivilState;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.display.RenderElement;
import fr.testudo.spacecorsair.engine.RenderQueue;
import fr.testudo.spacecorsair.engine.Vector2;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v66 Helion cloak, whole faction (owner picks 2026-12-02, spec space-corsair/proposals/ability-picks/specs/helion-cloak.md;
 * picks page nightjar note, follow-ups helion q1 A, q2 B, q3 A, q4 B, q5 A, q6 B, q7 A + note).
 * <ul>
 * <li>Small Helion hulls (frigates and destroyers): perfect veil. It arms 1.5 s after the last shot, missile or skill; any
 * of those breaks it (the shot still goes out), and so does a mine. While veiled: NPCs lose you (they fly to where they last
 * saw you, search 4 s, then go back to patrol), asteroids pass through, speed +5/10/15/20/25% and a flight shield of
 * 10/15/20/25/30% of the shield capacity above half speed (refills 3 s after its last hit) by refit stage. Only the CCEF
 * sees through it.</li>
 * <li>Far Meridian (secret battlecruiser): in combat a passive 8 s cloaked / 6 s visible cycle; it fires while cloaked,
 * with +20/24/28/32/35% damage by stage and 10% less damage taken. Anyone within 500 units spots it; it can be shot while
 * cloaked. Visible outside combat.</li>
 * <li>Enemy Helion ships: small ones veil while they hunt and have not fired for 1.5 s (approach veiled, uncloak to
 * attack); bigger ones run the cycle against you.</li>
 * <li>Look: hull at 35% with a heat-shimmer edge on your own screen, 3 fading after-images above 70% speed, a ripple when
 * it arms and breaks. The co-op partner sees your hull at 50%. PvP: a small veiled ship shows only a 0.4 s afterburner
 * flicker, a big cloaked one a 1 s afterburner trail; big ships are spotted inside 500 units like against NPCs.</li>
 * </ul>
 * Numbers are ModTune keys (helion.*). Every entry point swallows its own errors.
 */
public final class ModHelion {
    private ModHelion() {}

    static final int NONE = 0, SMALL = 1, BIG = 2;

    // ================================================================== numbers (owner picks; ModTune keys)
    static final long ARM_MS = 1500, SEARCH_MS = 4000, REFILL_MS = 3000, CLOAK_MS = 8000, SHOWN_MS = 6000;
    static final float SPOT = 500f, BIG_DR = 0.10f, OWN_A = 0.35f, PARTNER_A = 0.50f, HALF = 0.5f, AFTER_SPEED = 0.7f;
    static final float[] SPEED = {0.05f, 0.10f, 0.15f, 0.20f, 0.25f};
    static final float[] FLIGHT = {0.10f, 0.15f, 0.20f, 0.25f, 0.30f};
    static final float[] DMG = {0.20f, 0.24f, 0.28f, 0.32f, 0.35f};
    static final long FLICKER_MS = 400, TRAIL_MS = 1000;
    static final long COMBAT_MS = 5000;           // [Claude pick, told] big ship "in combat" = fired, hit or was hit in 5 s, or hunted
    static final long FLICKER_GAP_MS = 2500;      // [Claude pick, told] PvP small: one 0.4 s afterburner flicker every 2.5 s under thrust
    static final float REACQUIRE = 2600f;         // [Claude pick, told] a searching NPC re-engages a target that shows itself this close
    static final float ARRIVE = 220f;             // search point reached

    static long armMs() { return (long) (1000 * ModTune.f("helion.arm_s", ARM_MS / 1000f, 0f, 30f)); }
    static long searchMs() { return (long) (1000 * ModTune.f("helion.search_s", SEARCH_MS / 1000f, 0f, 60f)); }
    static long refillMs() { return (long) (1000 * ModTune.f("helion.refill_s", REFILL_MS / 1000f, 0f, 60f)); }
    static long cloakMs() { return (long) (1000 * ModTune.f("helion.cloak_s", CLOAK_MS / 1000f, 0.5f, 120f)); }
    static long shownMs() { return (long) (1000 * ModTune.f("helion.visible_s", SHOWN_MS / 1000f, 0.5f, 120f)); }
    static float spot() { return ModTune.f("helion.spot", SPOT, 0f, 5000f); }
    static float bigDr() { return ModTune.f("helion.big_dr", BIG_DR, 0f, 0.9f); }
    static float ownA() { return ModTune.f("helion.own_alpha", OWN_A, 0.05f, 1f); }
    static float partnerA() { return ModTune.f("helion.partner_alpha", PARTNER_A, 0f, 1f); }
    static float speedBonus(int st) { int s = clampSt(st); return ModTune.f("helion.speed_s" + s, SPEED[s - 1], 0f, 2f); }
    static float flightPct(int st) { int s = clampSt(st); return ModTune.f("helion.flight_s" + s, FLIGHT[s - 1], 0f, 5f); }
    static float dmgBonus(int st) { int s = clampSt(st); return ModTune.f("helion.dmg_s" + s, DMG[s - 1], 0f, 5f); }

    static int clampSt(int st) { return Math.max(1, Math.min(5, st)); }

    /** Hull info line (same place as the Reaver line), EN + ES (i18n/gpt/v66_helion_es.json). */
    static String skillText(boolean big) {
        return big
            ? ModLang.tr("<b>Helion cloak</b> (passive, timed): in combat 8 s cloaked, 6 s visible. Cloaked you can fire with +20 / 24 / 28 / 32 / 35% damage (by refit stage) and take 10% less damage; anyone within 500 units spots you and you can still be shot. Visible out of combat.")
            : ModLang.tr("<b>Helion veil</b> (passive): 1.5 s after your last shot, missile or skill you vanish. Enemies lose you, asteroids pass through, and you fly 5 / 10 / 15 / 20 / 25% faster with a flight shield of 10 / 15 / 20 / 25 / 30% of your shield above half speed (by refit stage). Firing or a mine breaks it. Only the CCEF sees through it.");
    }

    // ================================================================== pure rules (JVM test VHELI)
    /** Small veil: armed when nothing broke it for armMs. */
    static boolean armed(long now, long lastBreak, long arm) {
        return now - lastBreak >= arm;
    }

    /** Big cycle step: phase 1 = cloaked, 2 = visible, 0 = out of combat. Returns the phase after j ms. */
    static int cycle(int[] ph, long[] left, boolean combat, long j, long cloak, long shown) {
        if (!combat) { ph[0] = 0; left[0] = 0; return 0; }
        if (ph[0] == 0) { ph[0] = 1; left[0] = cloak; return 1; }
        left[0] -= j;
        while (left[0] <= 0) {
            if (ph[0] == 1) { ph[0] = 2; left[0] += shown; }
            else { ph[0] = 1; left[0] += cloak; }
        }
        return ph[0];
    }

    /** Flight shield: what is left of a hit after the shield, and the shield left (out[0]). */
    static float absorb(float amount, float shield, float[] out) {
        float take = Math.max(0f, Math.min(amount, shield));
        out[0] = shield - take;
        return amount - take;
    }

    /** Big ship seen by an observer at distance d: spotted inside the spotting range. */
    static boolean spotted(float d, float range) {
        return d <= range;
    }

    /** Alpha factor for the partner's copy of my hull (my own screen draws it at own). 0 = hidden. */
    static float partnerFactor(int kind, boolean hiddenNow, boolean pvp, float peerDist, float own, float partner, float range) {
        if (kind == NONE || !hiddenNow) return 1f;
        if (!pvp) return own > 0 ? partner / own : 1f;
        if (kind == BIG && spotted(peerDist, range)) return own > 0 ? 1f / own : 1f;
        return 0f;
    }

    // ================================================================== player state
    static final class P {
        int kind, stage = 1;
        long clock;
        long lastBreak = Long.MIN_VALUE / 4;   // last shot / missile / skill / mine
        boolean veiled;                        // small: veil up; big: cloaked phase
        long combatAt = Long.MIN_VALUE / 4;
        final int[] ph = new int[1];
        final long[] left = new long[1];
        float fs = -1, fsMax;                  // flight shield
        long fsHitAt = Long.MIN_VALUE / 4;
        float topSeen;                         // highest speed seen on this hull without the booster
        Object topFor;
        long rippleAt = Long.MIN_VALUE / 4;
        boolean rippleOut;                     // true = it broke (ripple outward and fading)
        final float[] ax = new float[3], ay = new float[3], ar = new float[3];
        int an;
        long aAcc;
        long flickAt = Long.MIN_VALUE / 4, thrustAt;
        final float[] tx = new float[24], ty = new float[24];
        final long[] tt = new long[24];
        int ti;
    }

    static final P ME = new P();

    /** Co-op host: the guest's Helion state (MSG 18). */
    static volatile int guestKind;
    static volatile boolean guestHidden;
    static volatile long guestAt;

    private static PlayerShip cachedPs;
    private static long cachedAt;
    private static int cachedKind;

    /** Player Helion kind (NONE / SMALL / BIG), cached 200 ms. The emulator switch forces it. */
    static int playerKind(PlayerShip ps) {
        try {
            long now = System.currentTimeMillis();
            if (ps == cachedPs && now - cachedAt < 200) return cachedKind;
            cachedPs = ps; cachedAt = now; cachedKind = NONE;
            if (ps == null || ps.removed || ps.shipSpec == null) return NONE;
            String tv = tv();
            if (tv != null && tv.contains("small")) return cachedKind = SMALL;
            if (tv != null && tv.contains("big")) return cachedKind = BIG;
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            if (h == null || !"helion".equals(ModShips.factionKey(h))) return NONE;
            cachedKind = h.cls <= ModShips.DESTROYER ? SMALL : BIG;
            return cachedKind;
        } catch (Throwable t) {
            return NONE;
        }
    }

    private static int playerStage() {
        try {
            String tv = tv();
            if (tv != null) for (int s = 1; s <= 5; s++) if (tv.contains("s" + s)) return s;
            return clampSt(ModV35.stage(ModV35.level(ModV35.currentShip())));   // stock hull = s1 (as the Reaver rule)
        } catch (Throwable t) {
            return 1;
        }
    }

    /** The local player is veiled (small) or cloaked (big) right now. */
    static boolean meHidden() {
        return ME.kind != NONE && ME.veiled;
    }

    // ================================================================== NPC state
    static final class N {
        boolean big;
        int stage;   // 0 until npcs() reads it once (dmgBonus treats 0 as s1)
        long clock;
        long lastFire = Long.MIN_VALUE / 4;
        long combatAt = Long.MIN_VALUE / 4;
        boolean veiled, wasVeiled;
        final int[] ph = new int[1];
        final long[] left = new long[1];
        long rippleAt = Long.MIN_VALUE / 4;
        boolean rippleOut;
        long seenAt;
    }

    private static final Map<Element, N> NPC = Collections.synchronizedMap(new WeakHashMap<Element, N>());
    private static final Map<Element, long[]> npcCache = Collections.synchronizedMap(new WeakHashMap<Element, long[]>());
    private static final Map<Element, Boolean> testNpc = Collections.synchronizedMap(new WeakHashMap<Element, Boolean>());

    /** NPC Helion kind: Helion faction Ennemis (not police, CCEF, drones or the co-op stand-in), cached 3 s. */
    static int npcKind(Element e) {
        if (!(e instanceof Ennemis) || e.isPlayer || e.removed || Mod.isDrone(e) || ModLan.isProxy(e)) return NONE;
        long now = System.currentTimeMillis();
        long[] c = npcCache.get(e);
        if (c != null && now - c[1] < 3000) return (int) c[0];
        int k = NONE;
        try {
            Boolean tb = testNpc.get(e);
            if (tb != null) k = tb ? BIG : SMALL;
            else if (!ModPolice.isPolice(e) && !ModCcef.isCcef(e) && "helion".equals(ModV34.factionOf(e))) {
                k = ModV35.enemyClass((Ennemis) e) <= ModShips.DESTROYER ? SMALL : BIG;   // [Claude pick, told] cruisers and up run the cycle
            }
        } catch (Throwable t) {
            k = NONE;
        }
        npcCache.put(e, new long[] {k, now});
        return k;
    }

    // ================================================================== who sees whom
    /** True when the target (local player, or the co-op guest's stand-in on the host) is hidden from this observer. */
    static boolean hiddenFrom(Element observer, Element target) {
        try {
            if (target == null || observer == null || ModCcef.isCcef(observer)) return false;   // only the CCEF sees through it
            if (target instanceof PlayerShip && target == ObjectRegistry.INSTANCE.playerShip) {
                if (!meHidden()) return false;
                return ME.kind == SMALL || !spotted(observer.position.distance(target.position), spot());
            }
            if (ModLan.isProxy(target)) {
                if (!guestHidden || guestKind == NONE || System.currentTimeMillis() - guestAt > 5000) return false;
                return guestKind == SMALL || !spotted(observer.position.distance(target.position), spot());
            }
        } catch (Throwable t) {
            // seen
        }
        return false;
    }

    /** An NPC the player cannot see now: veiled small, or cloaked big outside the spotting range of both players. */
    static boolean hidden(Element e) {
        if (NPC.isEmpty() || e == null) return false;
        N n = NPC.get(e);
        if (n == null || !n.veiled) return false;
        if (!n.big) return true;
        return !npcSpotted(e);
    }

    private static boolean npcSpotted(Element e) {
        float r = spot();
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (ps != null && !ps.removed && spotted(e.position.distance(ps.position), r)) return true;
        Element px = ModLan.proxy;
        return px != null && !px.removed && spotted(e.position.distance(px.position), r);
    }

    // ================================================================== smali hooks (hooks66_helion)
    /** Ennemis.initAttackTarget / initChase, first: true = refused (the target is hidden from this NPC). */
    public static boolean blocks(Ennemis e, Element target) {
        try {
            if (target == null || !(target.isPlayer || ModLan.isProxy(target))) return false;
            return hiddenFrom(e, target);   // refused, no search: it never saw where you are (the sweep handles NPCs that did)
        } catch (Throwable t) {
            return false;
        }
    }

    /** CivilShip.setAtackPlayerMode / attackPlayerIfItNotTheCaseAlready, first: true = refused (veiled player). */
    public static boolean blocksCivil(CivilShip c) {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            return ps != null && hiddenFrom(c, ps);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Element.applyColide and PlayerShip.applyColide, first: true = no collision (a veiled ship and an asteroid). */
    public static boolean passes(Element a, Element b) {
        if (!anyVeil) return false;
        try {
            if (b instanceof Asteroid) return veiledShip(a);
            if (a instanceof Asteroid) return veiledShip(b);
        } catch (Throwable t) {
            // collide
        }
        return false;
    }

    /** FX batch 2 (read only): this ship's veil / cloak is up (player any kind, NPC small or big). */
    static boolean veiledAny(Element e) {
        if (e instanceof PlayerShip) return e == ObjectRegistry.INSTANCE.playerShip && ME.kind != NONE && ME.veiled;
        N n = e == null ? null : NPC.get(e);
        return n != null && n.veiled;
    }

    private static boolean veiledShip(Element e) {
        if (e instanceof PlayerShip) return e == ObjectRegistry.INSTANCE.playerShip && ME.kind == SMALL && ME.veiled;
        N n = NPC.get(e);
        return n != null && !n.big && n.veiled;
    }

    private static volatile boolean anyVeil;

    /**
     * PlayerShip.applyDamage, first (before ModResolute.playerDamage): a mine breaks the small veil; the flight shield takes
     * what it can; a cloaked Far Meridian takes 10% less. Every damage path reaches it.
     */
    public static float playerDamage(PlayerShip ps, float amount, Element sender, Projectile p) {
        try {
            if (amount <= 0 || ps == null || ME.kind == NONE) return amount;
            if (sender != null && sender != ps && !(sender instanceof Mine)) ME.combatAt = ME.clock;
            if (ME.kind == SMALL) {
                if (sender instanceof Mine) { brk(ps, "mine"); return amount; }
                if (ME.veiled && fast(ps) && ME.fs > 0) {
                    float[] o = new float[1];
                    float out = absorb(amount, ME.fs, o);
                    ME.fs = o[0];
                    ME.fsHitAt = ME.clock;
                    return out;
                }
                if (ME.veiled) ME.fsHitAt = ME.clock;
                return amount;
            }
            if (ME.veiled) return amount * (1f - bigDr());
            return amount;
        } catch (Throwable t) {
            return amount;
        }
    }

    // ================================================================== Java hooks
    /** ModLive.hit, after ModReaver.outgoing: cloaked big ships deal more and take 10% less; hits are combat. */
    static float hitIn(Element target, float dmg, Projectile p) {
        try {
            if (p == null || target == null || dmg <= 0) return dmg;
            Element s = p.sender;
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            float out = dmg;
            if (s != null && s == ps && ME.kind != NONE) {
                ME.combatAt = ME.clock;
                if (ME.kind == BIG && ME.veiled) {
                    out *= 1f + dmgBonus(ME.stage);
                    if (target instanceof Ennemis && hiddenFrom(target, ps)) heardFrom((Ennemis) target, ps);   // they turn to where it came from
                }
            } else if (s != null && !NPC.isEmpty()) {
                N n = NPC.get(s);
                if (n != null) { n.combatAt = n.clock; if (n.big && n.veiled) out *= 1f + dmgBonus(n.stage); }
            }
            if (!NPC.isEmpty() && !target.isPlayer) {
                N n = NPC.get(target);
                if (n != null) { n.combatAt = n.clock; if (n.big && n.veiled) out *= 1f - bigDr(); }
            }
            return out;
        } catch (Throwable t) {
            return dmg;
        }
    }

    /** ModPolice.factionGuns (Level.commitChanges): new shots. The player's shots and missiles break its veil. */
    static void fired(List<?> toAdd) {
        try {
            if (toAdd == null) return;
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            for (int i = 0; i < toAdd.size(); i++) {
                Object o = toAdd.get(i);
                if (!(o instanceof Projectile)) continue;
                Element s = ((Projectile) o).sender;
                if (s == null) continue;
                if (s == ps && ME.kind != NONE) { ME.combatAt = ME.clock; if (ME.kind == SMALL) brk(ps, "fire"); else ME.lastBreak = ME.clock; }
                else if (!NPC.isEmpty()) {
                    N n = NPC.get(s);
                    if (n != null) { n.lastFire = n.clock; n.combatAt = n.clock; }
                }
            }
        } catch (Throwable t) {
            // a shot still flies
        }
    }

    /** ModMissile.hostile / player target picks: a hidden NPC is no target. */
    static boolean untargetable(Element e) {
        return hidden(e);
    }

    // ================================================================== losing the target, searching
    static final class S {
        Element target;
        float x, y;
        boolean arrived;
        long waitLeft;
    }

    private static final Map<Ennemis, S> SEARCH = Collections.synchronizedMap(new WeakHashMap<Ennemis, S>());
    private static final Vector2 goal = new Vector2();

    /** The NPC loses its target: it flies to the last seen spot, searches, then patrols (its stock activity). */
    private static void lose(Ennemis e, Element target, boolean drop) {
        S s = SEARCH.get(e);
        if (s == null) {
            s = new S();
            s.x = target.position.x; s.y = target.position.y;
            s.waitLeft = searchMs();
            s.target = target;
            SEARCH.put(e, s);
            if (logs < 300) log("lost " + e.getClass().getSimpleName() + " d=" + Math.round(e.position.distance(target.position)));
        }
        if (drop && e.attackTarget == target) e.attackTarget = null;   // stock doAttackTarget: onAttackTargetStop + its patrol activity
    }

    /** A cloaked Far Meridian hit this NPC: it heads for where the shot came from. */
    private static void heardFrom(Ennemis e, Element shooter) {
        S s = SEARCH.get(e);
        if (s == null) { lose(e, shooter, true); return; }
        s.x = shooter.position.x; s.y = shooter.position.y; s.arrived = false; s.waitLeft = searchMs();
    }

    private static void loseCivil(CivilShip c) {
        try {
            c.chasseTarget = null;
            c.curState = CivilState.ACTIVITY;
            c.onChaseStop();
            if (logs < 300) log("civil lost " + c.getClass().getSimpleName());
        } catch (Throwable t) {
            // it may keep chasing
        }
    }

    /** ModV35.ai first (end of Ennemis.doPhysic): a searching NPC flies to the last seen spot, waits, then patrols. */
    static boolean search(Ennemis e, long j) {
        if (SEARCH.isEmpty()) return false;
        S s = SEARCH.get(e);
        if (s == null) return false;
        try {
            if (e.removed || e.life <= 0) { SEARCH.remove(e); return false; }
            Element t = s.target;
            if (e.attackTarget != null) { SEARCH.remove(e); return false; }   // found something else to fight
            if (t != null && !t.removed && !hiddenFrom(e, t) && e.position.distance(t.position) < REACQUIRE) {
                SEARCH.remove(e);
                e.initAttackTarget(t);
                if (logs < 300) log("reacquired " + e.getClass().getSimpleName());
                return false;
            }
            float dx = s.x - e.position.x, dy = s.y - e.position.y;
            float d = (float) Math.sqrt(dx * dx + dy * dy);
            if (!s.arrived && d > ARRIVE) {
                goal.set(s.x, s.y);
                ModCcef.steer(e, goal, j, 4f);
                float to = ModV35.norm((float) Math.toDegrees(Math.atan2(dy, dx)) + 90);
                float diff = ModV35.norm(to - e.spin);
                e.spinSpeed = Math.abs(diff) < 4 ? 0 : diff > 0 ? e.maxTurnFactor : -e.maxTurnFactor;
                e.isPousee = Math.abs(diff) < 100;
                return true;
            }
            if (!s.arrived) { s.arrived = true; if (logs < 300) log("searching " + e.getClass().getSimpleName()); }
            s.waitLeft -= Math.max(0, j);
            e.speed.set(e.speed.x * 0.94f, e.speed.y * 0.94f);   // drifts to a stop
            e.spinSpeed = e.maxTurnFactor * 0.5f;                // and turns, looking
            e.isPousee = false;
            if (s.waitLeft <= 0) {
                SEARCH.remove(e);
                e.spinSpeed = 0;
                if (logs < 300) log("gave up " + e.getClass().getSimpleName() + " (patrol)");
                return false;
            }
            return true;
        } catch (Throwable t) {
            SEARCH.remove(e);
            return false;
        }
    }

    /** ModAlerts: an NPC that is searching for the player is not "disengaging" (no text, no sound). */
    static boolean searching(Element e) {
        return !SEARCH.isEmpty() && e instanceof Ennemis && SEARCH.containsKey(e);
    }

    // ================================================================== per frame (ModCaps.tick, game time)
    private static final Element[] NOKEYS = new Element[0];

    static void tick(PlayerShip ps, long j) {
        try {
            if (j < 0) j = 0;
            if (j > 250) j = 250;
            test(ps);
            player(ps, j);
            if (!ModLan.guestActive()) { npcs(ps, j); sweep(ps); }   // NPCs live on the host
            lan();
            anyVeil = (ME.kind == SMALL && ME.veiled) || npcVeiled;
            logLine(ps);
        } catch (Throwable t) {
            if (errLogs++ < 5) log("tick error " + t);   // skip a frame
        }
    }

    private static void player(PlayerShip ps, long j) {
        P m = ME;
        m.clock += j;
        int k = playerKind(ps);
        if (k != m.kind) { m.kind = k; m.veiled = false; m.ph[0] = 0; m.fs = -1; m.topSeen = 0; m.an = 0; }
        if (k == NONE || ps == null || ps.removed || ps.life <= 0 || ps.isDocked || ObjectRegistry.INSTANCE.game.mapMode) {
            if (m.veiled) { m.veiled = false; }
            m.lastBreak = m.clock;   // a fresh 1.5 s after docking / respawn
            m.ph[0] = 0;
            return;
        }
        m.stage = playerStage();
        try { if (ModSkill.uiState == ModSkill.TELE) { m.combatAt = m.clock; if (k == SMALL) brk(ps, "skill"); } } catch (Throwable t) { /* no skill */ }
        if (ps.beamActive) { m.combatAt = m.clock; if (k == SMALL) brk(ps, "beam"); }
        float sp = (float) Math.sqrt(ps.speed.x * ps.speed.x + ps.speed.y * ps.speed.y);
        if (m.topFor != ps.shipSpec) { m.topFor = ps.shipSpec; m.topSeen = 0; }
        if (!ps.isBoosterEnabled && sp > m.topSeen) m.topSeen = sp;
        if (k == SMALL) {
            boolean on = armed(m.clock, m.lastBreak, armMs());
            if (on && !m.veiled) {
                m.veiled = true;
                ripple(m, false);
                ModSound.play("shield_up", 0.35f, 1.6f, 400);
                log("veil armed stage=" + m.stage);
            }
            m.fsMax = ps.shield == null ? 0 : flightPct(m.stage) * ps.shield.capacity;
            if (m.fs < 0 || m.fs > m.fsMax) m.fs = m.fsMax;   // first tick, or a smaller shield fitted
            if (m.fs < m.fsMax && m.clock - m.fsHitAt >= refillMs()) m.fs = m.fsMax;   // refills 3 s after its last hit
            if (m.veiled && sp > 0.01f) {   // faster: the same flight, further each frame (world speed is per 10 ms)
                float b = speedBonus(m.stage) * j / 10f;
                ps.position.add(ps.speed.x * b, ps.speed.y * b);
            }
        } else {
            boolean combat = m.clock - m.combatAt <= COMBAT_MS || hunted(ps);
            int was = m.ph[0];
            int ph = cycle(m.ph, m.left, combat, j, cloakMs(), shownMs());
            boolean c = ph == 1;
            if (c != m.veiled) {
                m.veiled = c;
                ripple(m, !c);
                ModSound.play(c ? "shield_up" : "shield_down", 0.35f, c ? 1.6f : 1.3f, 400);
                log("cloak " + (c ? "on" : "off") + " phase " + was + "->" + ph + " stage=" + m.stage);
            }
        }
        afterSample(m, ps, sp, j);
        trailSample(m, ps, j);
        if (m.veiled && ps.beamTarget != null && hidden(ps.beamTarget)) ps.beamTarget = null;
    }

    /** Any NPC targeting or searching for the player counts as combat for the big cycle. */
    private static long huntedAt = Long.MIN_VALUE / 4;
    private static boolean huntedWas;

    private static boolean hunted(PlayerShip ps) {   // rescanned every 250 ms
        long now = ME.clock;
        if (now - huntedAt < 250 && now >= huntedAt) return huntedWas;
        huntedAt = now;
        return huntedWas = huntedScan(ps);
    }

    private static boolean huntedScan(PlayerShip ps) {
        if (!SEARCH.isEmpty()) {
            synchronized (SEARCH) { for (S s : SEARCH.values()) if (s.target == ps) return true; }
        }
        List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (e instanceof Ennemis && ((Ennemis) e).attackTarget == ps && !e.removed && e.position.distance(ps.position) < REACQUIRE) return true;
        }
        return false;
    }

    /** The small veil breaks (shot, missile, skill, beam, mine). */
    private static void brk(PlayerShip ps, String why) {
        P m = ME;
        m.lastBreak = m.clock;
        if (!m.veiled) return;
        m.veiled = false;
        ripple(m, true);
        ModSound.play("shield_down", 0.35f, 1.3f, 400);
        log("veil broken by " + why);
    }

    private static void ripple(P m, boolean out) { m.rippleAt = m.clock; m.rippleOut = out; }

    private static boolean fast(PlayerShip ps) {
        float sp = (float) Math.sqrt(ps.speed.x * ps.speed.x + ps.speed.y * ps.speed.y);
        return ME.topSeen > 0 && sp > HALF * ME.topSeen;
    }

    private static boolean npcVeiled;
    private static long npcSweepMs;

    private static void npcs(PlayerShip ps, long j) {
        boolean any = false;
        List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (!(e instanceof Ennemis) || e.removed || e.life <= 0) continue;
            int k = npcKind(e);
            if (k == NONE) { if (!NPC.isEmpty()) NPC.remove(e); continue; }
            N n = NPC.get(e);
            if (n == null) {
                n = new N();
                n.lastFire = n.clock - armMs();   // a fresh NPC starts ready to veil
                NPC.put(e, n);
            }
            n.big = k == BIG;
            n.clock += j;
            if (n.stage == 0) n.stage = clampSt(ModV35.enemyStage(e));   // fixed for the NPC's life
            Element at = ((Ennemis) e).attackTarget;
            boolean hunting = at != null && !at.removed && (at.isPlayer || ModLan.isProxy(at));
            if (!n.big) {
                n.veiled = hunting && armed(n.clock, n.lastFire, armMs());   // approach veiled, uncloak to attack
            } else {
                boolean combat = hunting || n.clock - n.combatAt <= COMBAT_MS;
                n.veiled = cycle(n.ph, n.left, combat, j, cloakMs(), shownMs()) == 1;
            }
            if (n.veiled != n.wasVeiled) {
                n.wasVeiled = n.veiled;
                n.rippleAt = n.clock;
                n.rippleOut = !n.veiled;
                if (logs < 300) log("npc " + (n.big ? "big" : "small") + " " + (n.veiled ? "veiled" : "visible"));
            }
            if (n.veiled) any = true;
        }
        npcVeiled = any;
        npcSweepMs += j;
        if (!NPC.isEmpty() && npcSweepMs >= 500) {   // gone from the level (respawned elsewhere, removed), twice a second
            npcSweepMs = 0;
            Element[] ks;
            synchronized (NPC) { ks = NPC.keySet().toArray(NOKEYS); }
            for (Element e : ks) if (e == null || e.removed || e.life <= 0) NPC.remove(e);
        }
    }

    /** NPCs hunting a hidden target lose it (Ennemis: search; CivilShip hunters: back to their activity). */
    private static void sweep(PlayerShip ps) {
        Element px = ModLan.proxy;
        boolean me = meHidden() && ps != null;
        boolean guest = px != null && guestHidden && guestKind != NONE && System.currentTimeMillis() - guestAt <= 5000;
        if (!me && !guest) return;
        List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (e == null || e.removed || e.isPlayer) continue;
            if (e instanceof Ennemis) {
                Element at = ((Ennemis) e).attackTarget;
                if (at == null || (at != ps && at != px)) continue;
                if (hiddenFrom(e, at)) lose((Ennemis) e, at, true);
            } else if (e instanceof CivilShip && me) {
                CivilShip c = (CivilShip) e;
                if (c.chasseTarget == ps && hiddenFrom(c, ps)) loseCivil(c);
            }
        }
    }

    // ================================================================== co-op / PvP
    private static long lanSendAt;
    private static int lanSentKind = -1;
    private static boolean lanSentHidden;

    /** Guest -> host: my Helion kind and whether I am hidden now (on change, else every 2 s). */
    private static void lan() {
        if (!ModLan.connected || !ModLan.guestActive()) return;
        long now = System.currentTimeMillis();
        boolean h = meHidden();
        if (ME.kind != lanSentKind || h != lanSentHidden || now - lanSendAt >= 2000) {
            lanSendAt = now; lanSentKind = ME.kind; lanSentHidden = h;
            ModLan.sendHelion(ME.kind, h);
        }
    }

    /** ModLan reader (host): the guest's state. */
    static void lanIn(int kind, boolean hide) {
        guestKind = kind == SMALL || kind == BIG ? kind : NONE;
        guestHidden = hide;
        guestAt = System.currentTimeMillis();
    }

    static boolean pvp() {
        return ModLan.pvp || ModLan.pvpRoom;
    }

    // my hull's queue range this frame (the stream to the partner scales its alpha)
    private static int selfFrom = -1, selfTo = -1;

    /** ModLan.capture: alpha factor for queue entry i in the stream to the other player. */
    static float peerAlpha(int i) {
        if (i < selfFrom || i >= selfTo || ME.kind == NONE || !ME.veiled) return 1f;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode) return 1f;
            float d = 1e9f;
            float[] pp = ModLan.peerPos();
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (pp != null && ps != null) { float dx = pp[0] - ps.position.x, dy = pp[1] - ps.position.y; d = (float) Math.sqrt(dx * dx + dy * dy); }
            return partnerFactor(ME.kind, true, pvp(), d, ownA(), partnerA(), spot());
        } catch (Throwable t) {
            return 1f;
        }
    }

    // ================================================================== drawing (ModLive.draw)
    /** ModLive.draw, first: true = not drawn (a hidden NPC; only its ripple shows). */
    static boolean skip(Element e) {
        if (NPC.isEmpty() || e == null || e.isPlayer) return false;
        try {
            if (!hidden(e)) return false;
            N n = NPC.get(e);
            if (n != null) rippleAt(e, n.clock - n.rippleAt, n.rippleOut);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** ModLive.draw, before the element queues itself: the queue position (for the fade), -1 = nothing to do. */
    static int mark(Element e) {
        if (e == null) return -1;
        if (e.isPlayer) return e == ObjectRegistry.INSTANCE.playerShip && ME.kind != NONE ? ModWarpOut.mark() : -1;
        if (NPC.isEmpty()) return -1;
        N n = NPC.get(e);
        return n != null ? ModWarpOut.mark() : -1;
    }

    /** ModLive.draw, after the element queued itself: hull alpha, shimmer, after-images, ripple, PvP trail. */
    static void drawn(Element e, int from) {
        if (from < 0) return;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode) return;
            if (e.isPlayer) { drawMe((PlayerShip) e, from); return; }
            N n = NPC.get(e);
            if (n == null) return;
            if (n.veiled) {   // a spotted big cloak: the own-screen look
                fade(from, ownA());
                shimmer(e, n.clock);
            }
            rippleAt(e, n.clock - n.rippleAt, n.rippleOut);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    private static void drawMe(PlayerShip ps, int from) {
        P m = ME;
        if (m.kind == NONE || ps.removed || ps.isDocked) { selfFrom = selfTo = -1; return; }
        if (m.veiled) {
            fade(from, ownA());
            Drawable d = ps.getDrawableObject();
            afterImages(m, d);
            shimmer(ps, m.clock);
        }
        rippleAt(ps, m.clock - m.rippleAt, m.rippleOut);
        selfFrom = from;
        selfTo = ModWarpOut.mark();
        if (m.veiled && pvp()) pvpTrail(m, ps);   // outside the self range: the opponent sees it at full strength
    }

    private static Field fA, fIdx, fSize;

    /** Multiplies the alpha of queue entries [from, end) by k (the hull, its shield and every layer drawn with it). */
    private static int fadeErr;

    private static void fade(int from, float k) {
        try {
            if (fA == null) {   // all three or none, so a partial failure does not throw every frame
                java.lang.reflect.Field a = RenderElement.class.getDeclaredField("a"); a.setAccessible(true);
                java.lang.reflect.Field x = RenderQueue.class.getDeclaredField("waitingQueueIndex"); x.setAccessible(true);
                java.lang.reflect.Field z = RenderQueue.class.getDeclaredField("queueSize"); z.setAccessible(true);
                fIdx = x; fSize = z; fA = a;
            }
            RenderQueue q = ObjectRegistry.INSTANCE.renderQueue;
            int to = fSize.getInt(q);
            RenderElement[] arr = q.objectQueue[fIdx.getInt(q)];
            for (int i = from; i < to && i < arr.length; i++) if (arr[i] != null) fA.setFloat(arr[i], fA.getFloat(arr[i]) * k);
        } catch (Throwable t) {
            if (fadeErr++ == 0) log("fade error " + t);   // drawn solid this frame
        }
    }

    private static String tex(String gemini, String fallback) {
        try { return ModArt.ready(gemini) != null ? gemini : fallback; } catch (Throwable t) { return fallback; }
    }

    // Helion violet (follow-ups page colour 190,120,255)
    static final float R = 0.75f, G = 0.5f, B = 1.0f;

    private static float sizeOf(Element e) {
        Drawable d = e.getDrawableObject();
        float s = ModLive.sizeOf(d);
        return s > 0 ? s : 120f;
    }

    /** Heat-shimmer edge: the Gemini ring around the hull, wobbling. */
    private static void shimmer(Element e, long clock) {
        float s = sizeOf(e) * 1.12f;
        String t = tex("fx_helion_shimmer_edge", "fx_shock");
        float w = 1f + 0.035f * (float) Math.sin(clock / 90.0), h = 1f + 0.035f * (float) Math.sin(clock / 117.0 + 1.3);
        ModFx.spr(t, e.position.x, e.position.y, s * w, s * h, (clock / 60f) % 360, R, G, B, 0.42f, true);
        ModFx.spr(t, e.position.x, e.position.y, s * h * 0.96f, s * w * 0.96f, -(clock / 85f) % 360, 0.9f, 0.85f, 1.0f, 0.2f, true);
    }

    /** Arm (inward, brightening) and break (outward, fading) ripple, 500 ms. */
    private static void rippleAt(Element e, long age, boolean out) {
        if (age < 0 || age > 500) return;
        float t = age / 500f;
        float s = sizeOf(e);
        float k = out ? 0.8f + 1.2f * t : 1.9f - 0.9f * t;
        float a = out ? 0.85f * (1f - t) : 0.25f + 0.6f * t * (1f - t) * 2f;
        ModFx.spr(tex("fx_helion_ripple_ring", "fx_shock"), e.position.x, e.position.y, s * k, s * k, 0, R, G, B, Math.max(0f, a), true);
    }

    private static void afterSample(P m, PlayerShip ps, float sp, long j) {
        m.aAcc += j;
        if (m.aAcc < 70) return;
        m.aAcc = 0;
        boolean on = m.veiled && m.topSeen > 0 && sp > AFTER_SPEED * m.topSeen;
        if (!on) { if (m.an > 0) m.an--; return; }
        for (int i = m.ax.length - 1; i > 0; i--) { m.ax[i] = m.ax[i - 1]; m.ay[i] = m.ay[i - 1]; m.ar[i] = m.ar[i - 1]; }
        m.ax[0] = ps.position.x; m.ay[0] = ps.position.y; m.ar[0] = ps.spin;
        if (m.an < m.ax.length) m.an++;
    }

    /** Three fading copies of the hull behind it (inside the self range: own screen and co-op partner, never PvP). */
    private static void afterImages(P m, Drawable d) {
        if (d == null || d.myTexture == null || d.dimensions == null || m.an == 0) return;
        for (int k = 0; k < m.an; k++) {
            float a = 0.4f * (1f - k / 3f);   // before the hull fade: about 0.14 / 0.09 / 0.05 on screen
            ModFx.sprTex(d.myTexture, m.ax[k], m.ay[k], d.dimensions.x, d.dimensions.y, m.ar[k], R, G, B, a, true, 0, 0, 1, 1);
        }
    }

    private static void trailSample(P m, PlayerShip ps, long j) {
        if (ps.isPousee || ps.isBoosterEnabled) m.thrustAt = m.clock;
        if (m.kind != BIG || !m.veiled) return;
        m.tx[m.ti] = ps.position.x; m.ty[m.ti] = ps.position.y; m.tt[m.ti] = m.clock;
        m.ti = (m.ti + 1) % m.tx.length;
    }

    private static final Vector2 ta = new Vector2(), tb = new Vector2();

    /** PvP trackers: small = a 0.4 s afterburner flicker every 2.5 s under thrust; big = the last 1 s of the path. */
    private static void pvpTrail(P m, PlayerShip ps) {
        float sz = sizeOf(ps);
        String strip = tex("fx_helion_afterburner_strip", "fx_beam");
        if (m.kind == SMALL) {
            boolean thrust = m.clock - m.thrustAt < 150;
            if (thrust && m.clock - m.flickAt >= FLICKER_GAP_MS) m.flickAt = m.clock;
            long age = m.clock - m.flickAt;
            if (age < 0 || age > FLICKER_MS) return;
            float a = 0.9f * (1f - age / (float) FLICKER_MS) * (0.75f + 0.25f * (float) Math.random());
            ModFx.local(ps.position, ps.spin, 0, sz * 0.45f, ta);
            ModFx.local(ps.position, ps.spin, 0, sz * 1.05f, tb);
            ModFx.strip(strip, ta.x, ta.y, tb.x, tb.y, sz * 0.22f, 1.0f, 0.7f, 0.95f, a, true);
            return;
        }
        int n = m.tx.length;
        for (int k = 1; k < n; k++) {
            int i = ((m.ti - k) % n + n) % n, p = ((m.ti - k - 1) % n + n) % n;
            long age = m.clock - m.tt[i];
            if (m.tt[p] == 0 || age > TRAIL_MS || m.clock - m.tt[p] > TRAIL_MS) break;
            float a = 0.7f * (1f - age / (float) TRAIL_MS);
            ModFx.strip(strip, m.tx[i], m.ty[i], m.tx[p], m.ty[p], sz * 0.18f, 1.0f, 0.7f, 0.95f, a, true);
        }
    }

    static void clear() {
        NPC.clear(); SEARCH.clear(); npcCache.clear(); testNpc.clear();
        npcVeiled = false; anyVeil = false; selfFrom = selfTo = -1;
    }

    // ================================================================== emulator switch corsair_helion
    // Values (comma list): "small" / "big" = the rules on the flown hull; "s1".."s5" = stage; "log" = one line a second;
    // "god" = the hull never drops under 30%; "npc" / "npcbig" = enemies within 3000 become Helion small / big NPCs (once each).
    private static String tvCache, testSeen;
    private static long tvAt, logNext;

    /** corsair_helion, read at most once a second (never present on a phone). */
    private static String tv() {
        long now = System.currentTimeMillis();
        if (now - tvAt > 1000) { tvAt = now; tvCache = ModDev.testValue("corsair_helion"); }
        return tvCache;
    }

    private static void test(PlayerShip ps) {
        String tv = tv();
        if (tv == null || ps == null) return;
        if (tv.contains("god") && ps.life < ps.maxLife * 0.3f) ps.life = ps.maxLife * 0.3f;
        if (tv.contains("npc")) {
            boolean big = tv.contains("npcbig");
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Ennemis) || e.removed || e.life <= 0 || testNpc.containsKey(e) || Mod.isDrone(e) || ModCcef.isCcef(e)) continue;
                if (e.position.distance(ps.position) > 3000) continue;
                testNpc.put(e, big);
                npcCache.remove(e);
                log("test npc " + (big ? "big " : "small ") + e.getClass().getSimpleName());
            }
        }
        if (!tv.equals(testSeen)) { testSeen = tv; log("test switch " + tv); }
    }

    private static void logLine(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now < logNext) return;
        String tv = tv();
        if (tv == null || !tv.contains("log")) return;
        logNext = now + 1000;
        float sp = ps == null ? 0 : (float) Math.sqrt(ps.speed.x * ps.speed.x + ps.speed.y * ps.speed.y);
        int hunting = 0;
        if (ps != null) {
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) { Element e = els.get(i); if (e instanceof Ennemis && ((Ennemis) e).attackTarget == ps) hunting++; }
        }
        StringBuilder sb = new StringBuilder("helion me kind=").append(ME.kind).append(" stage=").append(ME.stage)
            .append(" hidden=").append(meHidden()).append(" phase=").append(ME.ph[0]).append(" fs=").append(Math.round(Math.max(0, ME.fs)))
            .append("/").append(Math.round(ME.fsMax)).append(" speed=").append(Math.round(sp * 100) / 100f).append(" top=")
            .append(Math.round(ME.topSeen * 100) / 100f).append(" hunting=").append(hunting).append(" searching=").append(SEARCH.size())
            .append(" hull=").append(ps == null ? 0 : Math.round(ps.life)).append("/").append(ps == null ? 0 : Math.round(ps.maxLife));
        synchronized (NPC) {
            for (Map.Entry<Element, N> en : NPC.entrySet()) {
                N n = en.getValue();
                Element e = en.getKey();
                sb.append(" | npc ").append(n.big ? "big" : "small").append(" veiled=").append(n.veiled).append(" hidden=").append(hidden(e))
                    .append(" d=").append(ps == null ? 0 : Math.round(e.position.distance(ps.position)));
            }
        }
        android.util.Log.i("CorsairMod", sb.toString());
    }

    private static int logs, errLogs;

    private static void log(String s) {
        if (logs++ < 300) android.util.Log.i("CorsairMod", "helion " + s);
    }
}
