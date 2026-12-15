package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v67 Kre'tari dimension shift (owner picks 2026-12-02: follow-ups "Round 2" r2dimension q1 A, q2 A, q3 A, q4 A + note
 * (15 s), q5 B, q7 C, q8 A; spec space-corsair/proposals/ability-picks/specs/kretari-dimension.md).
 * - Every Kre'tari ship: the player's Kre'tari hulls (ModShips faction "Kre'tari Brood") and Kre'tari NPC ships. Police and
 *   CCEF are left out (asked on a card 2026-12-07). The Brood-Mother uses it only as its enrage (below).
 * - Energy fills on its own in FILL_S (40 s); each hit this ship lands adds HIT_ADD (1%). It does not fill while shifted.
 * - Starts automatically when full and in combat (fired, landed a hit or was hit in the last COMBAT_S).
 * - Lasts DUR_S (15 s); every CUT_PCT (5%) of own max hull lost takes CUT_S (1 s) off; at 0 s the ship drops out.
 * - While shifted: still visible, after-images while moving, speed +35% (the snare multiplier, only while no slow runs),
 *   shield regen +75%, damage dealt +30%, damage taken -35%.
 * - Brood-Mother: at 50% hull it shifts for good (no timer, damage never knocks it out); speed +35% and damage taken -35%
 *   only (owner 2026-12-02 22:42: no damage bonus, shield-regen bonus not given); its regeneration runs at half
 *   (ModKretari). Its 30% mirror-swarm enrage stays.
 * - Look (code-made, owner card on the colour 2026-12-07): the hull is redrawn inverted and tinted, a rift ring
 *   (Gemini fx_kretari_rift_ring, effects pack; fx_shock fallback) turns under it, tinted after-images trail it.
 * - Co-op: the guest runs its own shift; it reports it to the host (ModLan MSG_DIM) for its +30% on the host, and the host
 *   reports the guest's landed hits back (+1% each).
 * Numbers are ModTune keys (dimension.*). Emulator switch corsair_dimension (log, force, full, god, near, brood).
 */
public final class ModDimension {
    private ModDimension() {}

    static final float FILL_S = 40f, HIT_ADD = 0.01f, DUR_S = 15f, CUT_PCT = 0.05f, CUT_S = 1f, COMBAT_S = 3.5f;
    static final float SPEED = 0.35f, SHIELD = 0.75f, DMG = 0.30f, TAKEN = 0.35f, BROOD_AT = 0.5f, BROOD_REGEN = 0.5f;

    static float fillS() { return ModTune.f("dimension.fill_s", FILL_S, 1f, 600f); }
    static float hitAdd() { return ModTune.f("dimension.hit_add", HIT_ADD, 0f, 1f); }
    static long durMs() { return (long) (1000f * ModTune.f("dimension.dur_s", DUR_S, 1f, 120f)); }
    static float cutPct() { return ModTune.f("dimension.cut_pct", CUT_PCT, 0.005f, 1f); }
    static long cutMs() { return (long) (1000f * ModTune.f("dimension.cut_s", CUT_S, 0f, 60f)); }
    static long combatMs() { return (long) (1000f * ModTune.f("dimension.combat_s", COMBAT_S, 0.5f, 20f)); }
    static float speed() { return ModTune.f("dimension.speed", SPEED, 0f, 3f); }
    static float shield() { return ModTune.f("dimension.shield_regen", SHIELD, 0f, 5f); }
    static float dmg() { return ModTune.f("dimension.dmg", DMG, 0f, 3f); }
    static float taken() { return ModTune.f("dimension.taken", TAKEN, 0f, 0.95f); }
    static float broodAt() { return ModTune.f("dimension.brood_at", BROOD_AT, 0f, 1f); }
    static float broodRegen() { return ModTune.f("dimension.brood_regen", BROOD_REGEN, 0f, 1f); }

    /** Shifted look (owner card 2026-12-07; preview space-corsair/v67-dimension/dimension_shift_preview.png): A = deep violet, inverted. */
    static final float R = 0.62f, G = 0.32f, B = 1.0f;
    static final boolean INVERT = true;

    /** Hull info line, EN + ES (i18n/gpt/v67_dimension_es.json). */
    static String skillText() {
        return ModLang.tr("<b>Dimension shift</b> (Kre'tari): energy fills in 40 s, and each hit you land adds 1%. When it is full in combat you slip into another dimension for 15 s: +35% speed, +75% shield regeneration, +30% damage, 35% less damage taken. Every 5% of your hull lost takes 1 s off.");
    }

