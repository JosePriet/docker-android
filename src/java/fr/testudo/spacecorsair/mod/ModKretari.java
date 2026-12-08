package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Kre'tari Brood-Mother regeneration (owner picks 2026-12-02, spec space-corsair/proposals/ability-picks/specs/kretari-regen.md).
 * Only the faction's real flagship (ModCapitals key "kretari", not a police titan, not CCEF). The hull regrows
 * REGEN_PCT of its current maxLife per second (a mission fight's 40% hull regrows 0.8% of that), always, in and out of
 * combat (owner 2026-12-02, follow-ups round 2 q1 A). Fire weapon hits that reach the hull (owner 2026-12-02: not
 * hits the shield takes whole), from any shooter (owner 2026-12-02), add a scorch stack (max 4); each stack lasts
 * STACK_MS from its own hit (a hit at 4 stacks renews the oldest); regen x (1 - 0.25 x stacks), 4 stacks = none.
 * Fire: Phoenix Lance (bolts and burn ticks), Crimson Throne Furnace Nova, artillery, every missile, Reaver Shrapnel
 * Flak, blaster. Not fire: Solar Lance (a blaster reskin), Brood Spines, railgun, autocannon, disintegrator, arc,
 * stock lasers, other doomsday lances. Numbers are ModTune keys.
 * Look: green-pink veins pulse over the hull while it heals, green blooms where it knits; each scorch stack is a patch
 * that glows ember-orange then blackens. kt_vein (pack art, Gemini) replaces the fx_glow vein fallback when present.
 */
public final class ModKretari {
    private ModKretari() {}

    static final float REGEN_PCT = 0.008f;   // of maxLife per second
    static final int MAX_STACKS = 4;
    static final long STACK_MS = 3000;
    static final float STACK_CUT = 0.25f;    // regen cut per stack

    static float regenPct() { return ModTune.f("kretari.regen_pct", REGEN_PCT, 0f, 0.05f); }
    static int maxStacks() { return ModTune.i("kretari.max_stacks", MAX_STACKS, 1, 8); }
    static long stackMs() { return (long) (1000f * ModTune.f("kretari.stack_s", STACK_MS / 1000f, 0.5f, 10f)); }
    static float stackCut() { return ModTune.f("kretari.stack_cut", STACK_CUT, 0f, 1f); }

    /** Per Brood-Mother: frame clock (ms of game time), each stack's expiry on that clock, patch spot (hull-local, 0..1 of SIZE). */
    static final class St {
        long clock;
        final long[] until = new long[8];
        final float[] px = new float[8], py = new float[8];
        long nextBloom;
        float healAcc;                       // hull regrown since the last log line
        int fireHits, otherHits;             // emulator log counters since the last log line
    }

    static final Map<Element, St> state = new WeakHashMap<Element, St>();

    /** True for the Kre'tari faction flagship only (police titans and CCEF hulls are police caps). */
    static boolean isBroodMother(Element e) {
        ModCapitals.Cap c = ModCapitals.cap(e);
        return c != null && !c.police && c.f != null && "kretari".equals(c.f.key);
    }

    private static St st(Element e) {
        St s = state.get(e);
        if (s == null) { s = new St(); state.put(e, s); }
        return s;
    }

    // ------------------------------------------------------------------ pure rules (JVM test VKRET)
    /** Live stacks at clock now. */
    static int stacks(St s, long now) {
        int n = 0;
        for (int i = 0; i < s.until.length; i++) if (s.until[i] > now) n++;
        return n;
    }

    /** One fire hit at clock now: a free slot if under max, else the oldest live stack is renewed. Returns the slot. */
    static int addStack(St s, long now, int max, long ms) {
        int slot = -1, live = 0, oldest = -1;
        for (int i = 0; i < s.until.length; i++) {
            if (s.until[i] > now) {
                live++;
                if (oldest < 0 || s.until[i] < s.until[oldest]) oldest = i;
            } else if (slot < 0 && i < max) slot = i;
        }
        if (live >= max || slot < 0) slot = oldest;
        if (slot < 0) return -1;
        s.until[slot] = now + ms;
        return slot;
    }

    /** Regen multiplier for n stacks: 1 - cut x n, never below 0. */
    static float mult(int n, float cut) {
        return Math.max(0f, 1f - cut * n);
    }

    /** Hull regrown over j ms. */
    static float regen(float maxLife, float pct, float mult, long j) {
        return maxLife * pct * mult * j / 1000f;
    }

    /** Fire family test on what is known about a shot: missile, Phoenix Lance bolt, player reskin index (-1 none),
     *  ModWeapons family (-1 none). Reskins first: the Solar Lance carries the blaster tag, the Flak the autocannon's. */
    static boolean fireKind(boolean missile, boolean phoenix, int reskin, int family) {
        if (missile || phoenix) return true;
        if (reskin >= 0 && family >= 0) return reskin == 0;   // RESKIN_BASE order: Flak, Solar Lance, Brood Spines
        return family == ModWeapons.ARTY || family == ModWeapons.BLAST;
    }

    /** A faction's own gun (ModScars.FACTION_FAMILY, ModFactionData.KEYS order) is fire: Reaver flak, Ironclad artillery.
     *  Helion's gun is the Solar Lance (blaster tag, not fire). */
    static boolean factionFire(int fi) {
        if (fi < 0 || fi >= ModScars.FACTION_FAMILY.length) return false;
        int f = ModScars.FACTION_FAMILY[fi];
        return f == ModScars.FLAK || f == ModScars.ARTY;
    }

    /** Owner 2026-12-02: any fire source counts (player, co-op partner, NPCs, police, stations, other flagships).
     *  Faction guns go by the faction (their bullets carry a parent tag: Reaver flak = autocannon, Helion lance = blaster). */
    static boolean fire(Projectile p) {
        if (p == null) return false;
        if (p instanceof Missile || ModLance.isLance(p)) return true;
        Element s = p.sender;
        if (s instanceof PlayerShip) return fireKind(false, false, ModWeapons.reskinOf(((PlayerShip) s).laserSpec), ModWeapons.familyOf(p));
        if (s != null && !ModLan.isAlly(s)) {
            int fi = -1;
            ModCapitals.Cap c = ModCapitals.cap(s);
            if (c != null && c.f != null) fi = java.util.Arrays.asList(ModFactionData.KEYS).indexOf(c.f.key);
            else fi = ModEnemyGuns.shooter(s)[0];
            if (fi >= 0) return factionFire(fi) && ModWeapons.familyOf(p) >= 0;
        }
        return fireKind(false, false, -1, ModWeapons.familyOf(p));   // co-op partner, stock ships: by the bullet's tag
    }

    // ------------------------------------------------------------------ hooks
    /** ModLive.hit: every projectile hit; hull = damage left after the shield. Owner 2026-12-02: only hits that reach
     *  the hull scorch it (a hit the shield takes whole adds no stack). Burn and nova ticks always reach the hull. */
    static void onHit(Element target, Projectile p, float hull) {
        try {
            if (p == null || !isBroodMother(target)) return;
            boolean f = fire(p) && hull > 0;
            St s = st(target);
            if (f) s.fireHits++;
            else s.otherHits++;
            if (f) scorch(target, p.position);
        } catch (Throwable t) {
            // never breaks a hit
        }
    }

    /** A fire hit without a projectile (Phoenix Lance burn tick, Furnace Nova tick) or with one; at = hit point or null. */
    static void scorch(Element target, Vector2 at) {
        try {
            if (!isBroodMother(target)) return;
            St s = st(target);
            int slot = addStack(s, s.clock, maxStacks(), stackMs());
            if (slot < 0) return;
            float lx, ly;
            if (at != null) {
                tmp.set(at.x - target.position.x, at.y - target.position.y).applyRotatation(-Math.toRadians(target.spin));
                lx = tmp.x / ModCapitals.SIZE;
                ly = tmp.y / ModCapitals.SIZE;
                float r = (float) Math.sqrt(lx * lx + ly * ly);
                if (r > 0.32f) { lx *= 0.32f / r; ly *= 0.32f / r; }   // keep the patch on the hull, not in space
            } else {
                float[] dm = spots(target);
                int k = dm == null ? 0 : (int) (Math.random() * (dm.length / 2));
                lx = dm == null ? ModFx.rnd(-0.2f, 0.2f) : dm[2 * k];
                ly = dm == null ? ModFx.rnd(-0.2f, 0.2f) : dm[2 * k + 1];
            }
            s.px[slot] = lx;
            s.py[slot] = ly;
        } catch (Throwable t) {
            // never breaks a hit
        }
    }

    private static final Vector2 tmp = new Vector2(), a = new Vector2();
    private static long logNext;

    /** Per frame from ModTitanAI.tick for every flagship. */
    static void tick(GuardianCivilShip g, long j) {
        if (j <= 0 || !isBroodMother(g)) return;
        St s = st(g);
        s.clock += j;
        if (g.removed || g.life <= 0 || g.maxLife <= 0) return;
        float m = mult(stacks(s, s.clock), stackCut());
        if (g.life < g.maxLife && m > 0) {
            float add = Math.min(g.maxLife - g.life, regen(g.maxLife, regenPct() * ModDimension.regenMult(g), m, j));   // v67: half while shifted
            g.life += add;
            s.healAcc += add;
            g.lifeInPourc = 100f * g.life / g.maxLife;
            if (g.lifeBar != null) g.lifeBar.setValue(g.lifeInPourc);
        }
        long now = System.currentTimeMillis();
        String tv = now >= logNext ? ModDev.testValue("corsair_kregen") : null;
        if (tv != null) {   // emulator: one line a second; "god" = player cannot die, "near" = hold the ship 1000 u above the player
            logNext = now + 1000;
            PlayerShip ps = fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE.playerShip;
            if (ps != null && tv.contains("god")) { ps.invincible = true; if (ps.life < 1) ps.life = 1; }
            ModCapitals.Cap c = ModCapitals.cap(g);
            if (ps != null && c != null && tv.contains("near")) { c.anchor.setSameAs(ps.position).add(0, 1000); g.position.setSameAs(c.anchor); }
            android.util.Log.i("CorsairMod", "kregen life=" + Math.round(g.life) + "/" + Math.round(g.maxLife)
                + " stacks=" + stacks(s, s.clock) + " mult=" + m + " healed=" + Math.round(s.healAcc)
                + " fireHits=" + s.fireHits + " otherHits=" + s.otherHits);
            s.healAcc = 0;
            s.fireHits = 0;
            s.otherHits = 0;
        }
    }

    private static float[] spots(Element g) {
        ModCapitals.Cap c = ModCapitals.cap(g);
        return c == null || c.data < 0 || c.data >= ModFxData.DMG.length ? null : ModFxData.DMG[c.data];
    }

    /** ModCapitals.draw, after the battle damage: veins and blooms while healing, scorch patches per stack. */
    static void draw(GuardianCivilShip g, float sz, long t) {
        try {
            if (!isBroodMother(g)) return;
            St s = st(g);
            int n = stacks(s, s.clock);
            float m = mult(n, stackCut());
            boolean healing = g.life > 0 && g.life < g.maxLife && m > 0 && regenPct() > 0;
            float[] dm = spots(g);
            if (healing && dm != null) {
                boolean vein = ModArt.lazyTex("kt_vein") != null;
                int pts = Math.min(dm.length / 2, 6);
                for (int k = 0; k < pts; k++) {
                    float ph = (float) Math.sin(t / 420.0 + k * 1.7);   // each vein beats on its own phase
                    float pu = 0.5f + 0.5f * ph;
                    float r = 0.35f + 0.65f * pu, gg = 1.0f - 0.55f * pu, b = 0.55f + 0.2f * pu;   // green to pink
                    ModFx.local(g.position, g.spin, dm[2 * k] * sz, dm[2 * k + 1] * sz, a);
                    if (vein) ModFx.spr("kt_vein", a.x, a.y, sz * 0.16f, sz * 0.16f, g.spin + k * 53, r, gg, b, (0.25f + 0.45f * pu) * m, true);
                    else ModFx.spr("fx_glow", a.x, a.y, sz * 0.07f * (0.8f + 0.4f * pu), sz * 0.07f * (0.8f + 0.4f * pu), 0, r, gg, b, (0.2f + 0.35f * pu) * m, true);
                }
                if (s.clock >= s.nextBloom) {   // a wound knits: a green bloom on the hull
                    s.nextBloom = s.clock + 700;
                    int k = (int) (Math.random() * (dm.length / 2));
                    ModFx.local(g.position, g.spin, dm[2 * k] * sz, dm[2 * k + 1] * sz, a);
                    String bloom = ModArt.lazyTex("fx_kretari_heal_bloom") != null ? "fx_kretari_heal_bloom" : "fx_glow";   // Gemini sprite (effects pack)
                    ModFx.part(bloom, a.x, a.y, 0, 0, 900, sz * 0.03f, sz * 0.11f, 0.45f, 1.0f, 0.55f, 0.7f * m, true, true);
                }
            }
            if (n == 0) return;
            long ms = stackMs();
            for (int i = 0; i < s.until.length; i++) {
                if (s.until[i] <= s.clock) continue;
                float age = 1f - (s.until[i] - s.clock) / (float) ms;   // 0 fresh .. 1 expiring
                float ember = Math.max(0f, 1f - age / 0.45f);           // ember glow fades over the first 45%
                float fade = age > 0.85f ? (1f - age) / 0.15f : 1f;
                ModFx.local(g.position, g.spin, s.px[i] * sz, s.py[i] * sz, a);
                float ps = sz * 0.1f;
                ModFx.spr("fx_scorch", a.x, a.y, ps, ps, g.spin + i * 71, 0.12f, 0.1f, 0.09f, 0.9f * fade * (1f - 0.6f * ember), false);   // blackened
                if (ember > 0) {
                    ModFx.spr("fx_scorch", a.x, a.y, ps, ps, g.spin + i * 71, 1.0f, 0.55f, 0.2f, ember, true);
                    ModFx.spr("fx_glow", a.x, a.y, ps * 1.4f, ps * 1.4f, 0, 1.0f, 0.45f, 0.12f, 0.6f * ember, true);
                    if (Math.random() < 0.15) ModFx.part("fx_fire", a.x, a.y, 0, 0, 400, 20, 70, 1.0f, 0.5f, 0.15f, 0.8f * ember, true, true);
                }
            }
        } catch (Throwable x) {
            // drawing never breaks the frame
        }
    }
}
