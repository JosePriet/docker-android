package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Reaver blood drain (owner picks 2026-12-02, spec space-corsair/proposals/ability-picks/specs/reaver-blood.md; owner cards
 * 2026-12-03: stock hull steals like s1, Furnace Nova counts, enemy = Reaver ships and the Reaver flagship (not police or
 * CCEF), co-op guest gets all of it).
 * - Passive on the 7 Reaver hulls (ModShips faction "Crimson Reavers"). Pillager's Due keeps its self-repair, the Throne
 *   its Furnace Nova (both unchanged, this runs on top).
 * - In combat = fired, landed a hit or was hit in the last COMBAT_MS. Leaving combat resets the ramp.
 * - Ramp over RAMP_MS of nonstop combat: hull drain 2 -> 4% of max hull per second, damage bonus +5 -> +25%. The drain
 *   never takes the hull below FLOOR (35%).
 * - Lifesteal by refit stage (stock and s1 15%, s2-s5 20/25/30/35%) of hull and shield damage dealt, healing at most
 *   HEAL_CAP (5%) of own max hull per second.
 * - Enemy Reaver ships: lifesteal, heal cap and damage ramp at ENEMY (33%); their drain stays full.
 * - Look: aura (calm -> build -> violent, settles to a steady peak SETTLE_MS after the ramp maxes), no screen shake.
 *   Battleships and the titan also get glowing veins and red mist + armour chips flowing from the hit target to the hull.
 * - Plate stripping (visual): a target hit by any Reaver sheds outer plates on the hit side at 75 / 50 / 25% hull, once per
 *   band, when the last hit in STRIP_MS came from a Reaver; bigger ships shed more; destroyers+ also get a ModScars mark.
 * Numbers are ModTune keys (reaver.*). Emulator switch corsair_reaver logs one line a second.
 */
public final class ModReaver {
    private ModReaver() {}

    static final long COMBAT_MS = 3500, RAMP_MS = 10000, SETTLE_MS = 3500, STRIP_MS = 1500;
    static final float DRAIN_LO = 0.02f, DRAIN_HI = 0.04f, BONUS_LO = 0.05f, BONUS_HI = 0.25f, FLOOR = 0.35f, HEAL_CAP = 0.05f, ENEMY = 0.33f;
    static final float[] STEAL = {0.15f, 0.20f, 0.25f, 0.30f, 0.35f};

    static long combatMs() { return (long) (1000f * ModTune.f("reaver.combat_s", COMBAT_MS / 1000f, 0.5f, 20f)); }
    static long rampMs() { return (long) (1000f * ModTune.f("reaver.ramp_s", RAMP_MS / 1000f, 0.5f, 120f)); }
    static float drainLo() { return ModTune.f("reaver.drain_lo", DRAIN_LO, 0f, 0.2f); }
    static float drainHi() { return ModTune.f("reaver.drain_hi", DRAIN_HI, 0f, 0.2f); }
    static float bonusLo() { return ModTune.f("reaver.bonus_lo", BONUS_LO, 0f, 2f); }
    static float bonusHi() { return ModTune.f("reaver.bonus_hi", BONUS_HI, 0f, 2f); }
    static float floor() { return ModTune.f("reaver.floor", FLOOR, 0f, 1f); }
    static float healCap() { return ModTune.f("reaver.heal_cap", HEAL_CAP, 0f, 1f); }
    static float enemyMult() { return ModTune.f("reaver.enemy_mult", ENEMY, 0f, 1f); }
    static float steal(int stage) {
        int s = Math.max(1, Math.min(5, stage));
        return ModTune.f("reaver.steal_s" + s, STEAL[s - 1], 0f, 1f);
    }

    /** Hull info line (owner 2026-12-03), EN + ES (i18n/gpt/v63_reaver_es.json). */
    static String skillText() {
        return ModLang.tr("<b>Blood drain</b> (Reaver passive): in combat the hull bleeds 2% a second, rising to 4% over 10 s (never below 35%), and damage rises from +5% to +25% with it. Lifesteal heals 15 / 20 / 25 / 30 / 35% of the damage you deal (by refit stage), at most 5% of the hull a second. 3.5 s out of combat resets it.");
    }

    // ------------------------------------------------------------------ pure rules (JVM test VREAV)
    /** Ramp 0..1 after ms of nonstop combat. */
    static float ramp(long combat, long rampMs) {
        return rampMs <= 0 ? 1f : Math.max(0f, Math.min(1f, combat / (float) rampMs));
    }