    // ------------------------------------------------------------------ pure rules (JVM test VDIM)
    /** Energy after j ms of passive fill plus hits (each adds add), capped at 1. */
    static float fill(float energy, long j, float fillS, int hits, float add) {
        float e = energy + (fillS <= 0 ? 1f : j / (fillS * 1000f)) + hits * add;
        return Math.max(0f, Math.min(1f, e));
    }

    /** Hull lost while shifted: {time left, unspent hull loss} after a hit of lost hull (every cut of max hull = cutMs off). */
    static long[] cut(long left, float acc, float lost, float max, float cutPct, long cutMs) {
        acc += Math.max(0f, lost);
        float step = cutPct * max;
        long n = step > 0 ? (long) Math.floor(acc / step + 1e-4f) : 0;   // epsilon: an exact 5% still counts
        if (n > 0) acc = Math.max(0f, acc - n * step);
        return new long[] {Math.max(0, left - n * cutMs), Float.floatToIntBits(acc)};
    }

    /** Ready to shift: full energy and in combat, not shifted. */
    static boolean ready(float energy, boolean inCombat, boolean on) {
        return !on && energy >= 1f && inCombat;
    }

    /** The Brood-Mother's enrage: at or below the threshold share of its hull. */
    static boolean broodEnrage(float life, float max, float at) {
        return max > 0 && life > 0 && life <= at * max;
    }

    // ------------------------------------------------------------------ state
    static final class St {
        boolean npc, brood;
        float energy;
        boolean on, perm;
        long left;                         // ms of shift left (timed shift)
        float lostAcc;                     // hull lost toward the next 1 s cut
        long last = Long.MIN_VALUE / 4;    // clock of the last combat event
        int hits;                          // landed hits since the last tick (energy)
        long lastHit = Long.MIN_VALUE / 4;  // clock of the last counted hit
        float vis;                         // look 0..1 (fades in and out)
        boolean snare;                     // the speed boost is in alterationSnareValue
        float snareSet;
        // after-images
        final float[] tx = new float[TRAIL_N], ty = new float[TRAIL_N], tr = new float[TRAIL_N];
        int ti, tn;
        long trailAcc;
        // white silhouette of the hull (ModArt.DMASK), looked up per hull texture
        Texture maskSrc;
        String maskName;
        // GPT's shifted hull art (<art>_shifted), looked up per hull texture; "" = none ships
        Texture shiftSrc;
        String shiftName;
        // log counters
        int shifts, drops, hitsLog;
        float takenCut, lostLog;
    }

    static final int TRAIL_N = 5;
    static final long HIT_GAP_MS = 100;
    static final long TRAIL_STEP_MS = 70;

    static final Map<Element, St> state = Collections.synchronizedMap(new WeakHashMap<Element, St>());
    private static final Map<Element, long[]> npcCache = Collections.synchronizedMap(new WeakHashMap<Element, long[]>());
    static volatile long clock;
    /** Projectile whose damage was already cut before the target's shields (ModLive.hit), skipped in hull(). */
    private static Projectile reducedP;
    private static Element reducedT;   // and its target (an ion jump re-uses the projectile on another ship)

    // co-op (ModLan MSG_DIM): guest -> host {1, shifted}; host -> guest {2, total hits its shots landed}
    static volatile boolean guestShift;
    static volatile long guestAt;
    private static int guestHits, guestHitsSent;
    private static long guestHitAt = Long.MIN_VALUE / 4;
    private static long guestSendAt, stateSendAt;
    private static boolean stateSent;
    private static long link = -1;
    private static int inHits, seenHits;

    private static St st(Element e, boolean npc) {
        synchronized (state) { return st0(e, npc); }
    }

    private static St st0(Element e, boolean npc) {
        St s = state.get(e);
        if (s == null) {
            s = new St();
            s.npc = npc;
            s.brood = ModKretari.isBroodMother(e);
            state.put(e, s);
        }
        return s;
    }

    static boolean inCombat(St s) {
        return clock - s.last <= combatMs();
    }

    /** The local player flies a Kre'tari hull. */
    static boolean playerKre(Element e) {
        return e instanceof PlayerShip && e == ObjectRegistry.INSTANCE.playerShip && "kretari".equals(ModShips.factionKey((PlayerShip) e));
    }

