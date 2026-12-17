package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerCanon;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.Mine;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.GameRenderer;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v64 SRS Resolute shield emitters (owner picks 2026-12-02, space-corsair/proposals/ability-picks/specs/resolute-emitters.md;
 * owner cards 2026-12-03: x1 fire-back under 10% soaked, s5 counts as a big ship for effects).
 * <ul>
 * <li>Every stage: six gold-cyan hex emitter plates orbit the hull (hits near one make it flare; never destroyed, no other
 * gameplay) and the ship takes 15% less damage, always.</li>
 * <li>s5 skill, automatic: 5% of the hull or 20% of the shield taken within the last 3 s starts an 8 s soak (no damage,
 * the emitters count what they soak), then a 5 s fire-back (each emitter fires the equipped turret's shot at x1 / x1.5 /
 * x2 / x3 for soaked under 10% / 10% / 25% / 50% of the own hull), immune for the whole 13 s except doomsday lances and
 * mines, then a 20 s cooldown. Fire-back does 50% less to bigger classes than the Resolute, bosses and titans.
 * Targets: whoever hit the ship during the soak (alive, biggest damage first), then the target it is engaging, then
 * the nearest hostile in range.</li>
 * <li>Police Resolute s5 (Spartan waves, not CCEF): same trigger and 13 s window, 40 s cooldown, 70% damage reduction for
 * the 13 s instead of immunity, own gun damage in the faction gun look; its whole fire-back deals at most 40% of the
 * player's max hull.</li>
 * <li>Not built (owner on hold): shooting the emitters to interrupt the skill.</li>
 * </ul>
 * Numbers are ModTune keys. Every entry point swallows its own errors.
 */
public final class ModResolute {
    private ModResolute() {}

    static final String ART = "secret_spartan";
    static final int N = 6;
    static final int OWN_CLASS = ModShips.BATTLECRUISER;

    // ================================================================== numbers (owner picks; ModTune keys)
    static final float DR = 0.15f;
    static final float TRIG_HULL = 0.05f, TRIG_SHIELD = 0.20f;
    static final long WINDOW_MS = 3000, SOAK_MS = 8000, FIRE_MS = 5000, CD_MS = 20000, POLICE_CD_MS = 40000;
    static final float T1 = 0.10f, T2 = 0.25f, T3 = 0.50f;
    static final float M0 = 1.0f, M1 = 1.5f, M2 = 2.0f, M3 = 3.0f;
    static final float BIG_CUT = 0.5f;
    static final float POLICE_DR = 0.70f, POLICE_CAP = 0.40f;
    static final long ENGAGED_MS = 4000;          // [Claude pick, told] "the target you're engaging" = hit by you in the last 4 s
    static final float ORBIT_S = 24f;             // [Claude pick, told] one slow orbit every 24 s
    static final float RADIUS = 0.62f;            // [Claude pick, told] orbit radius, share of the drawn hull size

    static float dr() { return ModTune.f("resolute.dr", DR, 0f, 0.9f); }
    static float trigHull() { return ModTune.f("resolute.trig_hull", TRIG_HULL, 0.001f, 1f); }
    static float trigShield() { return ModTune.f("resolute.trig_shield", TRIG_SHIELD, 0.001f, 1f); }
    static long windowMs() { return (long) (1000 * ModTune.f("resolute.window_s", WINDOW_MS / 1000f, 0.5f, 10f)); }
    static long soakMs() { return (long) (1000 * ModTune.f("resolute.soak_s", SOAK_MS / 1000f, 1f, 30f)); }
    static long fireMs() { return (long) (1000 * ModTune.f("resolute.fire_s", FIRE_MS / 1000f, 1f, 30f)); }
    static long cdMs() { return (long) (1000 * ModTune.f("resolute.cd_s", CD_MS / 1000f, 1f, 300f)); }
    static long policeCdMs() { return (long) (1000 * ModTune.f("resolute.police_cd_s", POLICE_CD_MS / 1000f, 1f, 300f)); }
    static float bigCut() { return ModTune.f("resolute.big_cut", BIG_CUT, 0f, 1f); }
    static float policeDr() { return ModTune.f("resolute.police_dr", POLICE_DR, 0f, 1f); }
    static float policeCap() { return ModTune.f("resolute.police_cap", POLICE_CAP, 0f, 5f); }

    // ================================================================== state
    static final int READY = 0, SOAK = 1, FIRE = 2, CD = 3;

