package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerCanon;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.LaserBeam;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.GameRenderer;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.textengine.TextSize;
import java.util.ArrayList;
import javax.microedition.khronos.opengles.GL10;

/**
 * Visual upgrade items 4-6 (owner 2026-11-27, proposal space-corsair/proposals/visual-upgrade.md sections 5-6; skill picks
 * 2026-11-30: Overload Burst, Lock-On Barrage, Bulwark Field).
 *
 * Item 4, the skill cast framework: every skill runs READY -> TELEGRAPH (charge visuals, 0.7-1.1 s) -> CAST (cut-in, screen
 * flash, its shake profile, the effect) -> ACTIVE (lasting part, if any) -> COOLDOWN (sweep ring on the skill button).
 * The Leviathan / Throne doomsday (ModTitan) uses the same cut-in, flash and shake calls.
 * Item 5: a cut-in banner (the hull's own art as the portrait, the skill name) slides across the screen for Battleship,
 * Titan and Capital skills. Drawn on the HUD layer, never blocks input, about 1.1 s, Settings switch to turn it off.
 * Item 6: one active skill per big class, on a round skill button over the game view:
 *   Battleship: Overload Burst (ring blast: clears enemy shots, damages, silences guns, throws light ships back)
 *   Capital:    Lock-On Barrage (paints up to 6 targets, then 2 homing missiles each)
 *   Titan:      Bulwark Field (placed shield dome; your ship takes less damage inside it)
 * Numbers are Claude's picks for the owner's playtest (constants below). Multiplayer: a co-op guest has no skill button
 * (its world is the host's stream); the host and single player use them.
 */
public final class ModSkill {
    private ModSkill() {}

    static final int NONE = -1, BURST = 0, BARRAGE = 1, BULWARK = 2;
    static final String[] ICON = {"icon_skill_overload_burst", "icon_skill_lockon_barrage", "icon_skill_bulwark_field"};
    static final String[] NAME = {"Overload Burst", "Lock-On Barrage", "Bulwark Field"};
    static final float[][] COL = {{1.0f, 0.55f, 0.2f}, {1.0f, 0.32f, 0.25f}, {0.35f, 0.85f, 1.0f}};

    // ------------------------------------------------------------------ numbers (Claude picks 2026-11-30; balance with the owner)
    static final int[] TELE_MS = {700, 1100, 800};
    static final int[] COOL_MS = {35000, 30000, 45000};
    static final int FIRST_MS = 8000;                 // first use 8 s after taking the hull out
    static final float BURST_RADIUS = 1400;           // at least this, or 2.2x the hull size
    static final float BURST_DPS_SEC = 6.0f;          // damage = this many seconds of the ship's laser DPS
    static final float BIG_PCT_BURST = 0.02f;         // titans, flagships, capitals, bosses: at most 2% of their hull
    static final int BURST_SILENCE_MS = 1500;         // enemy guns stop for this long
    static final float BURST_PUSH = 700;              // light ships (destroyer and smaller) thrown back, units/s
    static final int BARRAGE_TARGETS = 6, BARRAGE_PER_TARGET = 2;
    static final float BARRAGE_RANGE = 3200;
    static final float BARRAGE_MISSILE_X = 2.5f;      // per missile: this x the ship's missile damage
    static final float BIG_PCT_MISSILE = 0.006f;      // per missile on a big target
    static final float BULWARK_RADIUS = 1300;         // at least this, or 1.6x the hull size
    static final int BULWARK_MS = 10000;
    static final float BULWARK_TAKEN = 0.6f;          // hits on your ship inside the dome: 40% less
    /** Per-skill shake profile: impulse on cast, rumble per second during the telegraph. */
    static final float[] SHAKE_CAST = {0.75f, 0.35f, 0.45f}, SHAKE_TELE = {0.35f, 0.08f, 0.15f};

    // ------------------------------------------------------------------ state (game thread)
    static final int READY = 0, TELE = 1, ACTIVE = 2, COOL = 3;
    private static int state = COOL, timer = FIRST_MS, coolTotal = FIRST_MS, owner = NONE, activeMs;
    static volatile int uiSkill = NONE, uiState = COOL;
    static volatile float uiFrac = 0;     // cooldown 0..1 (1 ready)
    static volatile int uiSec;
    static volatile boolean request, show;
    static volatile long lastTick;
    private static final ArrayList<Element> targets = new ArrayList<Element>();
    private static final ArrayList<Element> painted = new ArrayList<Element>();
    private static final Vector2 a = new Vector2(), b = new Vector2();
    private static float domeX, domeY, domeR;
    private static String testLast;
    private static long testAt;

    static int skillOf(PlayerShip ps) {
        if (ps == null || ps.shipSpec == null) return NONE;
        ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
        int c = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
        if (c == ModShips.BATTLESHIP) return BURST;
        if (c == ModShips.CAPITAL) return BARRAGE;
        if (c == ModShips.TITAN) return BULWARK;
        return NONE;
    }

    static int skillOfClass(int c) {
        return c == ModShips.BATTLESHIP ? BURST : c == ModShips.CAPITAL ? BARRAGE : c == ModShips.TITAN ? BULWARK : NONE;
    }

    /** Per skill: uptime when it is ready again; a hull swap cannot reset a running cooldown. */
    private static final long[] readyAt = new long[3];
    private static long errAt;

    /** Mod.tick, every frame after ModTitan.tick. Own try: a skill fault never skips the anchor/Hornet ticks after it. */
    static void tick(PlayerShip ps, long j) {
        try {
            tick0(ps, j);
        } catch (Throwable t) {
            long now = SystemClock.uptimeMillis();
            if (now - errAt > 5000) { errAt = now; ModDev.ev("skill", "tick error " + t); }
            if (state == TELE) { state = COOL; timer = COOL_MS[Math.max(0, owner)]; coolTotal = timer; }
        }
    }