    /** Kre'tari NPC ships and the Brood-Mother; never police, police titans, CCEF, drones or the co-op stand-in. */
    static boolean npcKre(Element e) {
        if (e == null || e.isPlayer || e instanceof Projectile || e.isParticule || Mod.isDrone(e) || ModLan.isProxy(e)) return false;
        long now = System.currentTimeMillis();
        long[] c = npcCache.get(e);
        if (c != null && now - c[1] < 3000) return c[0] != 0;   // pooled respawns change faction: looked at again every 3 s
        boolean r = false;
        try {
            ModCapitals.Cap cap = ModCapitals.cap(e);
            if (cap != null) r = !cap.police && cap.f != null && "kretari".equals(cap.f.key);
            else if (e instanceof Ennemis && !ModPolice.isPolice(e) && !ModCcef.isCcef(e)) r = "kretari".equals(ModV34.factionOf(e));
        } catch (Throwable t) {
            r = false;
        }
        npcCache.put(e, new long[] {r ? 1 : 0, now});
        return r;
    }

    static boolean isKre(Element e) {
        if (e == null || e.removed) return false;
        if (e instanceof PlayerShip) return playerKre(e);
        return npcKre(e);
    }

    /** True while this ship is shifted (any rule set). */
    static boolean shifted(Element e) {
        if (e == null) return false;
        if (ModLan.isProxy(e)) return guestShift && System.currentTimeMillis() - guestAt < 5000;
        St s = state.get(e);
        return s != null && s.on && isKre(e);
    }

    private static void touch(Element e) {
        if (e == null || ModLan.isProxy(e) || !isKre(e)) return;
        st(e, !(e instanceof PlayerShip)).last = clock;
    }

    // ------------------------------------------------------------------ hooks: damage
    /**
     * ModLive.hit, right after the Reaver ramp: a shifted shooter deals +30% (never the Brood-Mother); a shifted NPC target
     * takes 35% less before its shields (the player is cut in playerTaken); a landed hit adds 1% energy.
     */
    static float hitIn(Element target, float dmg, Projectile p) {
        try {
            if (p == null || target == null || dmg <= 0) return dmg;
            reducedP = null;
            reducedT = null;
            Element s = p.sender;
            float out = dmg;
            boolean ship = target instanceof Ennemis || target instanceof CivilShip || target instanceof PlayerShip || ModLan.isProxy(target);
            if (s != null && s != target && ship) {
                if (ModLan.isProxy(s)) {
                    if (shifted(s)) out *= 1f + dmg();
                    guestHit();   // host: the guest's own energy, sent back to it
                } else if (isKre(s)) {
                    St ss = st(s, !(s instanceof PlayerShip));
                    ss.last = clock;
                    if (clock - ss.lastHit >= HIT_GAP_MS) { ss.hits++; ss.lastHit = clock; }   // beams hit every frame: at most one count per 100 ms
                    if (ss.on && !ss.brood) out *= 1f + dmg();
                }
            }
            if (!target.isPlayer && !ModLan.isProxy(target) && isKre(target)) {
                St ts = st(target, true);
                ts.last = clock;
                if (ts.on) {
                    float cut = out * taken();
                    ts.takenCut += cut;
                    out -= cut;
                    reducedP = p;
                    reducedT = target;
                }
            }
            return out;
        } catch (Throwable t) {
            return dmg;
        }
    }

    /** ModResolute.playerDamage, first (PlayerShip.applyDamage, every damage path, before the shield): 35% less while shifted. */
    static float playerTaken(PlayerShip ps, float amount) {
        try {
            if (ps == null || amount <= 0 || !playerKre(ps)) return amount;
            St s = st(ps, false);
            s.last = clock;
            if (!s.on) return amount;
            float cut = amount * taken();
            s.takenCut += cut;
            return amount - cut;
        } catch (Throwable t) {
            return amount;
        }
    }