    static float lerp(float a, float b, float t) { return a + (b - a) * t; }

    /** Hull drained over j ms: pct of max per second, never below floor x max. */
    static float drainStep(float life, float max, float pct, float floor, long j) {
        float room = life - floor * max;
        if (room <= 0 || j <= 0) return 0f;
        return Math.min(room, max * pct * j / 1000f);
    }

    /** Heal for one hit: dealt x steal, limited by the heal budget and the missing hull. */
    static float healFor(float dealt, float steal, float budget, float life, float max) {
        if (dealt <= 0 || steal <= 0) return 0f;
        return Math.max(0f, Math.min(Math.min(dealt * steal, budget), max - life));
    }

    /** Heal budget after j ms: refills cap x max per second, holds at most one second's worth. */
    static float refill(float budget, float cap, float max, long j) {
        float full = cap * max;
        return Math.min(full, budget + full * j / 1000f);
    }

    /** Hull band: 0 above 75%, 1 below 75, 2 below 50, 3 below 25. */
    static int band(float hp) {
        return hp < 0.25f ? 3 : hp < 0.5f ? 2 : hp < 0.75f ? 1 : 0;
    }

    /** Plate pieces per band crossing by size class (frigate .. battleship+). */
    static final int[] PIECES = {2, 3, 4, 6};

    // ------------------------------------------------------------------ state
    static final class St {
        boolean npc;
        long last = Long.MIN_VALUE / 4;   // clock of the last combat event
        long combat;                      // ms of nonstop combat
        long maxedAt = -1;                // clock when the ramp hit 1
        float budget = -1;                // heal budget (hull points), -1 = not set yet
        float vis;                        // aura visibility 0..1 (fades in and out of combat)
        long nextMist;
        float healAcc, drainAcc, dealtAcc;
        int hits;
    }

    /** A target's plate stripping: bands done, last Reaver hit (clock, hull-local point as a fraction of the hull canvas). */
    static final class Strip {
        int done;
        long at = Long.MIN_VALUE / 4;
        float u, v;
        int shed;
    }

    static final Map<Element, St> state = Collections.synchronizedMap(new WeakHashMap<Element, St>());
    private static final Map<Element, Strip> strips = Collections.synchronizedMap(new WeakHashMap<Element, Strip>());
    private static final Map<Element, long[]> npcCache = Collections.synchronizedMap(new WeakHashMap<Element, long[]>());
    static long clock;

    // co-op (ModLan MSG_REAVER): host <- guest {reaver, damage multiplier}; host -> guest {damage the guest's shots dealt}
    static volatile boolean guestReaver;
    static volatile float guestMult = 1f;
    static volatile long guestAt;
    private static float guestDealt, guestSent;
    private static long guestSendAt;
    static volatile float inDealt = -1;
    private static float seenDealt = -1;
    private static long multSendAt;
    private static float multSent = -1;

    private static St st(Element e, boolean npc) {
        St s = state.get(e);
        if (s == null) { s = new St(); s.npc = npc; state.put(e, s); }
        return s;
    }

    static boolean inCombat(St s) {
        return clock - s.last <= combatMs();
    }

    static float rampOf(St s) {
        return inCombat(s) ? ramp(s.combat, rampMs()) : 0f;
    }

    /** True for a ship that has the blood drain here: the local Reaver player, the co-op guest's Reaver stand-in (host),
     *  Reaver NPCs and the Reaver faction flagship. Police, police titans and CCEF never (owner 2026-12-03). */
    static boolean isReaver(Element e) {
        if (e == null || e.removed) return false;
        if (e instanceof PlayerShip) return e == ObjectRegistry.INSTANCE.playerShip && "reaver".equals(ModShips.factionKey((PlayerShip) e));
        if (ModLan.isProxy(e)) return guestReaver && System.currentTimeMillis() - guestAt < 5000;
        return npcReaver(e);
    }

    static boolean npcReaver(Element e) {
        if (e == null || e.isPlayer || e instanceof Projectile || e.isParticule || Mod.isDrone(e) || ModLan.isProxy(e)) return false;
        long now = System.currentTimeMillis();
        long[] c = npcCache.get(e);
        if (c != null && now - c[1] < 3000) return c[0] != 0;   // pooled respawns change faction: looked at again every 3 s
        boolean r = false;
        try {
            ModCapitals.Cap cap = ModCapitals.cap(e);
            if (cap != null) r = !cap.police && cap.f != null && "reaver".equals(cap.f.key);
            else if (e instanceof Ennemis && !ModPolice.isPolice(e) && !ModCcef.isCcef(e)) r = "reaver".equals(ModV34.factionOf(e));
        } catch (Throwable t) {
            r = false;
        }
        npcCache.put(e, new long[] {r ? 1 : 0, now});
        return r;
    }