    static final class St {
        final boolean police;
        boolean forceS5;
        int phase = READY;
        long left;                              // ms left in the current phase
        long clock;                             // game ms
        final long[] wt = new long[96];         // trigger window: hit time, hull part, shield part
        final float[] wh = new float[96], ws = new float[96];
        int wi;
        float soaked, mult = 1f, dealt;
        final Map<Element, float[]> hitters = new WeakHashMap<Element, float[]>();
        final long[] reload = new long[N], flare = new long[N], muzzle = new long[N];
        float D = 400;
        int shots, logShots;
        float logSoaked;
        St(boolean police) { this.police = police; for (int i = 0; i < N; i++) { flare[i] = -100000; muzzle[i] = -100000; } }

        void reset() {
            phase = READY; left = 0; soaked = 0; mult = 1f; dealt = 0; hitters.clear();
            for (int i = 0; i < wt.length; i++) { wt[i] = 0; wh[i] = 0; ws[i] = 0; }
        }
    }

    static final St P = new St(false);
    private static final Map<Element, St> POL = Collections.synchronizedMap(new WeakHashMap<Element, St>());
    /** Fire-back shots: projectile -> {owner state, spawn ms, damage}. Removed on hit; pooled reuse caught by age. */
    private static final Map<Object, Object[]> SHOTS = Collections.synchronizedMap(new WeakHashMap<Object, Object[]>());
    /** Set around damage calls that count as doomsday lances (owner card 2026-12-03: Helion flagship Solar Lance sweep,
     *  enemy Phoenix Lance burn); enemy Phoenix Lance bolts are found by their tag. */
    static boolean lanceHit;
    private static Element engaged;
    private static long engagedAt;
    private static Projectile reducedP;   // police: the projectile ModLive.hit already reduced (Element.applyDamage skips it)

    // ================================================================== pure rules (JVM test VRESO)
    /** Fire-back multiplier for soaked / own max hull. Owner: x1.5 at 10%, x2 at 25%, x3 at 50%; card 2026-12-03: x1 below. */
    static float multFor(float share) {
        return share >= T3 ? M3 : share >= T2 ? M2 : share >= T1 ? M1 : M0;
    }

    /** Adds one hit to the 3 s window at {@code now}; true when the window now holds >= th of the hull or ts of the shield. */
    static boolean window(St s, long now, float hull, float shield, float maxHull, float shieldCap, long win, float th, float ts) {
        s.wt[s.wi] = now; s.wh[s.wi] = hull; s.ws[s.wi] = shield;
        s.wi = (s.wi + 1) % s.wt.length;
        float h = 0, sh = 0;
        for (int i = 0; i < s.wt.length; i++) {
            if (s.wt[i] <= 0 || now - s.wt[i] >= win) continue;
            h += s.wh[i]; sh += s.ws[i];
        }
        return (maxHull > 0 && h >= th * maxHull) || (shieldCap > 0 && sh >= ts * shieldCap);
    }

    /** Advances the phase clock; returns the phase entered this step (-1 = none). */
    static int step(St s, long j, long soak, long fire, long cd) {
        if (s.phase == READY) return -1;
        s.left -= j;
        if (s.left > 0) return -1;
        if (s.phase == SOAK) { s.phase = FIRE; s.left = fire; return FIRE; }
        if (s.phase == FIRE) { s.phase = CD; s.left = cd; return CD; }
        s.phase = READY; s.left = 0;
        return READY;
    }

    /** Starts the soak. */
    static void start(St s, long soak) {
        s.phase = SOAK; s.left = soak; s.soaked = 0; s.dealt = 0; s.hitters.clear();
        for (int i = 0; i < s.wt.length; i++) s.wt[i] = 0;
    }

    /** Damage factor of a fire-back shot on a target of class tcls (-1 unknown). */
    static float bigFactor(int tcls, boolean bossOrTitan, float cut) {
        return bossOrTitan || tcls > OWN_CLASS ? 1f - cut : 1f;
    }

    /** Police fire-back on the player: what may still land of {@code out}, given {@code dealt} so far. */
    static float capped(float out, float dealt, float playerMax, float cap) {
        return Math.max(0f, Math.min(out, cap * playerMax - dealt));
    }

    static boolean immune(int phase) { return phase == SOAK || phase == FIRE; }

    // ================================================================== who is a Resolute
    private static PlayerShip cachedPs;
    private static long cachedAt;
    private static int cachedStage = -1;   // -1 = not a Resolute