    /**
     * ModResolute.enemyDamage, first (Element.applyDamage, every element; for the player after its shield): hull damage.
     * NPCs hit by anything but a projectile already cut in hitIn take 35% less here; the hull lost shortens a timed shift.
     */
    static float hull(Element e, float f, Projectile p) {
        try {
            Projectile rp = reducedT == e ? reducedP : null;
            if (reducedT == e) { reducedP = null; reducedT = null; }   // one use: a stale reference never skips a later cut
            if (e == null || f <= 0 || ModLan.isProxy(e)) return f;
            St s = state.get(e);
            if (s == null || !isKre(e)) return f;
            s.last = clock;
            if (testGod && e.isPlayer && e.life - f < 0.1f * e.maxLife) f = Math.max(0f, e.life - 0.1f * e.maxLife);   // emulator switch only
            if (!s.on) return f;
            float out = f;
            if (!e.isPlayer) {
                if (p == null || p != rp) {
                    float cut = f * taken();
                    s.takenCut += cut;
                    out = f - cut;
                }
            }
            if (!s.perm) lose(e, s, Math.min(out, Math.max(0f, e.life)));
            return out;
        } catch (Throwable t) {
            return f;
        }
    }

    private static void lose(Element e, St s, float lost) {
        if (lost <= 0 || e.maxLife <= 0) return;
        s.lostLog += lost;
        long[] r = cut(s.left, s.lostAcc, lost, e.maxLife, cutPct(), cutMs());
        s.left = r[0];
        s.lostAcc = Float.intBitsToFloat((int) r[1]);
    }

    /** ModShield.rate (player and stock-shield ships) and ModV34 big-enemy shields: regen x1.75 while shifted (not the Brood-Mother). */
    static float shieldMult(Element holder) {
        try {
            if (holder == null) return 1f;
            if (holder == ObjectRegistry.INSTANCE.playerShip || !holder.isPlayer) {
                St s = state.get(holder);
                if (s != null && s.on && !s.brood && isKre(holder)) return 1f + shield();
            }
        } catch (Throwable t) {
            // stock regen
        }
        return 1f;
    }

    /** ModKretari.tick: the shifted Brood-Mother regenerates at half efficiency. */
    static float regenMult(Element g) {
        St s = g == null ? null : state.get(g);
        return s != null && s.on && s.brood ? broodRegen() : 1f;
    }

    // ------------------------------------------------------------------ hooks: combat state
    /** ModPolice.factionGuns (Level.commitChanges): a Kre'tari ship that fires is in combat. */
    static void fired(List<?> toAdd) {
        try {
            if (toAdd == null) return;
            for (int i = 0; i < toAdd.size(); i++) {
                Object o = toAdd.get(i);
                if (o instanceof Projectile) touch(((Projectile) o).sender);
            }
        } catch (Throwable t) {
            // a shot still flies
        }
    }