    private static int stageOf(Element e) {
        try {
            if (e instanceof PlayerShip) return Math.max(1, ModV35.stage(ModV35.level(ModV35.currentShip())));   // owner 2026-12-03: stock = s1
            if (ModCapitals.cap(e) != null) return 5;
            return Math.max(1, ModV35.enemyStage(e));
        } catch (Throwable t) {
            return 1;
        }
    }

    /** Battleship / titan: full effects (veins, mist, chips); smaller hulls get the aura only. */
    static boolean big(Element e) {
        if (e instanceof PlayerShip) {
            ModShips.Hull h = ModShips.hullFor(((PlayerShip) e).shipSpec);
            return h != null && (h.cls == ModShips.BATTLESHIP || h.cls == ModShips.TITAN || h.cls == ModShips.CAPITAL);
        }
        return ModWreck.sizeClass(e) >= 3;
    }

    private static void touch(Element e, boolean npc) {
        St s = st(e, npc);
        if (!inCombat(s)) { s.combat = 0; s.maxedAt = -1; }   // a new fight starts the ramp over
        s.last = clock;
    }

    // ------------------------------------------------------------------ hooks
    /** ModLive.hit, first: the shooter's ramp bonus on its outgoing damage (projectiles, turrets, missiles, Nova ticks). */
    static float outgoing(Projectile p, float dmg) {
        try {
            if (p == null || dmg <= 0) return dmg;
            Element s = p.sender;
            if (s == null) return dmg;
            if (ModLan.isProxy(s)) {   // host: the co-op guest's own ramp, as it reported it
                if (!isReaver(s)) return dmg;
                return dmg * Math.max(1f, Math.min(1f + bonusHi(), guestMult));
            }
            if (!isReaver(s)) return dmg;
            St st = state.get(s);
            if (st == null) return dmg;
            return dmg * (1f + bonus(st));
        } catch (Throwable t) {
            return dmg;
        }
    }

    /** Current damage bonus of a Reaver (0 out of combat). */
    static float bonus(St s) {
        if (!inCombat(s)) return 0f;
        float b = lerp(bonusLo(), bonusHi(), ramp(s.combat, rampMs()));
        return s.npc ? b * enemyMult() : b;
    }

    /**
     * ModLive.hit, after the shields: pre = damage after every reduction, before the shield layers (overshield, big-enemy
     * shield, wing shields); out = what reaches applyDamage (the target's own shield, then the hull).
     */
    static void onHit(Element target, Projectile p, float pre, float out) {
        try {
            if (p == null || target == null || pre <= 0) return;
            Element s = p.sender;
            boolean sr = isReaver(s);
            if (sr && s != target) {
                fr.testudo.spacecorsair.business.player.Shield sh = target instanceof PlayerShip ? ((PlayerShip) target).shield : null;
                float dealt = Math.max(0, pre - out) + ModGear.shieldLoss(sh, out) + Math.min(Math.max(0, target.life), ModGear.hullLoss(sh, out));   // late shields cut damage: only what was really lost
                dealt(s, target, dealt, p.position);
                stripHit(target, p.position);
            }
            if (isReaver(target) && !ModLan.isProxy(target)) touch(target, !(target instanceof PlayerShip));
        } catch (Throwable t) {
            // never breaks a hit
        }
    }

    /** ModTitan.doomHit: a Furnace Nova slice taken straight off a capped target's hull (owner 2026-12-03: Nova feeds lifesteal). */
    static void slice(Element sender, Element target, float slice) {
        try {
            if (slice > 0 && isReaver(sender) && sender != target) dealt(sender, target, slice, target.position);
        } catch (Throwable t) {
            // cosmetic and heal only
        }
    }

    private static void dealt(Element s, Element target, float dealt, Vector2 at) {
        if (ModLan.isProxy(s)) { guestDealt += dealt; return; }   // host: the guest heals on its own phone
        boolean npc = !(s instanceof PlayerShip);
        touch(s, npc);
        St st = state.get(s);
        st.hits++;
        st.dealtAcc += dealt;
        steal(s, st, dealt, at == null ? target.position.x : at.x, at == null ? target.position.y : at.y, true);
    }