    private static void tick0(PlayerShip ps, long j) {
        int k = skillOf(ps);
        boolean map = ObjectRegistry.INSTANCE.game.mapMode;
        if (k != owner) {
            long now = SystemClock.uptimeMillis();
            if (owner >= 0) {
                int left = state == COOL ? timer : state == READY ? 0 : COOL_MS[owner] / 3;
                readyAt[owner] = now + left;
            }
            clear();
            owner = k;
            state = COOL;
            timer = k >= 0 ? (int) Math.max(FIRST_MS, readyAt[k] - now) : FIRST_MS;
            coolTotal = Math.max(timer, FIRST_MS);
        }
        boolean guest = ModLan.connected && ModLan.guestActive();
        uiSkill = k;
        lastTick = System.currentTimeMillis();
        show = k != NONE && !map && !ps.isDocked && !ps.removed && !guest;
        tickMissiles(ps, j);
        if (k == NONE || guest) { request = false; return; }
        testSwitch();
        if (map || ps.removed) {
            if (state == TELE) { state = COOL; timer = COOL_MS[k] / 3; coolTotal = timer; }
            request = false;
            publish(k);
            return;
        }
        switch (state) {
            case COOL:
                timer -= j;
                if (timer <= 0) { state = READY; ModSound.play("repair", 0.4f, 0.8f, 1000); }
                request = false;
                break;
            case READY:
                if (request) {
                    request = false;
                    if (ps.isDocked) break;
                    if (k == BARRAGE) {
                        paint(ps);
                        if (painted.isEmpty()) {   // nothing in range: keep the charge
                            Mod.floatText(ps, ModLang.tr("NO TARGETS"), 1.0f, 0.6f, 0.5f);
                            break;
                        }
                    }
                    state = TELE;
                    timer = TELE_MS[k];
                    if (k != BARRAGE) painted.clear();
                    ModSound.play("doom_charge", 0.7f, 1.3f, 400);
                    Mod.floatText(ps, ModLang.tr(NAME[k]).toUpperCase(), COL[k][0], COL[k][1], COL[k][2]);
                    ModDev.ev("skill", "telegraph " + NAME[k]);
                }
                break;
            case TELE:
                timer -= j;
                ModQol.addShake(SHAKE_TELE[k] * j / 1000.0f);
                if (timer <= 0) cast(ps, k);
                break;
            case ACTIVE:
                activeMs -= j;
                if (activeMs <= 0) {
                    state = COOL;
                    timer = COOL_MS[k];
                    coolTotal = timer;
                    ModDev.ev("skill", "cooldown " + NAME[k]);
                }
                break;
            default:
                break;
        }
        publish(k);
    }

    private static void publish(int k) {
        uiState = state;
        uiFrac = state == COOL ? Math.max(0, Math.min(1, 1 - timer / (float) Math.max(1, coolTotal))) : 1;
        uiSec = state == COOL ? Math.max(1, (timer + 999) / 1000) : 0;
    }

    /** Emulator only (corsair_nodialog runs): corsair_skill = any new value presses the button; corsair_skill_ready skips the cooldown. */
    private static void testSwitch() {
        long t = SystemClock.uptimeMillis();
        if (t - testAt < 1000) return;
        testAt = t;
        if (!ModDev.testFlag("corsair_nodialog")) return;
        if (ModDev.testFlag("corsair_skill_ready") && state == COOL) timer = 0;
        String v = ModDev.testValue("corsair_skill");
        if (v != null && !v.equals(testLast)) {
            testLast = v;
            if (state == COOL) timer = 0;
            request = true;
            ModDev.ev("skill", "test press " + v);
        }
    }

    private static void cast(PlayerShip ps, int k) {
        // state first: if an effect throws, the skill still goes on cooldown instead of re-casting every frame
        if (k == BURST) { state = COOL; timer = COOL_MS[k]; coolTotal = timer; }
        else { state = ACTIVE; activeMs = k == BARRAGE ? 1800 : BULWARK_MS; }
        ModDev.ev("skill", "cast " + NAME[k]);
        ModParts.skill();   // FX item 4: hatches / panels that open on a skill
        float sz = size(ps);
        try {
            ModQol.addShake(SHAKE_CAST[k]);
            cutIn(ps, ModLang.tr(NAME[k]), COL[k]);
            flash(COL[k], k == BURST ? 0.45f : 0.3f);
        } catch (Throwable t) {
            // no cut-in
        }
        try {
            if (k == BURST) {
                burst(ps, sz);
                ModSound.play("doom_nova", 0.9f, 1.25f, 500);
            } else if (k == BARRAGE) {
                ModVfx.particleRing("fx_ring_double", ps.position.x, ps.position.y, sz * 0.4f, sz * 2.4f, 520, factionCol(ps, COL[k]), 0.8f);   // batch 3: ring blast
                launch(ps, sz);
                ModSound.play("doom_charge", 0.6f, 1.8f, 300);
            } else {
                domeX = ps.position.x; domeY = ps.position.y;
                domeR = Math.max(BULWARK_RADIUS, sz * 1.6f);
                ModSound.play("repair", 0.9f, 0.6f, 600);
                ModVfx.particleRing("fx_ring_double", domeX, domeY, domeR * 0.3f, domeR * 2.2f, 600, COL[k], 0.8f);
            }
        } catch (Throwable t) {
            ModDev.ev("skill", "cast error " + t);
        }
    }