    /** ModWreck.onDestroyed: a destroyed ship's shift ends; the respawned player starts empty. */
    static void died(Element e) {
        try {
            St s = state.get(e);
            if (s == null) return;
            end(e, s, false);
            s.energy = 0;
            s.last = Long.MIN_VALUE / 4;
            s.vis = 0;
            s.tn = 0;
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModLan guest: the host's game hit this ship. */
    static void wasHit(PlayerShip ps) {
        try {
            if (playerKre(ps)) st(ps, false).last = clock;
        } catch (Throwable t) {
            // cosmetic
        }
    }

    private static synchronized void guestHit() {
        if (link >= 0 && clock - guestHitAt >= HIT_GAP_MS) { guestHits++; guestHitAt = clock; }
    }

    /** MSG_DIM is reliable and ordered. Apply a restart here, even if the next total arrives before the game tick. */
    static synchronized void lanIn(long gen, boolean host, boolean on, int v) {
        if (gen != link || link < 0) return;
        if (host) { guestShift = on; guestAt = System.currentTimeMillis(); }
        else if (v >= 0) {
            if (v < inHits) seenHits = 0;
            inHits = v;
        }
    }

    static synchronized void lanReset(long gen) {
        link = gen;
        guestShift = stateSent = false;
        guestAt = guestSendAt = stateSendAt = 0;
        guestHitAt = Long.MIN_VALUE / 4;
        guestHits = inHits = seenHits = 0;
        guestHitsSent = -1;   // send an explicit zero before any positive total, even after a reset between ticks
    }

    static synchronized void creditHits(St s) {
        int delta = inHits - seenHits;
        seenHits = inHits;
        if (delta > 0 && s != null) { s.hits += delta; s.hitsLog += delta; s.last = clock; }
    }

    // ------------------------------------------------------------------ per frame
    private static final Element[] keys = new Element[0];
    private static long logNext;
    private static String tv;

    /** Per frame from Mod.tick (game thread). */
    static void tick(PlayerShip ps, long j) {
        if (j <= 0) return;
        if (j > 250) j = 250;
        clock += j;
        try {
            if (ps != null && !ps.removed && playerKre(ps)) st(ps, false);
            lan(ps);
            Element[] es;
            synchronized (state) { es = state.keySet().toArray(keys); }
            for (Element e : es) {
                St s = e == null ? null : state.get(e);
                if (s == null) continue;
                boolean gone = e.removed || e.life <= 0 || (e instanceof PlayerShip && e != ps);
                if (gone || !isKre(e)) {
                    end(e, s, false);
                    if (gone) { s.vis = 0; s.tn = 0; }
                    continue;
                }
                step(e, s, j);
                s.vis = Math.max(0f, Math.min(1f, s.vis + (s.on ? 3.3f : -2.5f) * j / 1000f));
                trailSample(e, s, j);
            }
            log(ps);
        } catch (Throwable t) {
            // the shift never breaks the frame
        }
    }

    private static void step(Element e, St s, long j) {
        if (s.brood) {   // enrage only: shifts for good at 50% hull
            if (!s.on && broodEnrage(e.life, e.maxLife, broodAt())) start(e, s, true);
        } else if (s.on) {
            s.left -= j;
            if (s.left <= 0) end(e, s, true);
        } else {
            s.energy = fill(s.energy, j, fillS(), s.hits, hitAdd());
            if (testFull) s.energy = 1f;
            if (ready(s.energy, inCombat(s) || (testForce && e instanceof PlayerShip), s.on)) start(e, s, false);
        }
        s.hits = 0;
        speedBoost(e, s);
    }

    private static void start(Element e, St s, boolean perm) {
        s.on = true;
        s.perm = perm;
        s.energy = 0;
        s.left = perm ? Long.MAX_VALUE / 4 : durMs();
        s.lostAcc = 0;
        s.shifts++;
        try {
            Drawable d = e.getDrawableObject();
            float side = d == null ? 200 : Math.max(80, ModLive.sizeOf(d));
            String ring = ModArt.ready("fx_kretari_rift_ring") != null ? "fx_kretari_rift_ring" : "fx_shock";
            ModFx.part(ring, e.position.x, e.position.y, 0, 0, 600, side * 0.6f, side * 2.2f, R, G, B, 0.9f, true, true);
            if (e instanceof PlayerShip || s.brood) {
                Mod.floatText(e, ModLang.tr("DIMENSION SHIFT"), R, G, B);
                ModSound.play("warp_in", 0.5f, 0.75f, 400);
            }
        } catch (Throwable t) {
            // cosmetic
        }
    }

    private static void end(Element e, St s, boolean timedOut) {
        if (!s.on) { speedBoost(e, s); return; }
        s.on = false;
        s.perm = false;
        s.left = 0;
        if (timedOut) s.drops++;
        speedBoost(e, s);
        try {
            if (timedOut && !e.removed && e.life > 0) {
                Drawable d = e.getDrawableObject();
                float side = d == null ? 200 : Math.max(80, ModLive.sizeOf(d));
                String ring = ModArt.ready("fx_kretari_rift_ring") != null ? "fx_kretari_rift_ring" : "fx_shock";
                ModFx.part(ring, e.position.x, e.position.y, 0, 0, 450, side * 1.8f, side * 0.5f, R, G, B, 0.7f, true, true);
                if (e instanceof PlayerShip) ModSound.play("warp_in", 0.4f, 1.35f, 400);
            }
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /**
     * Speed +35% through the snare multiplier (thrust x value; ships' top speed follows it). Only while no slow runs: a slow
     * (stock snare, tether) owns the value until it runs out, then the boost comes back.
     */
    private static void speedBoost(Element e, St s) {
        boolean want = s.on && !e.removed && e.life > 0;
        if (e.alterationSnareDuree > 0) { s.snare = false; return; }   // a slow is running: it resets the value itself
        if (want) {
            float v = 1f + speed();
            if (!s.snare || e.alterationSnareValue != s.snareSet) {
                e.alterationSnareValue = v;
                s.snareSet = v;
                s.snare = true;
            }
        } else if (s.snare) {
            if (e.alterationSnareValue == s.snareSet) e.alterationSnareValue = 1f;
            s.snare = false;
        }
    }

    /** Co-op bookkeeping each frame: the guest reports its shift and gains energy from the hits the host says it landed. */
    private static synchronized void lan(PlayerShip ps) {
        if (!ModLan.connected || link < 0) return;
        long now = System.currentTimeMillis();
        if (ModLan.role == ModLan.GUEST) {
            St s = ps == null ? null : state.get(ps);
            boolean on = s != null && s.on && playerKre(ps);
            if (on != stateSent || now - stateSendAt >= 2000) {
                stateSendAt = now;
                stateSent = on;
                ModLan.sendDim(1, on, 0);
            }
            creditHits(s);
        } else if (ModLan.role == ModLan.HOST && guestHits != guestHitsSent && now - guestSendAt >= 200) {
            if (guestHitsSent < 0) {
                ModLan.sendDim(2, false, 0);
                guestHitsSent = 0;
                if (guestHits == 0) return;
            }
            guestSendAt = now;
            guestHitsSent = guestHits;
            ModLan.sendDim(2, false, guestHits);
        }
    }

    // ------------------------------------------------------------------ test switch
    private static boolean testForce, testFull, testGod;

    private static void log(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now < logNext) return;
        logNext = now + 1000;
        tv = ModDev.testValue("corsair_dimension");
        // emulator: "force" = the player shifts when full without combat, "full" = energy always full (player and NPCs),
        // "god" = the player's hull never drops below 10% (hull hook), "near" = Kre'tari NPCs held 900 u above the player and attacking,
        // "brood" = the Brood-Mother held 1100 u above and attacking
        testForce = tv != null && tv.contains("force");
        testFull = tv != null && tv.contains("full");
        testGod = tv != null && tv.contains("god");
        if (tv == null || ps == null) return;
        if (tv.contains("god") && ps.life > 0 && ps.life < 0.2f * ps.maxLife) ps.life = 0.2f * ps.maxLife;
        if (tv.contains("mark")) {   // "mark" = enemies spawned by corsair_spawn within 3000 u fly as Kre'tari ships (by name)
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Ennemis) || e.removed || Mod.isDrone(e) || ModPolice.isPolice(e) || ModCcef.isCcef(e) || e.position.distance(ps.position) > 3000) continue;
                Ennemis en = (Ennemis) e;
                if (en.specificName != null && en.specificName.startsWith("Kre'tari")) continue;
                en.specificName = "Kre'tari Frigate";
                npcCache.remove(e);
            }
        }
        int npc = 0, npcOn = 0;
        Element[] es;
        synchronized (state) { es = state.keySet().toArray(keys); }
        for (Element e : es) {
            St x = e == null ? null : state.get(e);
            if (x == null || !x.npc || e.removed) continue;
            if (x.brood) {
                ModCapitals.Cap c = ModCapitals.cap(e);
                if (tv.contains("brood") && c != null && e instanceof GuardianCivilShip) {
                    c.anchor.setSameAs(ps.position).add(0, 1100);
                    e.position.setSameAs(c.anchor);
                    ((GuardianCivilShip) e).attackPlayerIfItNotTheCaseAlready();
                }
                android.util.Log.i("CorsairMod", "dimension brood life=" + Math.round(e.life) + "/" + Math.round(e.maxLife)
                    + " on=" + x.on + " perm=" + x.perm + " regenMult=" + regenMult(e) + " snare=" + e.alterationSnareValue
                    + " cut=" + Math.round(x.takenCut));
                x.takenCut = 0;
                continue;
            }
            npc++;
            if (x.on) npcOn++;
            if (tv.contains("near") && e instanceof Ennemis && npc <= 3) {
                Ennemis en = (Ennemis) e;
                if (e.position.distance(ps.position) > 1400) e.position.setSameAs(ps.position).add(-600 + 600 * (npc - 1), 900);
                en.attackTarget = ps;
            }
        }
        St s = state.get(ps);
        float sp = (float) Math.sqrt(ps.speed.x * ps.speed.x + ps.speed.y * ps.speed.y);
        android.util.Log.i("CorsairMod", "dimension me=" + playerKre(ps) + " energy=" + (s == null ? 0 : Math.round(100 * s.energy)) + "%"
            + " on=" + (s != null && s.on) + " left=" + (s == null || !s.on ? 0 : s.left) + " combat=" + (s != null && inCombat(s))
            + " snare=" + ps.alterationSnareValue + " speed=" + Math.round(sp * 100) + " shieldMult=" + shieldMult(ps)
            + " life=" + Math.round(ps.life) + "/" + Math.round(ps.maxLife)
            + " cut=" + (s == null ? 0 : Math.round(s.takenCut)) + " lost=" + (s == null ? 0 : Math.round(s.lostLog))
            + " shifts=" + (s == null ? 0 : s.shifts) + " drops=" + (s == null ? 0 : s.drops)
            + " npcKre=" + npc + " npcShifted=" + npcOn + " guestShift=" + guestShift);
        if (s != null) { s.takenCut = 0; s.lostLog = 0; }
    }