    private static void steal(Element r, St s, float dealt, float hx, float hy, boolean fx) {
        if (r.life <= 0 || r.maxLife <= 0) return;
        float cap = healCap() * (s.npc ? enemyMult() : 1f);
        if (s.budget < 0) s.budget = cap * r.maxLife;
        float pct = steal(stageOf(r)) * (s.npc ? enemyMult() : 1f);
        float h = healFor(dealt, pct, s.budget, r.life, r.maxLife);
        if (h > 0) {
            s.budget -= h;
            heal(r, h);
            s.healAcc += h;
        }
        if (fx && pct > 0 && big(r)) { mist(r, s, hx, hy); ModFactionFx.drain(r, hx, hy); }   // FX batch 2 #6 B: drain tether
    }

    private static void heal(Element e, float h) {
        if (e instanceof PlayerShip) { ((PlayerShip) e).addLife(h); return; }
        e.life = Math.min(e.maxLife, e.life + h);
        bar(e);
    }

    private static void bar(Element e) {
        e.lifeInPourc = e.maxLife > 0 ? 100f * e.life / e.maxLife : 0;
        if (e.lifeBar != null) e.lifeBar.setValue(e.lifeInPourc);
    }

    /** ModPolice.factionGuns (Level.commitChanges): every new shot; a Reaver that fires is in combat. */
    static void fired(List<?> toAdd) {
        try {
            if (toAdd == null) return;
            for (int i = 0; i < toAdd.size(); i++) {
                Object o = toAdd.get(i);
                if (!(o instanceof Projectile)) continue;
                Element s = ((Projectile) o).sender;
                if (s != null && !ModLan.isProxy(s) && isReaver(s)) touch(s, !(s instanceof PlayerShip));
            }
        } catch (Throwable t) {
            // a shot still flies
        }
    }