    /** Player Resolute stage (1-5), -1 = not flying one. Cached 200 ms. The emulator switch forces it. */
    static int playerStage(PlayerShip ps) {
        try {
            long now = System.currentTimeMillis();
            if (ps == cachedPs && now - cachedAt < 200) return cachedStage;
            cachedPs = ps; cachedAt = now; cachedStage = -1;
            if (ps == null || ps.removed || ps.shipSpec == null) return -1;
            String tv = tv();
            int st = ModV35.stage(ModV35.level(ModV35.currentShip()));
            if (tv != null && tv.contains("force")) { cachedStage = tv.contains("s4") ? 4 : 5; return cachedStage; }
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            if (h != null && ART.equals(h.art)) cachedStage = Math.max(1, st);
            return cachedStage;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** True for the s5 Resolute, player or police: ModVfx counts it as a big ship for effects (owner card 2026-12-03). */
    static boolean bigFx(Element e) {
        try {
            if (e instanceof PlayerShip) return e == ObjectRegistry.INSTANCE.playerShip && playerStage((PlayerShip) e) >= 5;
            St s = POL.get(e);
            return s != null && policeS5(e, s);
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean policeS5(Element e, St s) {
        return s.forceS5 || ModV35.enemyStage(e) >= 5;
    }

    // ================================================================== police roster (ModPolice)
    /** ModPolice.build: a built police hull; Spartan police Resolute only (the roster art), not CCEF. */
    static void built(Ennemis e, String art, boolean ccef) {
        try {
            if (ccef || !ART.equals(art)) { POL.remove(e); return; }
            St s = new St(true);
            s.forceS5 = ModDev.testFlag("corsair_elite_s5");
            POL.put(e, s);
            ModPolice.log("resolute police built s5=" + policeS5(e, s));
        } catch (Throwable t) {
            // a plain police hull
        }
    }

    static void forget(Element e) { POL.remove(e); }

    static void clear() { POL.clear(); SHOTS.clear(); }

    // ================================================================== damage hooks
    private static boolean exempt(Element sender, Projectile p) {
        return lanceHit || sender instanceof Mine || (p != null && ModLance.isLance(p));
    }

    private static float shieldCapOf(Element e) {
        try {
            if (e instanceof PlayerShip) { PlayerShip ps = (PlayerShip) e; return ps.shield == null ? 0 : ps.shield.capacity; }
            ModV34.Sh h = ModV34.bigShield.get(e);
            if (h != null) return h.cap;
            if (e instanceof fr.testudo.spacecorsair.business.ennemis.FrelonShip) {
                fr.testudo.spacecorsair.business.player.Shield s = ((fr.testudo.spacecorsair.business.ennemis.FrelonShip) e).shield;
                return s == null ? 0 : s.capacity;
            }
        } catch (Throwable t) { /* no shield */ }
        return 0;
    }

    /** Flares the plate nearest the direction a hit came from (emitters can be hit; no gameplay). */
    private static void flareFrom(St s, Element self, float x, float y) {
        float ang = (float) Math.toDegrees(Math.atan2(y - self.position.y, x - self.position.x));
        float orb = orbit(s);
        int best = 0;
        float bd = 999;
        for (int i = 0; i < N; i++) {
            float d = Math.abs(ModLive.normDelta(ang - (orb + i * 60)));
            if (d < bd) { bd = d; best = i; }
        }
        s.flare[best] = s.clock;
    }

    private static void flare(St s, Element self, Element sender, Projectile p) {
        try {
            if (p != null && p.position != null) flareFrom(s, self, p.position.x, p.position.y);
            else if (sender != null && sender != self && sender.position != null) flareFrom(s, self, sender.position.x, sender.position.y);
        } catch (Throwable t) { /* visual only */ }
    }

    private static void hitBy(St s, Element sender, float amount) {
        if (sender == null || sender instanceof Mine) return;
        float[] d = s.hitters.get(sender);
        if (d == null) s.hitters.put(sender, new float[] {amount});
        else d[0] += amount;
    }

    /**
     * Smali hook (hooks64_resolute) at the start of PlayerShip.applyDamage, before ModPrologue.damage and the shield: the
     * damage the player's Resolute takes. Every damage path reaches it (gunfire, skills, burns, mines, collisions).
     */
    public static float playerDamage(PlayerShip ps, float amount, Element sender, Projectile p) {
        amount = ModDimension.playerTaken(ps, amount);   // v67 Kre'tari dimension shift: 35% less while shifted (wrapped)
        try {
            if (amount <= 0 || ps == null) return amount;
            int st = playerStage(ps);
            if (st < 0) return amount;
            St s = P;
            boolean s5 = st >= 5;
            flare(s, ps, sender, p);
            if (s5 && immune(s.phase) && !exempt(sender, p)) {
                if (s.phase == SOAK) {
                    s.soaked += amount;
                    if (sender != ps) hitBy(s, sender, amount);
                }
                return 0f;
            }
            float out = amount * (1f - dr());
            if (s5 && s.phase == READY) {
                float sh = ps.shield == null ? 0 : Math.max(0f, Math.min(out, ps.shield.currentValue));
                if (window(s, s.clock, out - sh, sh, ps.maxLife, shieldCapOf(ps), windowMs(), trigHull(), trigShield())) {
                    start(s, soakMs());
                    Mod.floatText(ps, ModLang.tr("EMITTERS SOAKING"), 0.45f, 0.95f, 1.0f);
                    ModSound.play("shield_up", 0.55f, 1.25f, 500);
                    log("player soak start hull=" + Math.round(ps.life) + "/" + Math.round(ps.maxLife));
                }
            }
            return out;
        } catch (Throwable t) {
            return amount;
        }
    }

    /**
     * Smali hook (hooks64_resolute) at the start of Element.applyDamage (every subclass ends there): police Resolute
     * hull damage. The player is handled in playerDamage (its own applyDamage runs first and ends here after the shield).
     */
    public static float enemyDamage(Element e, float f, Element sender, Projectile p) {
        if (ModPrologue.active) f = ModPrologue.hullHit(e, f); // Element.applyDamage, after player shields
        f = ModDimension.hull(e, f, p);   // v67 Kre'tari dimension shift: NPC 35% less, hull lost shortens the shift (wrapped)
        try {
            if (e instanceof ModDrones.Drone) return ModDrones.damage((ModDrones.Drone) e, f, sender, p);   // v65: drone hull, never the element's
            if (e == null || e.isPlayer || f <= 0 || POL.isEmpty()) return f;
            St s = POL.get(e);
            if (s == null || !policeS5(e, s)) return f;
            boolean done = p != null && p == reducedP;
            if (done) reducedP = null;
            if (immune(s.phase)) {
                if (done) return f;
                return soakPolice(e, s, f, sender, p);
            }
            if (s.phase == READY) policeWindow(e, s, f, 0);
            return f;
        } catch (Throwable t) {
            return f;
        }
    }

    private static float soakPolice(Element e, St s, float f, Element sender, Projectile p) {
        if (s.phase == SOAK) {
            s.soaked += f;
            if (sender != e) hitBy(s, sender, f);
        }
        flare(s, e, sender, p);
        return f * (1f - policeDr());
    }

    private static void policeWindow(Element e, St s, float hull, float shield) {
        if (window(s, s.clock, hull, shield, e.maxLife, shieldCapOf(e), windowMs(), trigHull(), trigShield())) {
            start(s, soakMs());
            Mod.floatText(e, ModLang.tr("EMITTERS SOAKING"), 1.0f, 0.85f, 0.4f);
            log("police soak start life=" + Math.round(e.life) + "/" + Math.round(e.maxLife));
        }
    }

    /**
     * ModLive.hit, before the shields: fire-back shots lose 50% on bigger classes, bosses and titans; police Resolute in
     * its window takes 70% less (soak counted); the player's hits mark the target it is engaging.
     */
    static float hitIn(Element target, float dmg, Projectile p) {
        try {
            if (p == null || target == null || dmg <= 0) return dmg;
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (ps != null && p.sender == ps && target != ps && ModV35.standing(target) == -1) { engaged = target; engagedAt = P.clock; }
            float out = dmg;
            if (!SHOTS.isEmpty()) {
                Object[] sh = shot(p);
                if (sh != null) {
                    out *= bigFactor(clsOf(target), bossOrTitan(target), bigCut());
                    if (!(((St) sh[0]).police && target instanceof PlayerShip)) SHOTS.remove(p);   // capPlayer still needs it
                }
            }
            if (!POL.isEmpty() && !target.isPlayer) {
                St s = POL.get(target);
                if (s != null && policeS5(target, s) && immune(s.phase)) {
                    out = soakPolice(target, s, out, p.sender, p);
                    reducedP = p;
                } else {
                    reducedP = null;
                }
            }
            return out;
        } catch (Throwable t) {
            return dmg;
        }
    }

    /** ModLive.hit: what the police Resolute's shield took from this hit (trigger window). */
    static void shieldTaken(Element target, float taken) {
        try {
            if (taken <= 0 || target == null || target.isPlayer || POL.isEmpty()) return;
            St s = POL.get(target);
            if (s != null && s.phase == READY && policeS5(target, s)) policeWindow(target, s, 0, taken);
        } catch (Throwable t) { /* no trigger */ }
    }

    /** ModLive.hit, last: a police fire-back deals at most 40% of the player's max hull in all. */
    static float capPlayer(Element target, float out, Projectile p) {
        try {
            if (out <= 0 || p == null || !(target instanceof PlayerShip) || SHOTS.isEmpty()) return out;
            Object[] sh = shot(p);
            if (sh == null) return out;
            St s = (St) sh[0];
            if (!s.police) return out;
            float c = capped(out, s.dealt, target.maxLife, policeCap());
            s.dealt += c;
            SHOTS.remove(p);
            return c;
        } catch (Throwable t) {
            return out;
        }
    }

    private static Object[] shot(Projectile p) {
        Object[] sh = SHOTS.get(p);
        if (sh == null) return null;
        long age = System.currentTimeMillis() - (Long) sh[1];
        if (age > p.lifeTimeInMilli + 100) { SHOTS.remove(p); return null; }   // expired: a pooled reuse, not a fire-back shot
        return sh;
    }

    static int clsOf(Element e) {
        try {
            if (e instanceof PlayerShip) { ModShips.Hull h = ModShips.hullFor(((PlayerShip) e).shipSpec); return h == null ? -1 : h.cls; }
            if (ModCapitals.cap(e) != null) return ModShips.TITAN;
            if (e instanceof Ennemis) return ModV35.enemyClass((Ennemis) e);
        } catch (Throwable t) { /* unknown */ }
        return -1;
    }

    private static boolean bossOrTitan(Element e) {
        try {
            return ModBoss.isBoss(e) || ModCapitals.cap(e) != null || ModTitan.isTitanClass(e);
        } catch (Throwable t) {
            return false;
        }
    }

    // ================================================================== per frame (ModCaps.tick, game time)
    static void tick(PlayerShip ps, long j) {
        try {
            test(ps);
            if (j < 0) j = 0;
            int st = playerStage(ps);
            if (st < 0 || ps.removed || ps.life <= 0) { if (P.phase != READY) P.reset(); }
            else {
                P.clock += j;
                Drawable hd = ps.getDrawableObject();
                if (hd != null && hd.dimensions != null) P.D = testD(hd.dimensions.x);
                if (st >= 5) phase(ps, P, j);
                else if (P.phase != READY) P.reset();
            }
            if (!POL.isEmpty() && ps != null && !ps.isDocked) {
                Object[] ks;
                synchronized (POL) { ks = POL.keySet().toArray(); }
                for (Object o : ks) {
                    Element e = (Element) o;
                    St s = e == null ? null : POL.get(e);
                    if (s == null) continue;
                    if (e.removed || e.life <= 0) { POL.remove(e); continue; }
                    s.clock += j;
                    Drawable d = e.getDrawableObject();
                    if (d != null && d.dimensions != null) s.D = d.dimensions.x;
                    if (policeS5(e, s)) phase(e, s, j);
                }
            }
            logLine(ps);
        } catch (Throwable t) {
            if (errLogs++ < 5) log("tick error " + t);   // skip a frame
        }
    }

    private static void phase(Element self, St s, long j) {
        int to = step(s, j, soakMs(), fireMs(), s.police ? policeCdMs() : cdMs());
        if (to == FIRE) {
            s.mult = multFor(self.maxLife > 0 ? s.soaked / self.maxLife : 0);
            s.dealt = 0;
            for (int i = 0; i < N; i++) s.reload[i] = i * 60L;   // a ripple, not one six-gun volley
            String m = s.mult == (int) s.mult ? String.valueOf((int) s.mult) : String.valueOf(s.mult);
            Mod.floatText(self, ModLang.tr("FIRE-BACK") + " x" + m, 1.0f, 0.85f, 0.35f);
            ModSound.play("shield_down", 0.5f, 1.6f, 500);
            log((s.police ? "police" : "player") + " fire-back soaked=" + Math.round(s.soaked) + " share=" + (self.maxLife > 0 ? s.soaked / self.maxLife : 0) + " mult=" + s.mult);
        } else if (to == CD) {
            log((s.police ? "police" : "player") + " cooldown shots=" + s.shots + " dealtToPlayer=" + Math.round(s.dealt));
            s.shots = 0;
        } else if (to == READY) {
            log((s.police ? "police" : "player") + " ready");
        }
        if (s.phase == FIRE) fire(self, s, j);
    }

    // ================================================================== fire-back
    private static final Vector2 a = new Vector2(), b = new Vector2();

    static float orbit(St s) {
        return (s.clock / (ORBIT_S * 1000f) * 360f) % 360f;
    }

    /** Emitter i world position (orbit in world space, not turning with the hull). */
    private static void emitter(Element self, St s, int i, Vector2 out) {
        double r = Math.toRadians(orbit(s) + i * 60);
        float R = RADIUS * s.D;
        out.set(self.position.x + (float) Math.cos(r) * R, self.position.y + (float) Math.sin(r) * R);
    }

    private static void fire(Element self, St s, long j) {
        float range, speed, dmg;
        long reload;
        PlayerCanon c = null;
        ModCapitals.Gun gun = null;
        if (self instanceof PlayerShip) {
            PlayerShip ps = (PlayerShip) self;
            if (ps.isDocked || ps.playerCannons == null || ps.playerCannons.length == 0) return;
            c = ps.playerCannons[0];
            speed = Math.abs(c.shootSpeed);   // stock canons store it negative (bullet speed (0, shootSpeed) = forward)
            range = speed * 100f * c.shootLifeTime;   // Projectile.init: life = shootLifeTime s; flight = speed x 0.1 per ms
            dmg = c.shootDamage * s.mult;
            reload = Math.max(80, c.timeBewteenShootInMilli);
        } else {
            if (!(self instanceof Ennemis)) return;
            Ennemis en = (Ennemis) self;
            int fi = ModPolice.policeFactionOf(self);
            gun = ModCapitals.GUNS[fi >= 0 && fi < ModCapitals.GUNS.length ? fi : 0][0];
            speed = gun.speed;
            range = gun.range;
            dmg = en.bulletDamage * s.mult;
            reload = Math.max(150, en.milleSecBetweenShots);
        }
        if (tv() != null && s.left > fireMs() - 50) log((s.police ? "police" : "player") + " fire setup speed=" + speed + " range=" + Math.round(range) + " dmg=" + Math.round(dmg) + " reload=" + reload);
        if (speed <= 0 || dmg <= 0) return;
        Element tgt = null;
        boolean searched = false;
        for (int i = 0; i < N; i++) {
            s.reload[i] -= j;
            if (s.reload[i] > 0) continue;
            if (!searched) { tgt = target(self, s, range); searched = true; }
            if (tgt == null) { s.reload[i] = 120; if (tv() != null && noTgtLogs++ < 5) log((s.police ? "police" : "player") + " no target in range " + Math.round(range)); continue; }
            emitter(self, s, i, a);
            float dist = a.distance(tgt.position);
            float t = dist / (speed * 100f);
            float ax = tgt.position.x + tgt.speed.x * 100f * t, ay = tgt.position.y + tgt.speed.y * 100f * t;
            float ang = (float) Math.toDegrees(Math.atan2(ay - a.y, ax - a.x)) + 90;
            EnergyBullet p;
            if (c != null) {
                p = fr.testudo.spacecorsair.business.factory.GamePools.newEnnergyBullet()
                    .init(dmg, c.shootLifeTime, self, c.bulletA, c.bulletR, c.bulletG, c.bulletB, c.alterationSpecs);
            } else {
                p = fr.testudo.spacecorsair.business.factory.GamePools.newEnnergyBullet()
                    .init(dmg, 6, self, 1.0f, gun.r, gun.g, gun.b, ModWeapons.TAG[gun.fam]);
                p.lifeTimeInMilli = (long) (range * 1.15f / (speed * 0.1f));
            }
            p.position.setSameAs(a);
            p.speed.set(0.0f, -speed).applyRotatation(Math.toRadians(ang));
            p.spin = ang;
            List<Object> toAdd = (List<Object>) (List) ObjectRegistry.INSTANCE.game.currentLevel.toAdd;
            Object added = p;
            if (c != null) {   // the player's turret family: tag, colour, range, bolt form (Mod.addBullet)
                int n0 = toAdd.size();
                Mod.addBullet(toAdd, p);
                if (toAdd.size() > n0) added = toAdd.get(toAdd.size() - 1);
            } else {
                toAdd.add(p);
            }
            if (added instanceof Projectile) SHOTS.put(added, new Object[] {s, System.currentTimeMillis(), ((Projectile) added).damage});
            s.reload[i] = reload;
            s.muzzle[i] = s.clock;
            s.shots++;
            s.logShots++;
            float r = c != null ? c.bulletR : gun.r, g = c != null ? c.bulletG : gun.g, bl = c != null ? c.bulletB : gun.b;
            ModFx.part("fx_core", a.x, a.y, 0, 0, 140, 20, 90, r, g, bl, 1.0f, true, true);
        }
        if (searched && tgt != null) ModSound.play(c != null ? "gun_medium" : "gun_heavy", self.isPlayer ? 0.35f : 0.25f, 1.35f, 140);
    }

    private static boolean alive(Element e) {
        return e != null && !e.removed && e.life > 0;
    }

    /** Hit you during the soak (alive, in range, biggest damage first), then the engaged target, then the nearest hostile. */
    private static Element target(Element self, St s, float range) {
        Element best = null;
        float bd = -1;
        synchronized (s.hitters) {
            for (Map.Entry<Element, float[]> en : s.hitters.entrySet()) {
                Element e = en.getKey();
                if (!alive(e) || e.position.distance(self.position) > range) continue;
                if (s.police && e instanceof PlayerShip && s.dealt >= policeCap() * e.maxLife) continue;   // its cap is spent
                if (en.getValue()[0] > bd) { bd = en.getValue()[0]; best = e; }
            }
        }
        if (best != null) return best;
        if (!s.police) {
            if (alive(engaged) && P.clock - engagedAt <= ENGAGED_MS && engaged.position.distance(self.position) <= range) return engaged;
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            float nd = range;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!alive(e) || e == self || e instanceof Mine || ModV35.standing(e) != -1) continue;
                float d = e.position.distance(self.position);
                if (d < nd) { nd = d; best = e; }
            }
            return best;
        }
        Element at = self instanceof Ennemis ? ((Ennemis) self).attackTarget : null;
        if (alive(at) && at.position.distance(self.position) <= range && !(at instanceof PlayerShip && s.dealt >= policeCap() * at.maxLife)) return at;
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (alive(ps) && !ps.isDocked && ps.position.distance(self.position) <= range && s.dealt < policeCap() * ps.maxLife) return ps;
        return null;
    }

    // ================================================================== drawing
    private static String tex(String gemini, String fallback) {
        try { return ModArt.ready(gemini) != null ? gemini : fallback; } catch (Throwable t) { return fallback; }
    }

    /** Plates, arcs, soak glow. cx, cy = where self is drawn; ox, oy = world -> draw offset. */
    private static void draw(Element self, St s, boolean s5, float cx, float cy, float ox, float oy) {
        float D = s.D, R = RADIUS * D, pz = 0.17f * D;
        long t = s.clock;
        boolean soak = s5 && s.phase == SOAK, fire = s5 && s.phase == FIRE, cd = s5 && s.phase == CD;
        String plate = tex(soak ? "fx_resolute_plate_soak" : fire ? "fx_resolute_plate_fire" : "fx_resolute_plate_idle", "fx_core");
        boolean gem = !"fx_core".equals(plate);
        String arc = tex("fx_resolute_arc_strip", "fx_beam");
        float share = self.maxLife > 0 ? Math.min(1f, s.soaked / (self.maxLife * T3)) : 0;   // soak glow grows toward x3
        if (soak) {
            float pu = 0.5f + 0.5f * (float) Math.sin(t / 140.0);
            ModFx.spr("fx_glow", cx, cy, R * 2.7f, R * 2.7f, 0, 0.45f, 0.9f, 1.0f, 0.12f + 0.1f * pu + 0.15f * share, true);
            ModFx.spr("fx_shock", cx, cy, R * 2.25f, R * 2.25f, (t / 30f) % 360, 1.0f, 0.85f, 0.45f, 0.1f + 0.12f * share, true);
        }
        float[] px = new float[N], py = new float[N];
        float orb = orbit(s);
        for (int i = 0; i < N; i++) {
            double r = Math.toRadians(orb + i * 60);
            px[i] = cx + (float) Math.cos(r) * R;
            py[i] = cy + (float) Math.sin(r) * R;
        }
        float arcA = soak ? 0.55f + 0.2f * (float) Math.sin(t / 90.0) : fire ? 0.45f : cd ? 0.08f : 0.18f;
        for (int i = 0; i < N; i++) {
            int k = (i + 1) % N;
            float fl = 0.75f + 0.25f * (float) Math.sin(t / 55.0 + i * 1.9);   // crackle
            ModFx.strip(arc, px[i], py[i], px[k], py[k], pz * (soak ? 0.55f : 0.35f), 0.45f, 0.95f, 1.0f, arcA * fl, true);
        }
        for (int i = 0; i < N; i++) {
            float hit = Math.max(0f, 1f - (t - s.flare[i]) / 220f);
            float mz = Math.max(0f, 1f - (t - s.muzzle[i]) / 160f);
            float base = soak ? 0.85f + 0.15f * (float) Math.sin(t / 120.0 + i) : fire ? 0.95f : cd ? 0.45f : 0.7f;
            float rot = orb + i * 60 + 90;   // a plate faces out from the hull
            float sz = pz * (1f + 0.25f * hit + 0.3f * mz + (soak ? 0.1f * share : 0));
            // gold plate with a cyan core: the masters are greyscale, the engine tints
            ModFx.spr(plate, px[i], py[i], sz, sz, rot, 1.0f, 0.8f, 0.38f, Math.min(1f, base + 0.4f * hit), true);
            ModFx.spr(gem ? plate : "fx_glow", px[i], py[i], sz * 0.6f, sz * 0.6f, rot, 0.45f, 0.95f, 1.0f, Math.min(1f, 0.5f * base + 0.5f * hit + 0.6f * mz), true);
            if (soak || hit > 0 || mz > 0) ModFx.spr("fx_glow", px[i], py[i], sz * 1.8f, sz * 1.8f, 0, 0.5f, 0.95f, 1.0f, 0.15f + 0.35f * hit + 0.4f * mz + (soak ? 0.12f : 0), true);
            if (hit > 0.95f && Math.random() < 0.5) ModFx.part("fx_core", px[i] - ox, py[i] - oy, ModFx.rnd(-60, 60), ModFx.rnd(-60, 60), 260, 8, 26, 0.6f, 0.95f, 1.0f, 0.9f, true, true);
        }
    }

    /** ModCaps.drawOver: the player's emitters (every Resolute stage). */
    public static void over(PlayerShip ps) {
        try {
            int st = playerStage(ps);
            if (st < 0 || ps.removed || ObjectRegistry.INSTANCE.game.mapMode) return;
            Drawable hd = ps.getDrawableObject();
            if (hd == null || hd.dimensions == null) return;
            P.D = testD(hd.dimensions.x);
            Vector2 sc = GameRenderer.screenCenter;
            ModFx.relative = true;
            try {
                draw(ps, P, st >= 5, sc.x, sc.y, sc.x - ps.position.x, sc.y - ps.position.y);
            } finally {
                ModFx.relative = false;
            }
        } catch (Throwable th) {
            ModFx.relative = false;
        }
    }

    /** ModPolice.lights (after the hull): a police Resolute's emitters (every stage; the skill only at s5). */
    static void overEnemy(Element e) {
        try {
            St s = POL.get(e);
            if (s == null || e.removed) return;
            Drawable d = e.getDrawableObject();
            if (d != null && d.dimensions != null) s.D = d.dimensions.x;
            draw(e, s, policeS5(e, s), e.position.x, e.position.y, 0, 0);
        } catch (Throwable th) {
            // visuals never break the frame
        }
    }

    // ================================================================== emulator switch corsair_resolute
    // Values (comma list): "force" = rules on the flown hull at s5 ("s4" = stage 4); "log" = one line a second;
    // "god" = the hull never drops under 30%; "pol" = the next enemies within 2500 become police Resolute s5 (once each).
    private static long logNext, polHitNext;
    private static String tvCache;
    private static long tvAt;

    /** corsair_resolute, read at most once a second (never present on a phone). */
    private static String tv() {
        long now = System.currentTimeMillis();
        if (now - tvAt > 1000) { tvAt = now; tvCache = ModDev.testValue("corsair_resolute"); }
        return tvCache;
    }

    /** Test switch "big": the emitters drawn at the Resolute's size on whatever hull the emulator flies. */
    private static float testD(float d) {
        String tv = tv();
        return tv != null && tv.contains("big") ? Math.max(d, 460f) : d;
    }
    private static String testSeen;

    private static void test(PlayerShip ps) {
        String tv = tv();
        if (tv == null || ps == null) return;
        if (tv.contains("god") && ps.life < ps.maxLife * 0.3f) ps.life = ps.maxLife * 0.3f;
        if (tv.contains("pol")) {
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Ennemis) || !alive(e) || POL.containsKey(e) || Mod.isDrone(e)) continue;
                if (e.position.distance(ps.position) > 2500) continue;
                St s = new St(true);
                s.forceS5 = true;
                POL.put(e, s);
                log("test police resolute " + e.getClass().getSimpleName());
            }
        }
        long now = System.currentTimeMillis();
        if (tv.contains("polhit") && now >= polHitNext) {   // the player lands a hull hit on each police Resolute once a second
            polHitNext = now + 1000;
            Object[] ks;
            synchronized (POL) { ks = POL.keySet().toArray(); }
            for (Object o : ks) {
                Element e = (Element) o;
                if (alive(e) && e.position.distance(ps.position) < 3000) {
                    float before = e.life;
                    e.applyDamage(e.maxLife * 0.04f, ps, null);
                    log("test polhit asked=" + Math.round(e.maxLife * 0.04f) + " took=" + Math.round(before - e.life) + " phase=" + POL.get(e).phase);
                }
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
        StringBuilder sb = new StringBuilder("resolute p stage=").append(playerStage(ps)).append(" phase=").append(P.phase)
            .append(" left=").append(P.left).append(" soaked=").append(Math.round(P.soaked)).append(" mult=").append(P.mult)
            .append(" shots=").append(P.logShots).append(" hitters=").append(P.hitters.size())
            .append(" hull=").append(ps == null ? 0 : Math.round(ps.life)).append("/").append(ps == null ? 0 : Math.round(ps.maxLife))
            .append(" shield=").append(ps == null || ps.shield == null ? 0 : Math.round(ps.shield.currentValue));
        P.logShots = 0;
        synchronized (POL) {
            for (Map.Entry<Element, St> en : POL.entrySet()) {
                St s = en.getValue();
                sb.append(" | pol phase=").append(s.phase).append(" soaked=").append(Math.round(s.soaked)).append(" mult=").append(s.mult)
                    .append(" dealt=").append(Math.round(s.dealt)).append(" shots=").append(s.logShots)
                    .append(" life=").append(Math.round(en.getKey().life)).append("/").append(Math.round(en.getKey().maxLife));
                s.logShots = 0;
            }
        }
        android.util.Log.i("CorsairMod", sb.toString());
    }

    private static int logs, errLogs, noTgtLogs;

    private static void log(String s) {
        if (logs++ < 300) android.util.Log.i("CorsairMod", "resolute " + s);
    }
}