    // ------------------------------------------------------------------ look
    private static void trailSample(Element e, St s, long j) {
        float sp = (float) Math.sqrt(e.speed.x * e.speed.x + e.speed.y * e.speed.y);
        boolean on = s.on && sp > 0.6f;   // moving (0.6 = 60 u/s)
        s.trailAcc += j;
        if (s.trailAcc < TRAIL_STEP_MS) return;
        s.trailAcc = 0;
        if (!on) { if (s.tn > 0) s.tn--; return; }   // fades out one image per step
        s.tx[s.ti] = e.position.x;
        s.ty[s.ti] = e.position.y;
        s.tr[s.ti] = e.spin;
        s.ti = (s.ti + 1) % TRAIL_N;
        if (s.tn < TRAIL_N) s.tn++;
    }

    private static float dw(Drawable d) { return d instanceof ModFx.Sprite ? ((ModFx.Sprite) d).w : d.dimensions == null ? 0 : d.dimensions.x; }
    private static float dh(Drawable d) { return d instanceof ModFx.Sprite ? ((ModFx.Sprite) d).h : d.dimensions == null ? 0 : d.dimensions.y; }

    /** Before the hull: rift ring and after-images. */
    private static void drawBelow(Element e, St s, Drawable d) {
        if (s.vis <= 0.01f && s.tn == 0) {
            if (d.myTexture != null && (s.brood || s.energy >= 0.6f)) { mask(s, d.myTexture); shiftArt(s, d.myTexture); }   // decode the silhouette and shifted art before the shift
            return;
        }
        Texture t = d.myTexture;
        float w = dw(d), h = dh(d), side = Math.max(w, h);
        if (t == null || side <= 0) return;
        float u0 = 0, v0 = 0, u1 = 1, v1 = 1;
        if (d instanceof ModFx.Sprite) { ModFx.Sprite sp = (ModFx.Sprite) d; u0 = sp.u0; v0 = sp.v0; u1 = sp.u1; v1 = sp.v1; }
        Texture m = mask(s, t);   // also starts the silhouette's background decode at first sight
        int n = ModVfx.quality() == ModVfx.LOW ? Math.min(3, s.tn) : s.tn;
        for (int k = 1; k <= n; k++) {   // newest first, fading
            int i = ((s.ti - k) % TRAIL_N + TRAIL_N) % TRAIL_N;
            float a = 0.42f * (1f - (k - 1f) / TRAIL_N) * Math.max(0.3f, s.vis);
            if (m == null) ModFx.flatNext = true;
            ModFx.sprTex(m != null ? m : t, s.tx[i], s.ty[i], w, h, s.tr[i], R, G, B, a, true, u0, v0, u1, v1);
        }
        if (s.vis <= 0.01f) return;
        float rs = side * 1.45f, rot = (clock / 60f) % 360;
        if (ModArt.ready("fx_kretari_rift_ring") != null) {
            ModFx.sprR("fx_kretari_rift_ring", e.position.x, e.position.y, rs, rs, rot, R, G, B, 0.55f * s.vis, true);
        } else {
            ModFx.spr("fx_shock", e.position.x, e.position.y, rs, rs, rot, R, G, B, 0.35f * s.vis, true);
            ModFx.spr("fx_glow", e.position.x, e.position.y, rs * 1.1f, rs * 1.1f, 0, R, G, B, 0.18f * s.vis, true);
        }
    }