    /** ModWreck.onDestroyed (every element, every cause): combat ends, the ramp and aura start over. */
    static void died(Element e) {
        try {
            St s = state.get(e);
            if (s == null) return;
            s.last = Long.MIN_VALUE / 4;
            s.combat = 0;
            s.maxedAt = -1;
            s.vis = 0;
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModLan guest: the host's game hit this ship (damage arrives without a projectile hit here). */
    static void wasHit(PlayerShip ps) {
        try {
            if (isReaver(ps)) touch(ps, false);
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** ModLan reader: host receives the guest's state, the guest receives its dealt damage total. */
    static void lanIn(boolean host, boolean reaver, float v) {
        if (Float.isNaN(v) || Float.isInfinite(v)) return;
        if (host) { guestReaver = reaver; guestMult = v; guestAt = System.currentTimeMillis(); }
        else inDealt = v;
    }

    /** A new co-op link: totals start over. */
    static void lanReset() {
        guestDealt = 0; guestSent = 0; inDealt = -1; seenDealt = -1; guestReaver = false; guestMult = 1f; multSent = -1;
    }

    private static final Element[] keys = new Element[0];
    private static boolean testGod;
    private static long logNext;

    /** Per frame from Mod.tick (game thread). */
    static void tick(PlayerShip ps, long j) {
        if (j <= 0) return;
        if (j > 250) j = 250;   // a stalled frame does not drain a whole second at once
        clock += j;
        try {
            if (testGod && ps != null && ps.life > 0 && ps.life < 0.2f * ps.maxLife) ps.life = 0.2f * ps.maxLife;   // emulator switch only
            lan(ps);
            Element[] es;
            synchronized (state) { es = state.keySet().toArray(keys); }
            long cm = combatMs(), rm = rampMs();
            for (Element e : es) {
                St s = state.get(e);
                if (e == null || s == null) continue;
                boolean on = clock - s.last <= cm;
                if (e.removed || e.life <= 0 || (e instanceof PlayerShip && e != ps)) { s.combat = 0; s.maxedAt = -1; s.vis = 0; continue; }
                if (on) {
                    s.combat += j;
                    if (s.maxedAt < 0 && ramp(s.combat, rm) >= 1f) s.maxedAt = clock;
                } else {
                    s.combat = 0;   // owner 2026-12-02: leaving combat resets the ramp
                    s.maxedAt = -1;
                }
                s.vis = Math.max(0f, Math.min(1f, s.vis + (on ? 1.6f : -1.4f) * j / 1000f));
                if (e.maxLife > 0) {
                    float cap = healCap() * (s.npc ? enemyMult() : 1f);
                    s.budget = refill(s.budget < 0 ? cap * e.maxLife : s.budget, cap, e.maxLife, j);
                }
                if (!on || !isReaver(e)) continue;
                float pct = lerp(drainLo(), drainHi(), ramp(s.combat, rm));   // owner r2 q1 B: enemy drain stays full
                float d = drainStep(e.life, e.maxLife, pct, floor(), j);
                if (d > 0) {
                    e.life -= d;
                    if (!(e instanceof PlayerShip)) bar(e);
                    s.drainAcc += d;
                }
            }
            log(ps);
        } catch (Throwable t) {
            // the drain never breaks the frame
        }
    }

    /** Co-op bookkeeping each frame: the guest reports its multiplier and heals from what the host says it dealt. */
    private static void lan(PlayerShip ps) {
        if (!ModLan.connected) { if (seenDealt >= 0 || guestDealt > 0) lanReset(); return; }
        long now = System.currentTimeMillis();
        if (ModLan.role == ModLan.GUEST) {
            St s = ps == null ? null : state.get(ps);
            boolean r = isReaver(ps);
            float m = r && s != null ? 1f + bonus(s) : 1f;
            if (now - multSendAt >= 2000 || (Math.abs(m - multSent) > 0.005f && now - multSendAt >= 250)) {
                multSendAt = now;
                multSent = m;
                ModLan.sendReaver(r, m);
            }
            float in = inDealt;
            if (in >= 0) {
                if (seenDealt < 0 || in < seenDealt) seenDealt = in;   // first value, or the host started over
                float d = in - seenDealt;
                if (d > 0 && ps != null && r) {
                    seenDealt = in;
                    touch(ps, false);
                    St st = state.get(ps);
                    st.hits++;
                    st.dealtAcc += d;
                    steal(ps, st, d, ps.position.x, ps.position.y, false);
                } else seenDealt = in;
            }
        } else if (ModLan.role == ModLan.HOST && guestDealt != guestSent && now - guestSendAt >= 200) {
            guestSendAt = now;
            guestSent = guestDealt;
            ModLan.sendReaver(true, guestDealt);
        }
    }

    private static void log(PlayerShip ps) {
        long now = System.currentTimeMillis();
        if (now < logNext) return;
        String tv = ModDev.testValue("corsair_reaver");
        logNext = now + 1000;
        testGod = tv != null && tv.contains("god");
        if (tv == null || ps == null) return;
        // emulator: "god" = the player's hull never drops below 20% (logged), "near" = the Reaver flagship held 1100 u above,
        // "aggro" = the flagships here attack the player without the capfight hull cut
        for (fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip g : ModCapitals.caps.keySet()) {
            ModCapitals.Cap c = ModCapitals.cap(g);
            if (g.removed || c == null || c.f == null || !"reaver".equals(c.f.key)) continue;
            if (tv.contains("near")) { c.anchor.setSameAs(ps.position).add(0, 1100); g.position.setSameAs(c.anchor); }
            if (tv.contains("aggro")) g.attackPlayerIfItNotTheCaseAlready();
            St gs = state.get(g);
            android.util.Log.i("CorsairMod", "reaver flagship life=" + Math.round(g.life) + "/" + Math.round(g.maxLife)
                + " combat=" + (gs != null && inCombat(gs)) + " ramp=" + (gs == null ? 0 : Math.round(100 * rampOf(gs))) + "%"
                + " drained=" + (gs == null ? 0 : Math.round(gs.drainAcc)) + " healed=" + (gs == null ? 0 : Math.round(gs.healAcc))
                + " plates=" + (strips.get(g) == null ? 0 : strips.get(g).shed));
            if (gs != null) { gs.drainAcc = 0; gs.healAcc = 0; }
        }
        St s = state.get(ps);
        int npc = 0, npcOn = 0;
        Element[] es;
        synchronized (state) { es = state.keySet().toArray(keys); }
        for (Element e : es) {
            St x = e == null ? null : state.get(e);
            if (x == null || !x.npc) continue;
            npc++;
            if (inCombat(x)) npcOn++;
        }
        android.util.Log.i("CorsairMod", "reaver me=" + isReaver(ps) + " stage=" + stageOf(ps) + " big=" + big(ps)
            + " combat=" + (s != null && inCombat(s)) + " ramp=" + (s == null ? 0 : Math.round(100 * rampOf(s))) + "%"
            + " bonus=" + (s == null ? 0 : Math.round(1000 * bonus(s)) / 10f) + "%"
            + " life=" + Math.round(ps.life) + "/" + Math.round(ps.maxLife)
            + " drained=" + (s == null ? 0 : Math.round(s.drainAcc)) + " dealt=" + (s == null ? 0 : Math.round(s.dealtAcc))
            + " healed=" + (s == null ? 0 : Math.round(s.healAcc)) + " hits=" + (s == null ? 0 : s.hits)
            + " npcReavers=" + npc + " npcInCombat=" + npcOn + " plates=" + platesShed);
        if (s != null) { s.drainAcc = 0; s.dealtAcc = 0; s.healAcc = 0; s.hits = 0; }
        platesShed = 0;
    }

    // ------------------------------------------------------------------ plate stripping
    private static final Vector2 tmp = new Vector2(), tmp2 = new Vector2();
    private static int platesShed;

    private static void stripHit(Element target, Vector2 at) {
        if (at == null || !(target instanceof Ennemis || target instanceof CivilShip || target instanceof PlayerShip) || Mod.isDrone(target)) return;
        Drawable d = target.getDrawableObject();
        if (d == null) return;
        float W = ModScars.dimW(d), H = ModScars.dimH(d);
        if (W <= 0 || H <= 0) return;
        Strip s = strips.get(target);
        if (s == null) { s = new Strip(); strips.put(target, s); }
        tmp.set(at.x - target.position.x, at.y - target.position.y).applyRotatation(-Math.toRadians(target.spin));
        s.u = Math.max(-0.5f, Math.min(0.5f, tmp.x / W));
        s.v = Math.max(-0.5f, Math.min(0.5f, tmp.y / H));
        s.at = clock;
    }

    /** Each drawn ship (ModLive.over, ModCaps.drawOver): plates come off when its hull drops into a new band after a Reaver hit. */
    static void strip(Element e, Drawable d) {
        try {
            Strip s = strips.get(e);
            if (s == null || d == null || e.maxLife <= 0 || e.life <= 0) return;
            int b = band(e.life / e.maxLife);
            if (b < s.done) { s.done = b; return; }   // repaired: the plates can come off again
            if (b == s.done || clock - s.at > STRIP_MS) return;
            s.done = b;
            if (ModVfx.quality() == ModVfx.LOW) return;
            shed(e, d, s);
        } catch (Throwable t) {
            // cosmetic
        }
    }

    private static void shed(Element e, Drawable d, Strip s) {
        float W = ModScars.dimW(d), H = ModScars.dimH(d), side = Math.max(W, H);
        int cls = Math.max(0, Math.min(3, ModScars.cls(e)));
        ModFx.local(e.position, e.spin, s.u * W * 0.8f, s.v * H * 0.8f, tmp2);
        float hx = tmp2.x, hy = tmp2.y;
        float ox = hx - e.position.x, oy = hy - e.position.y;
        float ol = (float) Math.sqrt(ox * ox + oy * oy);
        if (ol < 1) { ox = 0; oy = 1; ol = 1; }
        ox /= ol; oy /= ol;
        boolean art = ModArt.lazyTex("fx_hull_plate_1") != null;
        int n = PIECES[cls];
        float size = side * (cls == 0 ? 0.22f : cls == 1 ? 0.16f : cls == 2 ? 0.12f : 0.08f);
        for (int k = 0; k < n; k++) {
            double a = Math.atan2(oy, ox) + (Math.random() - 0.5) * 1.6;
            float sp = side * (0.25f + 0.35f * (float) Math.random());
            float px = hx + (float) (Math.random() - 0.5) * size * 0.6f, py = hy + (float) (Math.random() - 0.5) * size * 0.6f;
            float vx = e.speed.x * 100 + (float) Math.cos(a) * sp, vy = e.speed.y * 100 + (float) Math.sin(a) * sp;
            float sz = size * (0.7f + 0.6f * (float) Math.random());
            if (art) ModScars.debris("fx_hull_plate_" + (1 + (int) (Math.random() * 4)), 1, 1, 0, px, py, sz, 2600, vx, vy);
            else ModScars.debris("debris_sheet", 4, 4, (int) (Math.random() * 16), px, py, sz, 2600, vx, vy);
        }
        ModLive.fx("fx_sparks_sheet", 4, 16, hx, hy, size * 1.2f, 420, 1.0f, 0.7f, 0.4f, true);
        if (cls >= 1) ModScars.plateMark(e, hx, hy);   // the exposed under-plating (the existing hull marks; frigates have none)
        s.shed++;
        platesShed++;
    }

    // ------------------------------------------------------------------ look
    /** Red mist and armour chips stream from the hit point to the Reaver's hull (battleships and the titan). */
    private static void mist(Element r, St s, float hx, float hy) {
        if (clock < s.nextMist || ModVfx.quality() == ModVfx.LOW) return;
        s.nextMist = clock + 140;
        float dx = r.position.x - hx, dy = r.position.y - hy;
        float dist = (float) Math.sqrt(dx * dx + dy * dy);
        if (dist < 1) return;
        Drawable d = r.getDrawableObject();
        float side = d == null ? 300 : Math.max(120, ModLive.sizeOf(d));
        float t = Math.max(0.35f, Math.min(0.9f, dist / 2400f));   // flight time, s
        boolean puff = ModArt.lazyTex("fx_reaver_mist_puff") != null, chip = ModArt.lazyTex("fx_armour_chip_01") != null;
        int n = 2 + (int) (Math.random() * 2);
        for (int k = 0; k < n; k++) {
            float jx = (float) (Math.random() - 0.5) * side * 0.25f, jy = (float) (Math.random() - 0.5) * side * 0.25f;
            float vx = (dx + jx) / t, vy = (dy + jy) / t;
            if (puff) ModFx.part("fx_reaver_mist_puff", hx, hy, vx, vy, t * 1000f, side * 0.05f, side * 0.11f, 0.85f, 0.05f, 0.04f, 0.75f, true, true);
            else ModFx.part("fx_glow", hx, hy, vx, vy, t * 1000f, side * 0.04f, side * 0.08f, 0.9f, 0.08f, 0.05f, 0.7f, true, true);
        }
        if (chip && Math.random() < 0.8) {
            int c = 1 + (int) (Math.random() * 24);
            float vx = dx / t + (float) (Math.random() - 0.5) * 200, vy = dy / t + (float) (Math.random() - 0.5) * 200;
            ModFx.part(c < 10 ? "fx_armour_chip_0" + c : "fx_armour_chip_" + c, hx, hy, vx, vy, t * 1000f, side * 0.035f, side * 0.02f, 1, 1, 1, 1, false, true);
        }
    }

    /** Aura level pieces: calm / build / violent weights for ramp L (each 0..1, sum 1). */
    static float[] weights(float L) {
        float calm = Math.max(0f, 1f - L / 0.5f);
        float violent = Math.max(0f, (L - 0.5f) / 0.5f);
        return new float[] {calm, 1f - calm - violent, violent};
    }

    /** Heartbeat 0..1: a sharp beat then a slow fall; faster as the ramp builds. */
    static float beat(long clock, float L) {
        long per = (long) (1100 - 550 * L);
        float ph = (clock % per) / (float) per;
        return ph < 0.12f ? ph / 0.12f : Math.max(0f, 1f - (ph - 0.12f) / 0.55f);
    }

    /** 1 while the aura is in its violent burst (ramp maxed, first SETTLE_MS), fading to 0 as it settles to the steady peak. */
    static float violence(long clock, long maxedAt, float L) {
        if (maxedAt < 0) return L > 0.66f ? (L - 0.66f) / 0.34f * 0.6f : 0f;   // building toward the peak
        long t = clock - maxedAt;
        if (t <= SETTLE_MS) return 1f;
        return Math.max(0f, 1f - (t - SETTLE_MS) / 800f);   // settles over 0.8 s
    }

    private static final String[] AURA = {"fx_reaver_aura_calm", "fx_reaver_aura_build", "fx_reaver_aura_violent"};

    private static void aura(Element e, St s, float side) {
        if (s.vis <= 0.01f || side <= 0) return;
        float L = rampOf(s);
        if (!inCombat(s)) L = 0;
        float[] w = weights(L);
        float b = beat(clock, L), v = violence(clock, s.maxedAt, L);
        float jit = v > 0 ? (float) (Math.random() - 0.5) * 0.06f * v : 0f;
        float size = side * (1.45f + 0.08f * b + jit);
        float a = s.vis * (0.35f + 0.35f * L) * (0.75f + 0.25f * b) * (v > 0 ? 0.85f + 0.3f * (float) Math.random() * v : 1f);
        float r = lerp(0.9f, 0.75f, L), g = lerp(0.12f, 0.02f, L), bl = lerp(0.1f, 0.03f, L);
        boolean art = ModArt.lazyTex(AURA[0]) != null;
        float x = e.position.x, y = e.position.y;
        if (art) {
            for (int k = 0; k < 3; k++) if (w[k] > 0.02f) ModFx.spr(AURA[k], x, y, size, size, 0, r, g, bl, a * w[k], true);   // flames point up: never rotated
        } else {
            ModFx.spr("fx_glow", x, y, size * 1.1f, size * 1.1f, 0, r, g, bl, a * 0.6f, true);
            ModFx.spr("fx_shock", x, y, size, size, (clock / (40f - 25f * L)) % 360, r, g, bl, a * (0.3f + 0.5f * L), true);
        }
        if (L > 0.4f && ModVfx.quality() != ModVfx.LOW && Math.random() < (big(e) ? 0.35f : 0.15f) * L) {   // blood droplets off the rim
            double ang = Math.random() * Math.PI * 2;
            float rr = size * 0.42f;
            float px = x + (float) Math.cos(ang) * rr, py = y + (float) Math.sin(ang) * rr;
            ModFx.part("fx_glow", px, py, (float) Math.cos(ang) * 60, (float) Math.sin(ang) * 60, 500 + 400 * L, side * 0.03f, side * 0.01f, 0.8f, 0.04f, 0.03f, 0.8f * s.vis, true, false);
        }
    }

    /** Veins: the hull's light mask pulses blood red with the heartbeat (battleships and the titan). */
    private static void veins(Element e, St s, Drawable d, float w) {
        if (s.vis <= 0.01f || d == null || !big(e)) return;
        float L = rampOf(s);
        float b = beat(clock, L);
        float a = s.vis * (0.3f + 0.55f * L) * (0.55f + 0.45f * b);
        String art = ModArt.artOf(d.myTexture);
        if (art != null && ModArt.lazyTex(art + "_glow_l") != null) {
            ModFx.sprR(art + "_glow_l", e.position.x, e.position.y, w, w, e.spin, 1.0f, 0.1f, 0.07f, a, true);
            return;
        }
        float[] an = ModScars.anchors(d.myTexture);   // no light mask (stage art): pulses on interior points
        if (an == null) return;
        float W = ModScars.dimW(d), H = ModScars.dimH(d);
        int n = Math.min(an.length / 2, 7);
        for (int k = 0; k < n; k++) {
            ModFx.local(e.position, e.spin, (an[2 * k] - 0.5f) * W, (an[2 * k + 1] - 0.5f) * H, tmp2);
            float ps = w * 0.09f * (0.8f + 0.4f * b);
            ModFx.spr("fx_glow", tmp2.x, tmp2.y, ps, ps, 0, 1.0f, 0.08f, 0.06f, a, true);
        }
    }

    /** ModCaps.drawUnder: the player's aura beneath the hull. */
    static void drawUnder(PlayerShip ps) {
        try {
            St s = state.get(ps);
            if (s == null || !isReaver(ps)) return;
            Drawable d = ps.getDrawableObject();
            if (d != null) aura(ps, s, ModLive.sizeOf(d));
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModCaps.drawOver: the player's veins, and plates coming off the player's hull. */
    static void drawOver(PlayerShip ps, Drawable d) {
        try {
            if (d == null) return;
            strip(ps, d);
            St s = state.get(ps);
            if (s != null && isReaver(ps)) veins(ps, s, d, ModLive.sizeOf(d));
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain, before the hull: an enemy Reaver's aura. */
    static void under(Element e) {
        try {
            St s = state.get(e);
            if (s == null || !s.npc) return;
            Drawable d = e.getDrawableObject();
            if (d != null) aura(e, s, ModLive.sizeOf(d));
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }

    /** ModLive.drawPlain, after the hull: an enemy Reaver's veins, plates off any hull a Reaver hit. */
    static void over(Element e) {
        try {
            Drawable d = e.getDrawableObject();
            if (d == null) return;
            strip(e, d);
            St s = state.get(e);
            if (s != null && s.npc) veins(e, s, d, ModLive.sizeOf(d));
        } catch (Throwable t) {
            // visuals never break the frame
        }
    }
}