    // ------------------------------------------------------------------ targets
    private static void hostiles(ArrayList<Element> out) {
        Mod.enemiesInto(out);
        try {
            java.util.List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (e == null || e.removed || !(e instanceof CivilShip)) continue;
                if (ModV35.standing(e) == -1) out.add(e);
            }
        } catch (Throwable t) {
            // Ennemis only
        }
    }

    static boolean big(Element e) {
        if (ModCapitals.cap(e) != null || ModBoss.isBoss(e) || ModTitan.isTitanClass(e)) return true;
        return e instanceof Ennemis && ModV35.enemyClass((Ennemis) e) >= ModShips.CAPITAL;
    }

    /** Gemini skill art (2026-12-01) is on the GPU; else the older stand-in is drawn. */
    private static boolean art(String n) {
        return ModArt.ready(n) != null;
    }

    private static float radiusOf(Element e) {
        try {
            Vector2 d = e.getPhysicDimension();
            return d == null ? 40 : Math.max(d.x, d.y) / 2;
        } catch (Throwable x) {
            return 40;
        }
    }

    static float size(PlayerShip ps) {
        return ps.shipSpec == null ? 400 : ps.shipSpec.drawableSize;
    }

    static float laserDps(PlayerShip ps) {
        float dps = 0;
        if (ps.playerCannons != null) {
            for (PlayerCanon c : ps.playerCannons) {
                if (c == null) continue;
                dps += c.shootDamage * 1000.0f / Math.max(50, c.timeBewteenShootInMilli);
            }
        }
        return dps > 0 ? dps : Math.max(50, ps.bulletDamage * 4);
    }

    private static LaserBeam shot;

    /** One skill hit through the normal hit path (mitigation, aggro, kill credit); big targets capped at pct of their hull. */
    private static void hit(PlayerShip ps, Element e, float dmg, float pct) {
        if (shot == null) shot = new LaserBeam();
        shot.sender = ps;
        shot.level = ps.level;
        shot.position.setSameAs(e.position);   // hit sparks and decals land on the target
        shot.destroyedOnImpact = false;
        shot.ignoreImactDecalOnTarget = true;
        shot.mass = 0.0f;
        shot.alterationSpecs = fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs.DEFAULT;
        shot.resolveAlteration();
        shot.damage = big(e) ? Math.min(dmg, e.maxLife * pct) : dmg;
        e.applyProjectileHit(shot);
    }

    // ------------------------------------------------------------------ Overload Burst
    private static void burst(PlayerShip ps, float sz) {
        float R = Math.max(BURST_RADIUS, sz * 2.2f);
        float x = ps.position.x, y = ps.position.y;
        float[] c = COL[BURST];
        // blast visuals
        ModVfx.particleRing("fx_ring_blast", x, y, sz * 0.4f, R * 2, 520, c, 0.95f);
        ModVfx.particleRing("fx_ring_streak", x, y, sz * 0.3f, R * 2.2f, 420, new float[]{1, 0.9f, 0.7f}, 0.7f);
        ModFx.part("fx_glow", x, y, 0, 0, 260, sz, R * 1.2f, c[0], c[1], c[2], 0.55f, true, true);
        ModFx.part("fx_skill_surge", x, y, 0, 0, 360, sz * 0.8f, R * 1.5f, 1.0f, 0.85f, 0.6f, 0.9f, true, true);   // Gemini lightning burst
        for (int i = 0; i < 18; i++) {
            float an = (float) (Math.random() * Math.PI * 2), sp = ModFx.rnd(1500, 3200);
            ModFx.part("fx_spark", x, y, (float) Math.cos(an) * sp, (float) Math.sin(an) * sp, 420, 30, 8, 1.0f, 0.8f, 0.45f, 1.0f, true, true);
            ModFx.lastStretch(0.05f);
            ModFx.lastDrag(2.0f);
        }
        // enemy shots and missiles inside the ring are destroyed
        int sparks = 0;
        try {
            java.util.List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Projectile) || e.removed || e instanceof LaserBeam) continue;
                Projectile p = (Projectile) e;
                if (p.sender == null || p.sender.isPlayer || Mod.isDrone(p.sender) || p.lifeTimeInMilli <= 0) continue;
                if (ModV35.standing(p.sender) != -1) continue;   // allied and neutral shots fly on
                if (p.position.distance(ps.position) > R) continue;
                p.lifeTimeInMilli = 0;
                p.damage = 0;
                p.ignoreImactDecalOnTarget = true;
                if (sparks++ < 30) ModFx.part("fx_core", p.position.x, p.position.y, 0, 0, 200, 20, 70, c[0], c[1], c[2], 0.9f, true, true);
            }
        } catch (Throwable t) {
            // shots stay
        }
        // damage, silence, push
        hostiles(targets);
        float dmg = laserDps(ps) * BURST_DPS_SEC;
        for (int i = 0; i < targets.size(); i++) {
            Element e = targets.get(i);
            if (e.removed) continue;
            float d = e.position.distance(ps.position);
            if (d > R + radiusOf(e)) continue;
            hit(ps, e, dmg, BIG_PCT_BURST);
            if (e instanceof Ennemis) {
                Ennemis en = (Ennemis) e;
                en.nextShootAlowed = Math.max(en.nextShootAlowed, BURST_SILENCE_MS);
                if (!big(e) && ModWreck.sizeClass(e) <= 1 && d > 1) {
                    en.speed.x += (e.position.x - x) / d * BURST_PUSH;
                    en.speed.y += (e.position.y - y) / d * BURST_PUSH;
                }
            }
            ModFx.part("fx_core", e.position.x, e.position.y, 0, 0, 260, 60, 200, c[0], c[1], c[2], 1.0f, true, true);
        }
        ModVfx.hitStop();
        ModVfx.slowMo(650);
    }

    // ------------------------------------------------------------------ Lock-On Barrage
    private static void paint(PlayerShip ps) {
        hostiles(targets);
        painted.clear();
        for (int n = 0; n < BARRAGE_TARGETS; n++) {
            Element best = null;
            float bd = BARRAGE_RANGE;
            for (int i = 0; i < targets.size(); i++) {
                Element e = targets.get(i);
                if (e.removed || painted.contains(e)) continue;
                float d = e.position.distance(ps.position);
                if (d < bd) { bd = d; best = e; }
            }
            if (best == null) break;
            painted.add(best);
        }
        ModDev.ev("skill", "painted " + painted.size());
    }

    static final int MN = 24;
    private static final float[] mx = new float[MN], my = new float[MN], mvx = new float[MN], mvy = new float[MN], mdmg = new float[MN];
    private static final int[] mdelay = new int[MN], mage = new int[MN];
    private static final Element[] mt = new Element[MN];
    private static final boolean[] mon = new boolean[MN];

    private static void launch(PlayerShip ps, float sz) {
        float base = ps.missileSpec != null && ps.missileSpec.damage > 0 ? ps.missileSpec.damage : laserDps(ps) * 0.5f;
        float dmg = base * BARRAGE_MISSILE_X;
        int slot = 0;
        for (int r = 0; r < BARRAGE_PER_TARGET; r++) {
            for (int i = 0; i < painted.size() && slot < MN; i++) {
                Element t = painted.get(i);
                if (t.removed) continue;
                float side = (slot % 2 == 0 ? 1 : -1) * sz * 0.35f;
                ModFx.local(ps.position, ps.spin, side, sz * (0.1f - 0.05f * (slot % 3)), a);
                b.set(side > 0 ? 1 : -1, -0.4f).applyRotatation(Math.toRadians(ps.spin));
                mx[slot] = a.x; my[slot] = a.y;
                mvx[slot] = b.x * 900; mvy[slot] = b.y * 900;
                mt[slot] = t; mdmg[slot] = dmg; mage[slot] = 0;
                mdelay[slot] = slot * 70;
                mon[slot] = true;
                slot++;
            }
        }
        if (slot == 0) Mod.floatText(ps, ModLang.tr("NO TARGETS"), 1.0f, 0.6f, 0.5f);
        ModDev.ev("skill", "barrage missiles " + slot);
    }

    private static int exhaustTick;

    private static void tickMissiles(PlayerShip ps, long j) {
        float dt = j / 1000.0f;
        exhaustTick++;
        for (int i = 0; i < MN; i++) {
            if (!mon[i]) continue;
            if (mdelay[i] > 0) { mdelay[i] -= j; continue; }
            mage[i] += j;
            Element t = mt[i];
            if (t == null || t.removed) {
                Element n = null;
                float bd = BARRAGE_RANGE;
                for (int k = 0; k < painted.size(); k++) {
                    Element e = painted.get(k);
                    if (e.removed) continue;
                    float d = (float) Math.hypot(e.position.x - mx[i], e.position.y - my[i]);
                    if (d < bd) { bd = d; n = e; }
                }
                mt[i] = t = n;
            }
            float sp = Math.min(3400, 900 + mage[i] * 3.0f);
            if (t != null) {
                float dx = t.position.x - mx[i], dy = t.position.y - my[i];
                float d = (float) Math.sqrt(dx * dx + dy * dy);
                float turn = Math.min(1, dt * (3 + mage[i] / 250.0f));
                if (d > 1) {
                    mvx[i] += (dx / d * sp - mvx[i]) * turn;
                    mvy[i] += (dy / d * sp - mvy[i]) * turn;
                }
                if (d < radiusOf(t) + 40 && ps != null) {
                    mon[i] = false;
                    try { hit(ps, t, mdmg[i], BIG_PCT_MISSILE); } catch (Throwable x) { /* missed */ }
                    String sheet = ModArt.ready("fx_boom_small_sheet") != null ? "fx_boom_small_sheet" : "vfx_explosion_sheet";
                    ModLive.fx(sheet, 8, 64, mx[i], my[i], 260, 600, 1.0f, 0.85f, 0.7f, true);
                    ModFx.part("fx_glow", mx[i], my[i], 0, 0, 200, 60, 260, 1.0f, 0.6f, 0.3f, 0.8f, true, true);
                    if (lastMissile()) ModVfx.slowMo(450);
                    continue;
                }
            }
            mx[i] += mvx[i] * dt;
            my[i] += mvy[i] * dt;
            if (mage[i] > 4000) mon[i] = false;
            // exhaust trail, every third frame (24 missiles x 60 fps would drain the particle pool)
            if ((exhaustTick + i) % 3 == 0) ModFx.part("fx_glow", mx[i], my[i], 0, 0, 380, 26, 60, 1.0f, 0.55f, 0.25f, 0.5f, true, false);
        }
    }

    private static boolean lastMissile() {
        for (int i = 0; i < MN; i++) if (mon[i]) return false;
        return true;
    }

    // ------------------------------------------------------------------ Bulwark Field
    /** ModLive.hit: enemy hits on the player's ship while it is inside the dome. */
    static float damageIn(Element target, float dmg, Projectile p) {
        if (dmg <= 0 || owner != BULWARK || state != ACTIVE || target == null || !target.isPlayer) return dmg;
        if (target != ObjectRegistry.INSTANCE.playerShip) return dmg;
        if (p != null && p.sender != null && p.sender.isPlayer) return dmg;
        float dx = target.position.x - domeX, dy = target.position.y - domeY;
        if (dx * dx + dy * dy > domeR * domeR) return dmg;
        if (p != null) {
            ModFx.part(art("fx_skill_shield_hit") ? "fx_skill_shield_hit" : "vfx_shield_hit", p.position.x, p.position.y, 0, 0, 220, 80, 200, COL[BULWARK][0], COL[BULWARK][1], COL[BULWARK][2], 0.8f, true, true);
        }
        return dmg * BULWARK_TAKEN;
    }

    // ------------------------------------------------------------------ drawing (game thread, ModCaps.drawOver)
    static void drawOver(PlayerShip ps) {
        try {
            drawOver0(ps);
        } catch (Throwable t) {
            // no skill visuals this frame
        }
    }

    private static void drawOver0(PlayerShip ps) {
        try { factionCast(ps); } catch (Throwable t) { /* cosmetic */ }   // FX batch 3: faction skill cast sequence
        int k = owner;
        if (k == NONE || ps == null) return;
        long t = System.currentTimeMillis();
        float sz = size(ps);
        float[] c = COL[k];
        if (state == TELE) {
            float f = 1 - timer / (float) TELE_MS[k];   // 0 -> 1
            if (k == BURST) {
                float R = Math.max(BURST_RADIUS, sz * 2.2f);
                // the charge ring closes in on the hull while the core swells
                String ring = ModArt.ready("fx_ring_double") != null ? "fx_ring_double" : "fx_ring";
                ModFx.spr(ring, ps.position.x, ps.position.y, R * 2 * (1 - 0.7f * f), R * 2 * (1 - 0.7f * f), (t / 6.0f) % 360, c[0], c[1], c[2], 0.35f + 0.5f * f, true);
                ModFx.spr("fx_core", ps.position.x, ps.position.y, sz * (0.4f + 0.8f * f), sz * (0.4f + 0.8f * f), 0, 1, 0.9f, 0.7f, 0.5f + 0.5f * f, true);
                // Gemini charge streaks pull in over the telegraph
                float cs = R * 2 * (1 - 0.75f * f);
                ModFx.spr("fx_skill_charge", ps.position.x, ps.position.y, cs, cs, -(t / 8.0f) % 360, c[0], c[1], c[2], 0.35f + 0.5f * f, true);
                if (Math.random() < 0.7) {
                    float an = (float) (Math.random() * Math.PI * 2), r0 = R * ModFx.rnd(0.6f, 1.0f);
                    float px = ps.position.x + (float) Math.cos(an) * r0, py = ps.position.y + (float) Math.sin(an) * r0;
                    ModFx.part("fx_spark", px, py, (ps.position.x - px) * 2.2f, (ps.position.y - py) * 2.2f, 420, 18, 6, c[0], c[1], c[2], 0.9f, true, true);
                    ModFx.lastStretch(0.05f);
                }
            } else if (k == BARRAGE) {
                chargeRing(ps, sz, f, factionCol(ps, c), t);   // FX batch 3 #12 B: common charge ring on every class skill
                // marker sweep: each target is painted in turn, lock lines from the hull
                int n = painted.size();
                for (int i = 0; i < n; i++) {
                    Element e = painted.get(i);
                    if (e.removed) continue;
                    float when = (i + 1) / (float) (n + 1);
                    if (f < when) continue;
                    float lockA = Math.min(1, (f - when) * 6);
                    float rs = Math.max(160, radiusOf(e) * 2.8f) * (1.6f - 0.6f * lockA);
                    ModFx.spr("fx_ring", e.position.x, e.position.y, rs, rs, (t / 4.0f) % 360, c[0], c[1], c[2], 0.9f * lockA, true);
                    if (art("fx_skill_lockon")) ModFx.spr("fx_skill_lockon", e.position.x, e.position.y, rs * 0.9f, rs * 0.9f, 0, 1, 0.9f, 0.85f, 0.9f * lockA, true);
                    else ModFx.spr("fx_plus", e.position.x, e.position.y, rs * 0.7f, rs * 0.7f, 45, 1, 0.9f, 0.85f, 0.8f * lockA, true);
                    if (art("fx_skill_telegraph_strip")) ModFx.strip("fx_skill_telegraph_strip", e.position.x, e.position.y, ps.position.x, ps.position.y, 70, c[0], c[1], c[2], 0.6f * lockA, true);
                    else ModFx.line(ps.position.x, ps.position.y, e.position.x, e.position.y, c[0], c[1], c[2], 0.35f * lockA);
                }
            } else {
                chargeRing(ps, sz, f, factionCol(ps, c), t);   // FX batch 3 #12 B: common charge ring on every class skill
                float R = Math.max(BULWARK_RADIUS, sz * 1.6f);
                ModFx.spr(art("fx_skill_shield_dome") ? "fx_skill_shield_dome" : "fx_hex", ps.position.x, ps.position.y, R * 2 * f, R * 2 * f, (t / 30.0f) % 360, c[0], c[1], c[2], 0.25f + 0.3f * f, true);
                ModFx.spr("fx_ring", ps.position.x, ps.position.y, R * 2 * f, R * 2 * f, 0, c[0], c[1], c[2], 0.6f, true);
            }
        }
        if (k == BARRAGE) {
            // painted markers stay on through the volley
            if (state == ACTIVE) {
                for (int i = 0; i < painted.size(); i++) {
                    Element e = painted.get(i);
                    if (e.removed) continue;
                    float rs = Math.max(160, radiusOf(e) * 2.8f);
                    ModFx.spr("fx_ring", e.position.x, e.position.y, rs, rs, (t / 4.0f) % 360, c[0], c[1], c[2], 0.5f, true);
                    ModFx.spr("fx_skill_lockon", e.position.x, e.position.y, rs * 0.9f, rs * 0.9f, 0, 1, 0.9f, 0.85f, 0.55f, true);
                }
            }
            for (int i = 0; i < MN; i++) {
                if (!mon[i] || mdelay[i] > 0) continue;
                float v = (float) Math.sqrt(mvx[i] * mvx[i] + mvy[i] * mvy[i]);
                if (v > 1 && ModArt.ready("fx_tail_missile_strip") != null) {
                    ModFx.strip("fx_tail_missile_strip", mx[i], my[i], mx[i] - mvx[i] / v * 170, my[i] - mvy[i] / v * 170, 50, 1.0f, 0.7f, 0.4f, 0.9f, true);
                }
                ModFx.spr("fx_core", mx[i], my[i], 46, 46, 0, 1.0f, 0.85f, 0.6f, 1.0f, true);
            }
        }
        if (k == BULWARK && state == ACTIVE) {
            float life = activeMs / (float) BULWARK_MS;
            float fade = Math.min(1, activeMs / 600.0f) * Math.min(1, (BULWARK_MS - activeMs) / 250.0f);
            float pulse = 0.5f + 0.5f * (float) Math.sin(t / 260.0d);
            float d = domeR * 2;
            ModFx.spr("vfx_shield_bubble", domeX, domeY, d, d, 0, c[0], c[1], c[2], (0.28f + 0.08f * pulse) * fade, true);
            if (art("fx_skill_shield_dome")) ModFx.spr("fx_skill_shield_dome", domeX, domeY, d, d, (t / 90.0f) % 360, c[0], c[1], c[2], (0.30f + 0.10f * pulse) * fade, true);
            else ModFx.spr("fx_hex", domeX, domeY, d * 0.98f, d * 0.98f, (t / 90.0f) % 360, c[0], c[1], c[2], (0.12f + 0.06f * pulse) * fade, true);
            String rim = ModArt.ready("fx_ring_double") != null ? "fx_ring_double" : "fx_ring";
            ModFx.spr(rim, domeX, domeY, d * 1.02f, d * 1.02f, -(t / 70.0f) % 360, c[0], c[1], c[2], 0.5f * fade, true);
            if (life < 0.2f && (t / 120) % 2 == 0) ModFx.spr("fx_ring", domeX, domeY, d, d, 0, 1, 1, 1, 0.3f * fade, true);   // about to drop
        }
    }

    /** Sector change, ship change: drop the dome, the volley and painted targets. */
    static void clear() {
        painted.clear();
        for (int i = 0; i < MN; i++) { mon[i] = false; mt[i] = null; }
        if (state == ACTIVE || state == TELE) { state = COOL; timer = owner >= 0 ? COOL_MS[owner] / 3 : FIRST_MS; coolTotal = timer; }
        activeMs = 0;
    }

    // ================================================================== items 4-5: cast flash and cut-in banner (HUD)
    static final long CUT_MS = 1150, FLASH_MS = 260;
    private static volatile long cutAt, flashAt;
    private static volatile String cutName, cutSub;
    private static volatile Texture cutTex;
    private static volatile float cutAspect = 1;
    private static volatile float cr = 1, cg = 1, cb = 1, flr = 1, flg = 1, flb = 1, fa;
    private static volatile boolean cutOn = true;
    private static boolean cutLoaded;

    static boolean cutIns() {
        if (!cutLoaded) {
            SharedPreferences p = ModQol.prefs();
            if (p != null) { cutLoaded = true; cutOn = ModQol.saved(p, "visualCutIn", true); }
        }
        return cutOn;
    }

    static void setCutIns(boolean v) {
        cutOn = v;
        cutLoaded = true;
        SharedPreferences p = ModQol.prefs();
        if (p != null) p.edit().putBoolean("visualCutIn", v).apply();
    }

    /** A skill cast by a Battleship, Titan or Capital: banner with the hull art and the skill name (game thread). */
    static void cutIn(PlayerShip ps, String name, float[] col) {
        try {
            if (!cutIns() || ModVfx.quality() == ModVfx.LOW || ps == null || ps.shipSpec == null) return;
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            int c = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
            if (c != ModShips.BATTLESHIP && c != ModShips.TITAN && c != ModShips.CAPITAL) return;
            Drawable d = ps.getDrawableObject();
            Texture t = d == null ? null : d.myTexture;
            if (t instanceof ModArt.Lazy && !((ModArt.Lazy) t).resident) t = null;
            float w = d == null ? 1 : ModLive.sizeOf(d);
            cutAspect = d != null && d.dimensions != null && d.dimensions.x > 0 ? d.dimensions.y / d.dimensions.x : 1;
            if (w <= 0) cutAspect = 1;
            cutTex = t != null && t.name > 0 ? t : null;
            cutName = name.toUpperCase();
            cutSub = h != null ? ModLang.re(h.name) : "";
            float[] fc = factionCol(ps, col);   // FX batch 3 #12 B: banner tinted by the hull's faction
            cr = fc[0]; cg = fc[1]; cb = fc[2];
            cutAt = SystemClock.uptimeMillis();
        } catch (Throwable t) {
            // no banner
        }
    }

    /** FX batch 3 #12 B (skippable): jump a showing banner to its slide-out. True when there was one to skip. */
    static boolean skipCut() {
        long c = cutAt;
        if (c == 0) return false;
        long age = SystemClock.uptimeMillis() - c;
        if (age < 0 || age >= SKIP_AT) return false;
        cutAt = SystemClock.uptimeMillis() - SKIP_AT;   // banner() slides out from SKIP_AT
        return true;
    }

    static final long SKIP_AT = 880;

    /** The hull's faction colour (ModCapitals.FACTIONS), else the given skill colour. */
    static float[] factionCol(PlayerShip ps, float[] dflt) {
        try {
            String key = ps == null ? null : ModShips.factionKey(ps);
            if (key != null) for (ModCapitals.Faction f : ModCapitals.FACTIONS) if (key.equals(f.key)) return new float[]{f.r, f.g, f.b};
        } catch (Throwable t) {
            // skill colour
        }
        return dflt;
    }

    /** FX batch 3 #12 B: the common charge ring closing in on the hull over a telegraph (f 0 -> 1). */
    static void chargeRing(PlayerShip ps, float sz, float f, float[] c, long t) {
        float R = sz * 2.0f * (1 - 0.7f * f);
        String ring = ModArt.ready("fx_ring_double") != null ? "fx_ring_double" : "fx_ring";
        ModFx.spr(ring, ps.position.x, ps.position.y, R, R, (t / 6.0f) % 360, c[0], c[1], c[2], 0.3f + 0.45f * f, true);
    }

    // ---------------- faction skills (Kre'tari dimension shift): the same cast sequence when the player's Large hull shifts
    private static boolean wasShift;
    private static long fcastAt;
    private static float[] fcastCol;

    /** ModSkill.drawOver: ring converges, flash, ring blast and banner as a Large Kre'tari hull enters its shift. */
    static void factionCast(PlayerShip ps) {
        boolean sh = ModDimension.shifted(ps);
        if (sh && !wasShift && ModScars.cls(ps) >= 3 && ModVfx.quality() != ModVfx.LOW) {
            fcastAt = System.currentTimeMillis();
            fcastCol = factionCol(ps, COL[BURST]);
            flash(fcastCol, 0.3f);
            cutIn(ps, ModLang.tr("DIMENSION SHIFT"), fcastCol);
            float sz = size(ps);
            ModVfx.particleRing("fx_ring_double", ps.position.x, ps.position.y, sz * 0.4f, sz * 2.4f, 520, fcastCol, 0.8f);
        }
        wasShift = sh;
        long a = System.currentTimeMillis() - fcastAt;
        if (fcastCol != null && a >= 0 && a < 350) chargeRing(ps, size(ps), Math.min(1, 0.5f + a / 700f), fcastCol, System.currentTimeMillis());
    }

    /** Full-screen additive flash on a cast (alpha decays over FLASH_MS). */
    static void flash(float[] col, float alpha) {
        if (ModVfx.quality() == ModVfx.LOW) return;
        flr = col[0]; flg = col[1]; flb = col[2];
        fa = ModVfx.quality() == ModVfx.HIGH ? alpha : alpha * 0.6f;
        flashAt = SystemClock.uptimeMillis();
    }

    private static final ModFx.Sprite H = new ModFx.Sprite();
    private static final Vector2 hp = new Vector2();

    private static void quad(GL10 gl, Texture t, float x, float y, float w, float h, float rot, float r, float g, float b, float al, boolean add,
                             float u0, float v0, float u1, float v1, boolean flat) {
        if (t == null || al <= 0.01f) return;
        H.myTexture = t;
        H.w = w; H.h = h;
        H.additive = add;
        H.u0 = u0; H.v0 = v0; H.u1 = u1; H.v1 = v1;
        H.repeatT = false;
        H.flat = flat;
        H.edgeA = null;
        hp.set(x, y);
        H.draw(gl, hp, rot, true, Math.min(1, al), r, g, b, true, false);
    }

    /** ModIntro.draw (GameRenderer.drawHud, GL thread): the flash, then the banner. */
    static void drawHud(GL10 gl) {
        long fa0 = flashAt, ca0 = cutAt;
        if (fa0 == 0 && ca0 == 0) return;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode || ObjectRegistry.INSTANCE.config.hideHud) return;
            long now = SystemClock.uptimeMillis();
            float W = GameRenderer.screenMidWidthX * 2, Hh = GameRenderer.screenMidWidthY * 2;
            Texture solid = ModArt.texture("fx_core");
            gl.glEnable(0x0BE2);
            // cast flash: a flat full-screen quad (centre of fx_core is fully opaque)
            if (fa0 != 0) {
                long age = now - fa0;
                if (age >= FLASH_MS || age < 0) flashAt = 0;
                else {
                    float al = fa * (1 - age / (float) FLASH_MS);
                    quad(gl, solid, W / 2, Hh / 2, W * 1.1f, Hh * 1.1f, 0, flr, flg, flb, al, true, 0.47f, 0.47f, 0.53f, 0.53f, true);
                }
            }
            if (ca0 != 0) {
                long age = now - ca0;
                if (age >= CUT_MS || age < 0) cutAt = 0;
                else banner(gl, age, W, Hh, solid);
            }
        } catch (Throwable t) {
            flashAt = 0;
            cutAt = 0;
        } finally {
            try { gl.glBlendFunc(GL10.GL_SRC_ALPHA, GL10.GL_ONE_MINUS_SRC_ALPHA); } catch (Throwable t) { /* ignore */ }
        }
    }

    private static void banner(GL10 gl, long age, float W, float Hh, Texture solid) {
        // slide in (0-180 ms, ease-out), hold, slide out to the right (880-1150 ms)
        float slide;
        if (age < 180) { float f = age / 180.0f; slide = -(1 - f) * (1 - f) * W * 1.2f; }
        else if (age < 880) slide = (age - 180) * 0.04f;   // a slow drift while it holds
        else { float f = (age - 880) / (float) (CUT_MS - 880); slide = 28 + f * f * W * 1.2f; }
        float fade = age > CUT_MS - 200 ? (CUT_MS - age) / 200.0f : 1;
        float bh = Math.max(90, Hh * 0.17f);
        float cy = Hh * 0.64f, cx = W / 2 + slide;
        float rot = -4;
        // band: dark alpha body, coloured additive edges
        quad(gl, solid, cx, cy, W * 1.4f, bh, rot, 0.03f, 0.05f, 0.09f, 0.72f * fade, false, 0.47f, 0.47f, 0.53f, 0.53f, true);
        float ex = (float) Math.sin(Math.toRadians(-rot)) * bh / 2;   // edge offset follows the band's tilt
        quad(gl, solid, cx - ex, cy + bh / 2, W * 1.4f, 4, rot, cr, cg, cb, 0.95f * fade, true, 0.47f, 0.47f, 0.53f, 0.53f, true);
        quad(gl, solid, cx + ex, cy - bh / 2, W * 1.4f, 4, rot, cr, cg, cb, 0.95f * fade, true, 0.47f, 0.47f, 0.53f, 0.53f, true);
        Texture glow = ModArt.texture("fx_glow");
        // portrait: the hull's own art, nose to the right, over a glow in the skill colour
        float px = cx - W * 0.24f, ps = bh * 1.7f;
        quad(gl, glow, px, cy, ps * 1.5f, ps * 0.9f, 0, cr, cg, cb, 0.55f * fade, true, 0, 0, 1, 1, false);
        Texture t = cutTex;
        if (t != null) {
            float asp = Math.max(0.3f, Math.min(3, cutAspect));
            float hw = ps, hh = ps / asp;
            if (hh > ps) { hh = ps; hw = ps * asp; }
            quad(gl, t, px, cy, hw, hh, -90, 1, 1, 1, fade, false, 0, 1, 1, 0, false);
        }
        // name and hull line
        String n = cutName, s = cutSub;
        int tx = Math.round(cx - W * 0.06f);
        if (n != null && GameRenderer.glTextLarge != null) {
            GameRenderer.drawText(gl, n, tx, Math.round(cy - 6), Math.min(1, fade), Math.min(1, cr * 0.4f + 0.6f), Math.min(1, cg * 0.4f + 0.6f), Math.min(1, cb * 0.4f + 0.6f), true, TextSize.LARGE);
            restore(gl);
        }
        if (s != null && s.length() > 0 && GameRenderer.glTextNormal != null) {
            GameRenderer.drawText(gl, s, tx, Math.round(cy - bh * 0.36f), Math.min(1, fade * 0.9f), 0.75f, 0.82f, 0.95f, true, TextSize.NORMAL);
            restore(gl);
        }
    }

    private static void restore(GL10 gl) {
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY);   // the HUD text path leaves its own state behind (ModPrologue)
        gl.glEnable(0x0BE2);
        gl.glBlendFunc(GL10.GL_SRC_ALPHA, GL10.GL_ONE_MINUS_SRC_ALPHA);
    }

    // ================================================================== item 4: skill button with the cooldown ring
    private static java.lang.ref.WeakReference<SkillButton> btn;
    private static java.lang.ref.WeakReference<Activity> uiAct;

    /** ModScroll.attach (CommonActivity.onResume) for the game activity, beside the DOOMSDAY button. */
    public static void attachUi(final Activity act) {
        try {
            if (!act.getClass().getName().endsWith(".Main")) return;
            if (btn != null && btn.get() != null && uiAct != null && uiAct.get() == act) return;
            final float d = act.getResources().getDisplayMetrics().density;
            final SkillButton bt = new SkillButton(act, d);
            bt.setVisibility(View.GONE);
            bt.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (skipCut()) return;   // FX batch 3: a tap while the banner shows skips it
                    request = true;
                }
            });
            int s = (int) (62 * d);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(s, s, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            // bottom row, 150 dp right of centre: clear of the hull (screen centre), the DOOMSDAY button and the fire stick
            // (emulator run sc-vfx6: at 108 dp above centre it sat on the player's hull)
            lp.bottomMargin = (int) (24 * d);
            lp.leftMargin = (int) (150 * d);   // CENTER_HORIZONTAL shifts by the full margin (300 dp put it on the fire stick, run sc-shots-player)
            act.addContentView(bt, lp);
            btn = new java.lang.ref.WeakReference<SkillButton>(bt);
            uiAct = new java.lang.ref.WeakReference<Activity>(act);
            final Handler h = new Handler(Looper.getMainLooper());
            h.post(new Runnable() {
                public void run() {
                    if (act.isFinishing() || btn == null || btn.get() != bt) return;
                    try {
                        boolean vis = show && System.currentTimeMillis() - lastTick < 700 && ModTitan.inGame();
                        if ((bt.getVisibility() == View.VISIBLE) != vis) bt.setVisibility(vis ? View.VISIBLE : View.GONE);
                        if (vis) bt.update(uiSkill, uiState, uiFrac, uiSec);
                    } catch (Throwable t) {
                        // UI is cosmetic
                    }
                    h.postDelayed(this, 100);
                }
            });
        } catch (Throwable t) {
            // no button: the skill stays unavailable
        }
    }

    /** Round button: the Gemini skill icon, a cooldown sweep and seconds while cooling, a coloured ring when ready. */
    static final class SkillButton extends View {
        private final float d;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final RectF r = new RectF();
        private final Bitmap[] icons = new Bitmap[ICON.length];
        private final boolean[] tried = new boolean[ICON.length];
        private int skill = NONE, st = -1, sec = -1;
        private float frac = -1;

        SkillButton(Context c, float d) {
            super(c);
            this.d = d;
            setContentDescription(ModLang.tr("Skill"));
        }

        void update(int k, int s, float f, int sc) {
            if (k == skill && s == st && Math.abs(f - frac) < 0.004f && sc == sec) return;
            skill = k; st = s; frac = f; sec = sc;
            invalidate();
        }

        private Bitmap icon(int k) {
            if (k < 0 || k >= ICON.length) return null;
            if (!tried[k]) {
                tried[k] = true;
                java.io.InputStream in = null;
                try {
                    in = ModArt.open(getContext(), ICON[k]);
                    icons[k] = BitmapFactory.decodeStream(in);
                } catch (Throwable t) {
                    icons[k] = null;
                } finally {
                    try { if (in != null) in.close(); } catch (Throwable t) { /* ignore */ }
                }
            }
            return icons[k];
        }

        @Override
        protected void onDraw(Canvas c) {
            if (skill < 0) return;
            float w = getWidth(), h = getHeight(), pad = 3 * d;
            float[] col = COL[skill];
            int rgb = Color.rgb((int) (col[0] * 255), (int) (col[1] * 255), (int) (col[2] * 255));
            r.set(pad, pad, w - pad, h - pad);
            p.setStyle(Paint.Style.FILL);
            p.setColor(0xB0101820);
            c.drawOval(r, p);
            Bitmap ic = icon(skill);
            boolean ready = st == READY;
            if (ic != null) {
                p.setAlpha(ready || st != COOL ? 255 : 140);
                RectF ir = new RectF(r);
                ir.inset(3 * d, 3 * d);
                c.drawBitmap(ic, null, ir, p);
                p.setAlpha(255);
            }
            p.setStyle(Paint.Style.STROKE);
            if (st == COOL) {
                // dark sweep over the part still cooling, then the progress arc
                p.setStyle(Paint.Style.FILL);
                p.setColor(0x99000000);
                c.drawArc(r, -90 + 360 * frac, 360 * (1 - frac), true, p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(3 * d);
                p.setColor(0xFF4A5560);
                c.drawOval(r, p);
                p.setColor(rgb);
                c.drawArc(r, -90, 360 * frac, false, p);
                p.setStyle(Paint.Style.FILL);
                p.setColor(Color.WHITE);
                p.setTextAlign(Paint.Align.CENTER);
                p.setTextSize(15 * d);
                p.setFakeBoldText(true);
                p.setShadowLayer(3 * d, 0, 0, Color.BLACK);
                c.drawText(String.valueOf(sec), w / 2, h / 2 + 5 * d, p);
                p.clearShadowLayer();
            } else {
                p.setStrokeWidth((ready ? 3.5f : 5) * d);
                p.setColor(rgb);
                c.drawOval(r, p);
            }
        }
    }

    // ================================================================== hull skill text (shop / fitting), EN + ES
    static String text(int k) {
        if (k == BURST) {
            return ModLang.fmt("<b>Overload Burst</b> (skill button): a {0} s charge, then a ring blast {1} wide around the ship: it destroys enemy shots and missiles inside it, deals {2} s of your laser damage to every enemy in it (titans, flagships, capitals and bosses take at most {3}% of their hull), silences their guns for {4} s and throws light ships back. Cooldown: {5} s.",
                sec(TELE_MS[k]), Math.round(BURST_RADIUS * 2), dec(BURST_DPS_SEC), dec(BIG_PCT_BURST * 100), sec(BURST_SILENCE_MS), COOL_MS[k] / 1000);
        }
        if (k == BARRAGE) {
            return ModLang.fmt("<b>Lock-On Barrage</b> (skill button): paints up to {0} enemies within {1} over {2} s, then fires {3} homing missiles at each. Each missile deals {4}x your missile damage (titans, flagships, capitals and bosses take at most {5}% of their hull per missile). Cooldown: {6} s.",
                BARRAGE_TARGETS, Math.round(BARRAGE_RANGE), sec(TELE_MS[k]), BARRAGE_PER_TARGET, dec(BARRAGE_MISSILE_X), dec(BIG_PCT_MISSILE * 100), COOL_MS[k] / 1000);
        }
        if (k == BULWARK) {
            return ModLang.fmt("<b>Bulwark Field</b> (skill button): after a {0} s deploy, places a shield dome {1} wide for {2} s. While your ship stays inside it, enemy hits deal {3}% less damage. Cooldown: {4} s.",
                sec(TELE_MS[k]), Math.round(BULWARK_RADIUS * 2), BULWARK_MS / 1000, Math.round((1 - BULWARK_TAKEN) * 100), COOL_MS[k] / 1000);
        }
        return "";
    }

    private static String sec(int ms) {
        return ms % 1000 == 0 ? String.valueOf(ms / 1000) : dec(ms / 1000f);
    }

    private static String dec(float v) {
        if (v == Math.round(v)) return String.valueOf(Math.round(v));
        String s = String.format(java.util.Locale.US, "%.1f", v);
        if (s.endsWith(".0")) s = s.substring(0, s.length() - 2);
        if (Math.abs(v * 10 - Math.round(v * 10)) > 0.001f) s = String.format(java.util.Locale.US, "%.2f", v);
        return ModLang.spanish() ? s.replace('.', ',') : s;
    }
}