    /** The hull's white silhouette once it is on the GPU, else null (its decode is requested; never stalls a frame). */
    private static Texture mask(St s, Texture t) {
        if (s.maskSrc != t) {
            s.maskSrc = t;
            s.maskName = ModArt.maskName(t);
        }
        return s.maskName == null ? null : ModArt.ready(s.maskName);
    }

    /**
     * GPT's shifted hull (#21, owner Keep 2026-12-08): <art>_shifted for the drawn hull art (animation frames _anim_NN use
     * the hull's), once it is on the GPU; else null (decode requested). Ships in the asset packs; without them the
     * procedural look stays.
     */
    private static Texture shiftArt(St s, Texture t) {
        if (s.shiftSrc != t) {
            s.shiftSrc = t;
            String a = ModArt.artOf(t);
            if (a == null) a = ModArt.nameOf(t);
            s.shiftName = a == null ? "" : a.replaceFirst("_anim_\\d+$", "") + "_shifted";
            if (s.shiftName.length() > 0 && !ModV35.art(s.shiftName)) s.shiftName = "";
        }
        return s.shiftName.length() == 0 ? null : ModArt.ready(s.shiftName);
    }

    /**
     * After the hull, on its white silhouette: inverted, then darkened toward the tint (dst x lerp(1, tint, k)), then a
     * faint tinted glow. Until the silhouette is uploaded (or if it cannot be made): darkened and glowing only.
     */
    private static void drawShifted(St s, Drawable d, float x, float y, float spin) {
        if (s.vis <= 0.01f) return;
        Texture t = d.myTexture;
        float w = dw(d), h = dh(d);
        if (t == null || w <= 0 || h <= 0) return;
        float u0 = 0, v0 = 0, u1 = 1, v1 = 1;
        if (d instanceof ModFx.Sprite) { ModFx.Sprite sp = (ModFx.Sprite) d; u0 = sp.u0; v0 = sp.v0; u1 = sp.u1; v1 = sp.v1; }
        float k = s.vis;
        float pulse = 0.5f + 0.5f * (float) Math.sin(clock / 260.0);
        Texture m = mask(s, t);
        if (m == null) {
            ModFx.sprTex(t, x, y, w, h, spin, 0, 0, 0, 0.45f * k, false, u0, v0, u1, v1);   // plain alpha blend: shape-exact
            ModFx.flatNext = true;
            ModFx.sprTex(t, x, y, w, h, spin, R, G, B, (0.2f + 0.1f * pulse) * k, true, u0, v0, u1, v1);
            Texture sa = shiftArt(s, t);
            if (sa != null) ModFx.sprTex(sa, x, y, w, h, spin, 1f, 1f, 1f, k, false, 0, 0, 1, 1);
            return;
        }
        if (INVERT) {
            ModFx.blendNext = ModFx.INVERT;
            ModFx.sprTex(m, x, y, w, h, spin, 0.9f * k, 0.9f * k, 0.9f * k, 1f, false, u0, v0, u1, v1);
        }
        ModFx.blendNext = ModFx.DARKEN;
        ModFx.sprTex(m, x, y, w, h, spin, (1f - R) * k, (1f - G) * k, (1f - B) * k, 1f, false, u0, v0, u1, v1);
        ModFx.sprTex(m, x, y, w, h, spin, R, G, B, (0.12f + 0.1f * pulse) * k, true, u0, v0, u1, v1);
        Texture sa = shiftArt(s, t);   // GPT shifted hull over the procedural look (which still shows where outlines differ)
        if (sa != null) ModFx.sprTex(sa, x, y, w, h, spin, 1f, 1f, 1f, k, false, 0, 0, 1, 1);
    }

    /** ModCaps.drawUnder: the player's ring and after-images. */
    static void drawUnder(PlayerShip ps) {
        try {
            St s = state.get(ps);
            if (s == null || !playerKre(ps)) return;
            Drawable d = ps.getDrawableObject();
            if (d != null) drawBelow(ps, s, d);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModCaps.drawOver, right after the hull: the shifted hull (camera-relative, like the hull itself). */
    static void drawOver(PlayerShip ps, Drawable d) {
        try {
            St s = state.get(ps);
            if (s == null || d == null || !playerKre(ps)) return;
            fr.testudo.spacecorsair.engine.Vector2 c = fr.testudo.spacecorsair.engine.GameRenderer.screenCenter;
            try {
                ModFx.relative = true;
                drawShifted(s, d, c.x, c.y, ps.spin);
            } finally {
                ModFx.relative = false;
            }
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain, before the hull: registers Kre'tari NPCs (passive energy from first sight), their ring and after-images. */
    static void under(Element e) {
        try {
            if (e instanceof PlayerShip || !npcKre(e)) return;
            St s = st(e, true);
            Drawable d = e.getDrawableObject();
            if (d != null) drawBelow(e, s, d);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain, after the hull: a shifted NPC's hull. */
    static void over(Element e) {
        try {
            St s = state.get(e);
            if (s == null || !s.npc) return;
            Drawable d = e.getDrawableObject();
            if (d != null) drawShifted(s, d, e.position.x, e.position.y, e.spin);
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }
}
