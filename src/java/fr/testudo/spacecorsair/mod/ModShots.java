package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.projectiles.EnergyLaser;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.station.Station;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v60 weapon shots as projectile effects (owner picks 2026-11-30 on the preview page; spec
 * space-corsair/proposals/weapon-shots.md). Replaces the shot bodies (family bolts, faction shot art, flagship shells,
 * Gemini shot sprites) and the ModVfx halo / tail / muzzle / impact layers with an effect per weapon:
 *   railgun: a line that grows from the muzzle and fades after the hit (no slug); autocannon: tracer dashes, every third
 *   brighter; Reaver flak: small dark shell, bursts into a cone of hot streaks; Kre'tari spines: green needles with acid
 *   mist, sizzling acid on the hull; artillery: small dense shell with a smoke trail, big blast; blaster: fuzzy plasma
 *   ball with crackles; Solar Lance: the path flashes, then a bright point runs down it; disintegrator: one continuous
 *   beam that thickens, goes white-hot and shifts to violet with the ramp; arc: lightning from the muzzle to the shot;
 *   stock lasers: a beam that grows from the muzzle and fades; missiles: small shaded body (NPCs, missileBody) +
 *   exhaust flame + ion trail; Phoenix Lance: flames licking off the stream. The player's Shrapnel Flak bursts near an
 *   enemy too (ModEnemyGuns, same total damage).
 * Size tiers (owner option B): Small basic; Medium adds lingering trails and bigger impacts; Large (ModVfx.fancy:
 * battleship/titan/capital at stage 4-5, NPC titans, capital flagships; stage 4 fainter) adds a charge-up glow on slow
 * guns, a heavier muzzle, light across the screen and artillery screen shake.
 * Visual quality: Low = shot bodies only; Medium = Medium-size trails and impacts at reduced strength, no charge or
 * screen light; High = everything.
 * Visual only (except the artillery kick and the player flak burst): damage, speed, range and hit timing are untouched. Everything is wrapped: an error skips the effect.
 */
public final class ModShots {
    private ModShots() {}

    static final int RAIL = 0, AUTO = 1, FLAK = 2, SPINES = 3, ARTY = 4, BLASTER = 5, LANCE = 6, DISINT = 7, ARC = 8, LASER = 9, BIT = 10;
    static final String[] NAME = {"rail", "auto", "flak", "spines", "arty", "blaster", "lance", "disint", "arc", "laser", "bit"};
    static final float[] SCALE = {1.0f, 1.5f, 2.4f};
    static final long LINE_FADE = 150, LINGER_M = 300, LINGER_L = 600, CHARGE_MS = 380;

    // ================================================================== tracked shots
    static final class Shot {
        Projectile p;
        Element sender;
        int cat, tier, n;
        float k, s, r, g, b, ox, oy, sx, sy, lx, ly;
        long t0;
        boolean hit;
    }

    private static final IdentityHashMap<Projectile, Shot> live = new IdentityHashMap<Projectile, Shot>();
    private static final ArrayList<Shot> list = new ArrayList<Shot>();
    private static final ArrayList<Shot> spare = new ArrayList<Shot>();
    static final int MAX_LIVE = 600;
    private static final WeakHashMap<Element, int[]> count = new WeakHashMap<Element, int[]>();

    /** Test/ADB log counters per category (emulator video run). */
    static final int[] seen = new int[11];

    static int quality() {
        return ModVfx.quality();
    }

    private static boolean mapMode() {
        try {
            return ObjectRegistry.INSTANCE.game.mapMode;
        } catch (Throwable t) {
            return true;
        }
    }

    static boolean near(float x, float y, float pad) {
        PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
        if (ps == null) return true;
        float r = ModView.radius() / ModView.INSIDE + pad;
        return Math.abs(ps.position.x - x) < r * 1.8f && Math.abs(ps.position.y - y) < r * 1.8f;
    }

    /** 0 small, 1 medium, 2 large (fancy); out[0] = fancy strength for large. */
    static int tierOf(Element e, float[] out) {
        out[0] = 0;
        if (e == null) return 0;
        float k = ModVfx.fancyLive(e);   // FX batch 0: Medium size tier while load drops the Large-only layers
        if (k > 0) { out[0] = k; return 2; }
        try {
            if (e instanceof PlayerShip) {
                PlayerShip ps = (PlayerShip) e;
                if (ps.shipSpec == null) return 0;
                ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
                int c = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
                return c == ModShips.CRUISER || c == ModShips.BATTLECRUISER || c == ModShips.BATTLESHIP || c == ModShips.CAPITAL
                    || c == ModShips.TITAN ? 1 : 0;
            }
            if (e instanceof Station) return 1;
            if (Mod.isDrone(e)) return 0;
            return ModWreck.sizeClass(e) >= 2 ? 1 : 0;
        } catch (Throwable t) {
            return 0;
        }
    }

    /** Weapon look of a shot, -1 = not ours (Phoenix Lance bolts; alien shots are other Projectile classes).
     *  An EnergyBullet with no mod family is a stock gun (player starter guns, pirates): the stock laser look. */
    static int catOf(Projectile p) {
        if (p == null) return -1;
        if (p instanceof EnergyLaser) return LASER;
        if (!(p instanceof EnergyBullet)) return -1;
        if (ModLance.isLance(p)) return -1;
        if (ModEnemyGuns.isBit(p)) return BIT;
        int fam = ModWeapons.familyOf(p);
        if (fam < 0) return LASER;
        int f = factionOf(p.sender);
        switch (fam) {
            case ModWeapons.RAIL: return RAIL;
            case ModWeapons.ARTY: return ARTY;
            case ModWeapons.DISINT: return DISINT;
            case ModWeapons.ARC: return ARC;
            case ModWeapons.AUTO: {
                if (f == ModEnemyGuns.REAVER) return FLAK;
                if (f == ModEnemyGuns.KRETARI) return SPINES;
                int rs = playerReskin(p.sender);
                return rs == 0 ? FLAK : rs == 2 ? SPINES : AUTO;
            }
            case ModWeapons.BLAST: {
                if (f == ModEnemyGuns.HELION) return LANCE;
                return playerReskin(p.sender) == 1 ? LANCE : BLASTER;
            }
            default: return LASER;
        }
    }

    private static int playerReskin(Element s) {
        if (!(s instanceof PlayerShip)) return -1;
        return ModWeapons.reskinOf(((PlayerShip) s).laserSpec);
    }

    /** ModCapitals.FACTIONS index of an NPC shooter (flagships, faction ships, police, stations), -1 = none. */
    static int factionOf(Element s) {
        if (s == null || s.isPlayer) return -1;
        try {
            ModCapitals.Cap cap = ModCapitals.cap(s);
            if (cap != null && cap.f != null) {
                for (int i = 0; i < ModCapitals.FACTIONS.length; i++) if (ModCapitals.FACTIONS[i] == cap.f) return i;
                return -1;
            }
            int[] w = ModEnemyGuns.shooter(s);
            return w != null && w.length > 0 ? w[0] : -1;
        } catch (Throwable t) {
            return -1;
        }
    }

    private static final float[] kTmp = new float[1];

    private static Shot track(Projectile p, int cat, boolean muzzle) {
        Shot s = live.get(p);
        boolean listed = s != null;   // a pooled projectile fired again: same Shot, already in the list
        if (s != null) {
            if (!muzzle) return s;
        } else if (live.size() >= MAX_LIVE) {
            return null;
        }
        if (s == null) s = spare.isEmpty() ? new Shot() : spare.remove(spare.size() - 1);
        s.p = p;
        s.sender = p.sender;
        s.cat = cat;
        s.tier = tierOf(p.sender, kTmp);
        s.k = s.tier == 2 ? kTmp[0] : 0;
        s.s = SCALE[s.tier] * (s.tier == 2 ? 0.8f + 0.2f * s.k : 1.0f);
        s.ox = s.lx = p.position.x;
        s.oy = s.ly = p.position.y;
        s.sx = p.sender != null ? p.sender.position.x : s.ox;
        s.sy = p.sender != null ? p.sender.position.y : s.oy;
        s.t0 = System.currentTimeMillis();
        s.hit = false;
        if (p instanceof EnergyBullet) {
            EnergyBullet e = (EnergyBullet) p;
            s.r = col(e.r); s.g = col(e.g); s.b = col(e.b);
        } else {
            s.r = 1.0f; s.g = 0.35f; s.b = 0.3f;   // stock enemy laser red
        }
        int[] c = p.sender == null ? null : count.get(p.sender);
        if (p.sender != null && c == null) { c = new int[1]; count.put(p.sender, c); }
        s.n = c == null ? 0 : c[0]++;
        live.put(p, s);
        if (!listed) list.add(s);
        if (cat >= 0 && cat < seen.length) seen[cat]++;
        return s;
    }

    private static float col(float c) {
        return c <= 0.05f ? 0.05f : Math.min(1, c);
    }

    // ================================================================== hooks
    /** ModPolice.factionGuns (after the swaps, before ModVfx.spawned): start tracking new shots, muzzle effects. */
    static void spawned(java.util.List<?> toAdd) {
        if (toAdd == null || toAdd.isEmpty()) return;
        try {
            long t = System.currentTimeMillis();
            if (t - drawnAt > 500 && list.size() > 100) { prune(t); drawnAt = t; }
            boolean map = mapMode();
            for (int i = 0; i < toAdd.size(); i++) {
                Object o = toAdd.get(i);
                if (!(o instanceof Projectile)) continue;
                Projectile p = (Projectile) o;
                int cat = catOf(p);
                if (cat < 0) continue;
                Shot s = track(p, cat, true);
                if (s != null && !map && cat == LANCE && quality() == ModVfx.LOW && near(s.ox, s.oy, 200)) lancePath(s);   // the flight look itself
                if (s == null || map || quality() == ModVfx.LOW || cat == BIT) continue;
                if (!near(s.ox, s.oy, 200)) continue;
                if (budgetMuzzle-- <= 0) continue;
                muzzle(s);
                if (s.tier == 2 && quality() == ModVfx.HIGH && (cat == RAIL || cat == ARTY || cat == LANCE || cat == ARC)) gun(s);
            }
        } catch (Throwable t) {
            // stock look this frame
        }
    }

    /** True when ModShots draws this projectile's muzzle (ModVfx.spawned then skips its own flash). */
    static boolean owns(Object o) {
        return o instanceof Projectile && live.containsKey(o);
    }

    /** ModTitan.bullet (EnergyBullet.getDrawableObject) and the EnergyLaser hook: draws the shot, returns ModFx.EMPTY. */
    static Drawable bullet(Projectile p) {
        try {
            if (p == null) return null;
            if (p.removed) return live.containsKey(p) ? ModFx.EMPTY : null;   // hit this frame: no stock sprite flash
            Shot s = live.get(p);
            if (s == null) {
                int cat = catOf(p);
                if (cat < 0) return null;
                s = track(p, cat, false);
                if (s == null) return null;
            }
            s.lx = p.position.x;
            s.ly = p.position.y;
            if (mapMode()) return ModFx.EMPTY;
            if (!near(s.lx, s.ly, 400)) return ModFx.EMPTY;
            body(s);
            return ModFx.EMPTY;
        } catch (Throwable t) {
            return null;
        }
    }

    /** Hook: EnergyLaser.getDrawableObject (hooks61_shots). Null keeps the stock sprite. */
    public static Drawable laser(Projectile p) {
        return bullet(p);
    }

    /** Hook: EnergyLaser.onImpactWithElement (hooks61_shots), before the stock red particles. */
    public static boolean laserHit(Projectile p, Element target) {
        // true = the stock red particles are skipped (hooks62_laserhit); Low quality keeps them
        return impact(p, target) && quality() != ModVfx.LOW && !mapMode();
    }

    /** ModWeapons.onImpact (every EnergyBullet hit): true = drawn here (ModVfx.impact skipped). */
    static boolean impact(Projectile p, Element target) {
        try {
            Shot s = p == null ? null : live.get(p);
            if (s == null) {
                int cat = catOf(p);
                if (cat < 0) return false;
                s = track(p, cat, false);
                if (s == null) return false;
            }
            s.hit = true;
            float x = p.position.x, y = p.position.y;
            s.lx = x;
            s.ly = y;
            if (quality() == ModVfx.LOW || mapMode() || !near(x, y, 200)) { endLine(s, x, y); return true; }
            endLine(s, x, y);
            if (budgetImpact-- <= 0) return true;
            hit(s, target, x, y);
        } catch (Throwable t) {
            return false;   // the ModVfx impact instead
        }
        return true;
    }

    // ================================================================== bodies
    private static float ux, uy, ang;

    private static void dir(Projectile p) {
        float vx = p.speed.x, vy = p.speed.y;
        float v = (float) Math.sqrt(vx * vx + vy * vy);
        if (v < 0.0001f) { ux = 0; uy = -1; }
        else { ux = vx / v; uy = vy / v; }
        ang = (float) Math.toDegrees(Math.atan2(uy, ux)) - 90.0f;
    }

    static float hot(float c, float t) {
        return c + (1 - c) * t;
    }

    /** A soft coloured band with a hot core from (x1,y1) to (x2,y2). */
    static void line(float x1, float y1, float x2, float y2, float w, float r, float g, float b, float a, boolean glow) {
        if (glow) ModFx.strip("fx_beam", x1, y1, x2, y2, w * 3.2f, r, g, b, 0.42f * a, true);
        ModFx.strip("fx_beamcore", x1, y1, x2, y2, w, hot(r, 0.6f), hot(g, 0.6f), hot(b, 0.6f), a, true);
    }

    private static final float[] bx = new float[16], by = new float[16];

    /** Jagged lightning (redrawn every call, so it flickers). */
    static void bolt(float x1, float y1, float x2, float y2, float amp, float w, float r, float g, float b, float a, boolean glow) {
        float dx = x2 - x1, dy = y2 - y1;
        float d = (float) Math.sqrt(dx * dx + dy * dy);
        if (d < 2) return;
        int n = Math.max(3, Math.min(12, Math.round(d / 70)));
        float nx = -dy / d, ny = dx / d;
        bx[0] = x1; by[0] = y1;
        for (int i = 1; i < n; i++) {
            float t = i / (float) n, o = ModFx.rnd(-amp, amp);
            bx[i] = x1 + dx * t + nx * o;
            by[i] = y1 + dy * t + ny * o;
        }
        bx[n] = x2; by[n] = y2;
        for (int i = 0; i < n; i++) line(bx[i], by[i], bx[i + 1], by[i + 1], w, r, g, b, a, glow);
        if (glow && n > 3 && Math.random() < 0.45) {
            int i = 1 + (int) (Math.random() * (n - 2));
            float L = d * ModFx.rnd(0.12f, 0.28f), an = (float) Math.atan2(dy, dx) + ModFx.rnd(-1.0f, 1.0f);
            line(bx[i], by[i], bx[i] + (float) Math.cos(an) * L, by[i] + (float) Math.sin(an) * L, w * 0.6f, r, g, b, a * 0.7f, false);
        }
    }

    private static void body(Shot s) {
        Projectile p = s.p;
        dir(p);
        float x = s.lx, y = s.ly, k = s.s, r = s.r, g = s.g, b = s.b;
        boolean low = quality() == ModVfx.LOW;
        boolean extra = !low && budgetTrail > 0;
        long age = System.currentTimeMillis() - s.t0;
        switch (s.cat) {
            case RAIL:
                line(s.ox, s.oy, x, y, 5 * k, r, g, b, 0.95f, !low);
                if (!low) ModFx.spr("fx_core", x, y, 22 * k, 22 * k, 0, 1, 1, 1, 1, true);
                break;
            case AUTO: {
                boolean tr = s.n % 3 == 0;
                float L = (tr ? 64 : 28) * k;
                line(x - ux * L, y - uy * L, x, y, (tr ? 4.5f : 3) * k, r, g, b, tr ? 1.0f : 0.6f, tr && !low);
                break;
            }
            case FLAK:
                ModFx.spr("fx_core", x, y, 13 * k, 13 * k, 0, 0.16f, 0.13f, 0.11f, 0.95f, false);
                ModFx.spr("fx_core", x + ux * 5 * k, y + uy * 5 * k, 10 * k, 10 * k, 0, 1.0f, 0.65f, 0.3f, 1, true);
                if (extra && (s.n & 1) == 0 && (age / 50 & 1) == 0) {
                    budgetTrail--;
                    ModFx.part("fx_smoke", x, y, 0, 0, 450, 6 * k, 22 * k, 0.45f, 0.42f, 0.4f, 0.28f, false, false);
                }
                break;
            case BIT:
                line(x - ux * 34 * k, y - uy * 34 * k, x, y, 2.6f * k, 1.0f, 0.7f, 0.35f, 0.9f, false);
                break;
            case SPINES:
                line(x - ux * 24 * k, y - uy * 24 * k, x, y, 3 * k, r, g, b, 0.95f, !low);
                if (extra && Math.random() < 0.5) {
                    budgetTrail--;
                    ModFx.part("fx_glow", x, y, 0, 0, 380, 8 * k, 26 * k, r, g, b, 0.22f, true, false);
                }
                break;
            case ARTY:
                ModFx.spr("fx_bolt", x, y, 10 * k, 22 * k, ang, 0.22f, 0.22f, 0.24f, 1, false);
                ModFx.spr("fx_core", x - ux * 10 * k, y - uy * 10 * k, 15 * k, 15 * k, 0, hot(r, 0.35f), hot(g, 0.35f), hot(b, 0.35f), 1, true);
                if (!low) ModFx.spr("fx_glow", x - ux * 10 * k, y - uy * 10 * k, 34 * k, 34 * k, 0, r, g, b, 0.5f, true);
                if (extra) {
                    budgetTrail--;
                    ModFx.part("fx_smoke", x - ux * 12 * k, y - uy * 12 * k, ModFx.rnd(-15, 15), ModFx.rnd(-15, 15), 1300, 10 * k, 46 * k, 0.5f, 0.48f, 0.46f, 0.38f, false, false);
                }
                break;
            case BLASTER: {
                ModFx.spr("fx_glow", x, y, 36 * k, 36 * k, 0, r, g, b, 0.85f, true);
                float f = ModFx.rnd(0.8f, 1.15f);
                ModFx.spr("fx_core", x, y, 13 * k * f, 13 * k * f, 0, hot(r, 0.5f), hot(g, 0.5f), hot(b, 0.5f), 1, true);
                if (!low && Math.random() < 0.5) {
                    float a = (float) (Math.random() * Math.PI * 2);
                    bolt(x, y, x + (float) Math.cos(a) * 20 * k, y + (float) Math.sin(a) * 20 * k, 4 * k, 1.2f * k, r, g, b, 0.8f, false);
                }
                break;
            }
            case LANCE:
                ModFx.spr("fx_core", x, y, 17 * k, 17 * k, 0, 1, 1, 1, 1, true);
                if (!low) ModFx.spr("fx_glow", x, y, 44 * k, 44 * k, 0, r, g, b, 0.6f, true);
                break;
            case DISINT:
                ModFx.spr("fx_core", x, y, 9 * k, 9 * k, 0, hot(r, 0.4f), hot(g, 0.4f), hot(b, 0.4f), 0.9f, true);   // the beam is drawn by draw()
                break;
            case ARC:
                if (low) line(s.ox, s.oy, x, y, 2 * k, r, g, b, 0.7f, false);
                else bolt(s.ox, s.oy, x, y, 22 * k, 2.4f * k, r, g, b, 0.95f, true);
                if (!low) ModFx.spr("fx_glow", x, y, 36 * k, 36 * k, 0, r, g, b, 0.7f, true);
                break;
            case LASER:
            default: {
                float fade = Math.max(0, 1 - age / 500.0f);
                line(s.ox, s.oy, x, y, 3 * k, r, g, b, 0.25f + 0.6f * fade, !low);
                ModFx.spr("fx_core", x, y, 11 * k, 11 * k, 0, hot(r, 0.5f), hot(g, 0.5f), hot(b, 0.5f), 1, true);
                break;
            }
        }
    }

    // ================================================================== muzzle
    /** Solar Lance, owner pick C: the whole path flashes as it fires (range = speed per 10 ms x lifetime), every quality. */
    private static void lancePath(Shot s) {
        Projectile p = s.p;
        dir(p);
        float v = (float) Math.sqrt(p.speed.x * p.speed.x + p.speed.y * p.speed.y);
        float len = Math.min(4000, v * p.lifeTimeInMilli / 10.0f);
        if (len > 20) ghost(G_LINE, s.ox, s.oy, s.ox + ux * len, s.oy + uy * len, 3 * s.s, s.r, s.g, s.b, 0.55f, 170, null);
    }

    /** Artillery, owner pick A "the ship kicks back": a small push against the firing direction, less for bigger hulls.
     *  Stations and titans hold still. */
    private static void kick(Shot s) {
        Element e = s.sender;
        if (e == null || e.speed == null || e instanceof Station || ModTitan.isTitanClass(e)) return;
        if (e instanceof PlayerShip && e != ObjectRegistry.INSTANCE.playerShip) return;   // a linked player's stand-in: its own game kicks it
        float kv = s.tier == 2 ? 0.35f : s.tier == 1 ? 0.5f : 0.7f;
        e.speed.x -= ux * kv;
        e.speed.y -= uy * kv;
    }

    private static void muzzle(Shot s) {
        Projectile p = s.p;
        dir(p);
        float x = s.ox, y = s.oy, k = s.s, r = s.r, g = s.g, b = s.b;
        float big = s.tier == 2 ? s.k : 0;
        switch (s.cat) {
            case RAIL:
                flash(x, y, 30 * k, r, g, b);
                ModFx.part("fx_ring", x, y, 0, 0, 240, 10 * k, 90 * k, r, g, b, 0.7f, true, true);
                break;
            case AUTO:
                ModFx.part("fx_core", x, y, 0, 0, 60, ModFx.rnd(14, 26) * k, 10 * k, hot(r, 0.4f), hot(g, 0.4f), hot(b, 0.4f), 0.95f, true, true);
                if (s.n % 3 == 0) {
                    float sg = (s.n & 4) == 0 ? 1 : -1;
                    ModFx.part("fx_spark", x - ux * 12, y - uy * 12, -uy * sg * ModFx.rnd(120, 220), ux * sg * ModFx.rnd(120, 220), 380, 9 * k, 5 * k, 1.0f, 0.9f, 0.65f, 0.7f, true, true);
                    ModFx.lastDrag(0.5f);
                }
                break;
            case FLAK:
                ModFx.part("fx_core", x, y, 0, 0, 70, 22 * k, 12 * k, hot(r, 0.3f), hot(g, 0.3f), hot(b, 0.3f), 0.9f, true, true);
                break;
            case SPINES:
                for (int i = 0; i < 2; i++)
                    ModFx.part("fx_glow", x, y, ux * ModFx.rnd(60, 160) + ModFx.rnd(-50, 50), uy * ModFx.rnd(60, 160) + ModFx.rnd(-50, 50), 450, 16 * k, 60 * k, r, g, b, 0.3f, true, true);
                break;
            case ARTY:
                flash(x, y, 60 * k, 1.0f, 0.78f, 0.55f);
                for (int i = 0; i < 8; i++) {
                    double a = i / 8.0 * Math.PI * 2;
                    float sp = ModFx.rnd(90, 140);
                    ModFx.part("fx_smoke", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 900, 14 * k, 60 * k, 0.55f, 0.53f, 0.5f, 0.5f, false, true);
                    ModFx.lastDrag(0.7f);
                }
                kick(s);
                if (big > 0 && s.sender == ObjectRegistry.INSTANCE.playerShip) ModQol.addShake(0.12f * k);   // Large only (size pick B)
                break;
            case BLASTER:
                for (int sg = -1; sg <= 1; sg += 2)
                    ModFx.part("fx_glow", x, y, -uy * sg * ModFx.rnd(90, 160), ux * sg * ModFx.rnd(90, 160), 360, 12 * k, 44 * k, r, g, b, 0.4f, true, true);
                break;
            case LANCE: {
                ModFx.part("fx_spark", x, y, 0, 0, 170, 70 * k, 120 * k, hot(r, 0.3f), hot(g, 0.3f), hot(b, 0.3f), 1, true, true);
                ModFx.part("fx_core", x, y, 0, 0, 120, 24 * k, 10 * k, 1, 1, 1, 0.9f, true, true);
                lancePath(s);
                break;
            }
            case DISINT:
                ModFx.part("fx_glow", x, y, 0, 0, 100, 20 * k, 26 * k, r, g, b, 0.5f, true, true);
                break;
            case ARC:
                emit(E_CRACKLE, null, x, y, 160, 40, r, g, b, k);
                ModFx.part("fx_core", x, y, 0, 0, 90, 30 * k, 16 * k, hot(r, 0.3f), hot(g, 0.3f), hot(b, 0.3f), 0.9f, true, true);
                break;
            case LASER:
            default:
                ModFx.part("fx_glow", x, y, 0, 0, 110, 30 * k, 56 * k, r, g, b, 0.85f, true, true);
                break;
        }
        if (big > 0) {
            // heavier muzzle + light across the screen (High only)
            ModFx.part("fx_glow", x, y, 0, 0, 260, 60 * k, 130 * k, r, g, b, 0.45f * big, true, true);
            if (quality() == ModVfx.HIGH && budgetLight-- > 0) {
                float R = ModView.radius() * 2.6f;
                ModFx.part("fx_glow", x, y, 0, 0, 180, R, R * 1.1f, r, g, b, 0.10f * big, true, true);
            }
        }
    }

    private static void flash(float x, float y, float s, float r, float g, float b) {
        ModFx.part("fx_core", x, y, 0, 0, 90, s, s * 0.4f, 1, 1, 1, 1, true, true);
        ModFx.part("fx_glow", x, y, 0, 0, 150, s * 1.6f, s * 2.6f, r, g, b, 0.7f, true, true);
    }

    // ================================================================== impacts
    private static void sparks(float x, float y, int n, float dx, float dy, float spread, float sp0, float sp1, float size, float life,
                               float r, float g, float b) {
        float base = (float) Math.atan2(dy, dx);
        for (int i = 0; i < n; i++) {
            float a = base + ModFx.rnd(-spread, spread), sp = ModFx.rnd(sp0, sp1);
            ModFx.part("fx_spark", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, life * ModFx.rnd(0.7f, 1.2f), size, size * 0.6f, r, g, b, 0.9f, true, true);
            ModFx.lastStretch(0.035f);
            ModFx.lastDrag(2.5f);
        }
    }

    private static void chips(float x, float y, int n, float dx, float dy, float spread, float size) {
        float base = (float) Math.atan2(dy, dx);
        for (int i = 0; i < n; i++) {
            float a = base + ModFx.rnd(-spread, spread), sp = ModFx.rnd(150, 520);
            ModFx.part("fx_core", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, ModFx.rnd(600, 1000), size, size, 0.42f, 0.44f, 0.48f, 1, false, true);
            ModFx.lastDrag(0.8f);
        }
    }

    private static void hit(Shot s, Element target, float x, float y) {
        dir(s.p);
        float k = s.s, r = s.r, g = s.g, b = s.b;
        boolean bigImp = s.tier >= 1 && quality() != ModVfx.LOW;   // v60b: Medium quality too (smaller boost)
        float bi = bigImp ? (quality() == ModVfx.HIGH ? 1.4f : 1.2f) : 1.0f;
        boolean large = s.tier == 2;
        switch (s.cat) {
            case RAIL: {
                ModFx.part("fx_core", x, y, 0, 0, 110, 36 * k * bi, 12 * k, 1, 1, 1, 1, true, true);
                ModFx.part("fx_glow", x, y, 0, 0, 200, 50 * k, 90 * k * bi, r, g, b, 0.6f, true, true);
                sparks(x, y, bigImp ? 10 : 6, ux, uy, 0.6f, 500, 1200, 3 * k, 280, hot(r, 0.6f), hot(g, 0.6f), hot(b, 0.6f));
                chips(x, y, bigImp ? 4 : 2, -ux, -uy, 1.0f, 4 * k);
                if (large && target != null) {   // punch-through: sparks out of the far side
                    float far = Math.max(60, ModWreck.sizeClass(target) >= 2 ? 160 : 70);
                    float fx = x + ux * far, fy = y + uy * far;
                    ModFx.part("fx_core", fx, fy, 0, 0, 100, 30 * k, 10 * k, 1, 1, 1, 0.9f * Math.max(0.5f, s.k), true, true);
                    sparks(fx, fy, 6, ux, uy, 0.35f, 700, 1500, 3 * k, 300, hot(r, 0.6f), hot(g, 0.6f), hot(b, 0.6f));
                }
                break;
            }
            case AUTO:
                sparks(x, y, 3, -ux, -uy, 1.2f, 200, 500, 2.4f * k, 180, hot(r, 0.5f), hot(g, 0.5f), hot(b, 0.5f));
                if (Math.random() < 0.5) chips(x, y, 1, -ux, -uy, 1.2f, 3 * k);
                if (bigImp) ModFx.part("fx_glow", x, y, 0, 0, 120, 20 * k, 40 * k, r, g, b, 0.5f, true, true);
                break;
            case FLAK:
            case BIT:
                sparks(x, y, s.cat == BIT ? 2 : 4, -ux, -uy, 1.0f, 200, 450, 2 * k, 160, 1.0f, 0.75f, 0.45f);
                ModFx.part("fx_core", x, y, 0, 0, 70, 14 * k * bi, 8 * k, 1.0f, 0.8f, 0.55f, 0.8f, true, true);
                break;
            case SPINES:
                for (int i = 0; i < 5; i++) {
                    float a = (float) Math.atan2(-uy, -ux) + ModFx.rnd(-1.3f, 1.3f), sp = ModFx.rnd(80, 260);
                    ModFx.part("fx_core", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, ModFx.rnd(300, 500), 7 * k, 3 * k, r, g, b, 0.9f, true, true);
                    ModFx.lastDrag(2);
                }
                ModFx.part("fx_glow", x, y, 0, 0, 220, 20 * k, 50 * k * bi, r, g, b, 0.6f, true, true);
                emit(E_SIZZLE, target, x, y, 2000, 110, r, g, b, k);   // the 2 s acid time
                break;
            case ARTY: {
                ModFx.part("fx_core", x, y, 0, 0, 140, 60 * k * bi, 30 * k, 1.0f, 0.94f, 0.82f, 1, true, true);
                ModFx.part("fx_glow", x, y, 0, 0, 340, 90 * k * bi, 170 * k * bi, r, g, b, 0.8f, true, true);
                ModFx.part("fx_ring", x, y, 0, 0, 380, 40 * k, 260 * k * bi, 1.0f, 0.75f, 0.47f, 0.75f, true, true);
                chips(x, y, 6, -ux, -uy, 1.6f, 6 * k);
                sparks(x, y, 7, -ux, -uy, 1.6f, 300, 900, 3 * k, 380, 1.0f, 0.75f, 0.43f);
                for (int i = 0; i < 3; i++) {
                    ModFx.part("fx_smoke", x, y, ModFx.rnd(-60, 60), ModFx.rnd(-60, 60), 1400, 30 * k, 110 * k, 0.43f, 0.41f, 0.38f, 0.45f, false, true);
                    ModFx.lastDrag(0.7f);
                }
                if (large) {
                    emit(E_FIRE, target, x, y, 1000, 60, r, g, b, k);   // fire keeps burning 1 s
                    PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
                    if (ps != null && Math.hypot(ps.position.x - x, ps.position.y - y) < ModView.radius() * 1.2f) ModQol.addShake(0.3f * Math.max(0.5f, s.k));
                }
                break;
            }
            case BLASTER:
                ModFx.part("fx_glow", x, y, 0, 0, 300, 20 * k, 70 * k * bi, r, g, b, 0.7f, true, true);
                for (int i = 0; i < 4; i++) {
                    float a = (float) Math.atan2(-uy, -ux) + ModFx.rnd(-1.2f, 1.2f), sp = ModFx.rnd(120, 300);
                    ModFx.part("fx_core", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 260, 6 * k, 3 * k, hot(r, 0.3f), hot(g, 0.3f), hot(b, 0.3f), 0.9f, true, true);
                    ModFx.lastDrag(2);
                }
                emit(E_MARK, target, x, y, 1200, 0, 0.8f, 1.0f, 0.6f, 26 * k);   // glowing burn mark
                break;
            case LANCE:
                emit(E_MARK, target, x, y, 1000, 0, 1.0f, 0.6f, 0.2f, 26 * k);    // molten spot
                for (int i = 0; i < 4; i++) {
                    float a = (float) Math.atan2(-uy, -ux) + ModFx.rnd(-1.0f, 1.0f), sp = ModFx.rnd(120, 280);
                    ModFx.part("fx_core", x, y, (float) Math.cos(a) * sp, (float) Math.sin(a) * sp, 420, 7 * k, 3 * k, 1.0f, 0.75f, 0.35f, 0.9f, true, true);
                    ModFx.lastDrag(1.5f);
                }
                ModFx.part("fx_ring", x - ux * 10 * k, y - uy * 10 * k, 0, 0, 330, 30 * k, 150 * k * bi, 0.63f, 0.82f, 1.0f, 0.55f, true, true);   // shield ripple
                ModFx.part("fx_spark", x, y, 0, 0, 170, 90 * k * bi, 130 * k, hot(r, 0.5f), hot(g, 0.5f), hot(b, 0.5f), 1, true, true);   // flare
                break;
            case DISINT: {
                float ramp = rampOf(s.sender);
                int n = 2 + Math.round(5 * ramp);
                for (int i = 0; i < n; i++) {
                    ModFx.part("fx_core", x + ModFx.rnd(-10, 10) * k, y + ModFx.rnd(-14, 14) * k, -ux * ModFx.rnd(10, 80) + ModFx.rnd(-30, 30), -uy * ModFx.rnd(10, 80) + ModFx.rnd(-30, 30),
                        ModFx.rnd(600, 1000), 5 * k, 2 * k, 1.0f, ModFx.rnd(0.35f, 0.6f), 0.25f, 0.85f, true, true);
                    ModFx.lastDrag(0.5f);
                }
                float[] c = disCol(r, g, b, ramp);
                emit(E_MARK, target, x, y, 260, 0, c[0], c[1], c[2], (30 + 60 * ramp) * k);   // glow spot growing with the ramp
                if (ramp > 0.2f) {
                    int m = Math.round(4 * ramp);
                    long t = System.currentTimeMillis();
                    for (int i = 0; i < m; i++) {
                        double a = t / 140.0 + i * Math.PI / 2;
                        ModFx.part("fx_spark", x + (float) Math.cos(a) * 26 * k, y + (float) Math.sin(a) * 26 * k, 0, 0, 120, 10 * k, 6 * k, c[0], c[1], c[2], 0.9f, true, true);
                    }
                }
                Element se = s.sender;
                if (se != null) {
                    float[] h = lastHit.get(se);
                    if (h == null) { h = new float[3]; lastHit.put(se, h); }
                    h[0] = x; h[1] = y; h[2] = (float) (System.currentTimeMillis() & 0xFFFFFF);
                }
                break;
            }
            case ARC:
                ModFx.part("fx_core", x, y, 0, 0, 100, 26 * k * bi, 10 * k, 1, 1, 1, 1, true, true);
                emit(E_CRAWL, target, x, y, 500, 45, r, g, b, k);
                break;
            case LASER:
            default:
                ModFx.part("fx_core", x, y, 0, 0, 80, 20 * k * bi, 8 * k, hot(r, 0.4f), hot(g, 0.4f), hot(b, 0.4f), 0.9f, true, true);
                sparks(x, y, 3, -ux, -uy, 1.2f, 200, 500, 2 * k, 180, hot(r, 0.4f), hot(g, 0.4f), hot(b, 0.4f));
                emit(E_MARK, target, x, y, 700, 0, 1.0f, 0.6f, 0.28f, 12 * k);   // scorch mark
                break;
        }
    }

    /** The shot's line (railgun, stock laser) fades from the muzzle to where it ended; Medium/Large rails leave an ion trail. */
    private static void endLine(Shot s, float x, float y) {
        if (s.cat == RAIL) {
            ghost(G_LINE, s.ox, s.oy, x, y, 5 * s.s, s.r, s.g, s.b, 0.95f, LINE_FADE, null);
            if (s.tier >= 1 && quality() != ModVfx.LOW) {   // v60b: Medium quality too, fainter and fewer motes
                boolean hq = quality() == ModVfx.HIGH;
                long life = s.tier == 2 ? LINGER_L : LINGER_M;
                ghost(G_SOFT, s.ox, s.oy, x, y, 14 * s.s, s.r, s.g, s.b, hq ? 0.35f : 0.22f, life, null);
                for (int i = 0; i < (hq ? 5 : 2); i++) {
                    float t = (float) Math.random();
                    ModFx.part("fx_glow", s.ox + (x - s.ox) * t, s.oy + (y - s.oy) * t, ModFx.rnd(-30, 30), ModFx.rnd(-30, 30), life * ModFx.rnd(0.8f, 1.3f), 8 * s.s, 18 * s.s, s.r, s.g, s.b, 0.4f, true, false);
                }
            }
        } else if (s.cat == LASER) {
            float fade = Math.max(0, 1 - (System.currentTimeMillis() - s.t0) / 500.0f);
            ghost(G_LINE, s.ox, s.oy, x, y, 3 * s.s, s.r, s.g, s.b, 0.25f + 0.6f * fade, LINE_FADE, null);
        }
    }

    // ================================================================== disintegrator ramp and beam
    private static final WeakHashMap<Element, float[]> lastHit = new WeakHashMap<Element, float[]>();

    static float rampOf(Element sender) {
        try {
            return sender != null && sender == ObjectRegistry.INSTANCE.playerShip ? ModWeapons.playerRamp() : ModWeapons.enemyRamp();
        } catch (Throwable t) {
            return 0;
        }
    }

    private static final float[] dc = new float[3];

    /** Owner (A+B mix): red shifts to violet with the ramp; draw() adds the white-hot core and the width. */
    static float[] disCol(float r, float g, float b, float ramp) {
        dc[0] = r + (0.75f - r) * ramp;
        dc[1] = g + (0.3f - g) * ramp;
        dc[2] = b + (1.0f - b) * ramp;
        return dc;
    }

    private static final ArrayList<Shot> beamTmp = new ArrayList<Shot>();
    private static final IdentityHashMap<Element, Boolean> beamDone = new IdentityHashMap<Element, Boolean>();

    private static void beams(long now) {
        beamDone.clear();
        boolean low = quality() == ModVfx.LOW;
        for (int i = 0; i < list.size(); i++) {
            Shot a = list.get(i);
            if (a.cat != DISINT || a.sender == null || beamDone.containsKey(a.sender)) continue;
            Element se = a.sender;
            beamDone.put(se, Boolean.TRUE);
            beamTmp.clear();
            for (int j = i; j < list.size(); j++) {
                Shot b = list.get(j);
                if (b.cat == DISINT && b.sender == se && !b.hit && !b.p.removed) beamTmp.add(b);
            }
            int n = beamTmp.size();
            float[] h = lastHit.get(se);
            boolean recentHit = h != null && ((now & 0xFFFFFF) - (long) h[2] + 0x1000000) % 0x1000000 < 260;
            if (n == 0 && !recentHit) continue;
            // newest first (list order is spawn order)
            Shot newest = n > 0 ? beamTmp.get(n - 1) : null;
            float ramp = rampOf(se);
            Shot ref = newest != null ? newest : a;
            float k = ref.s, wk = low ? 1 : 1 + 1.6f * ramp;
            float[] c = disCol(ref.r, ref.g, ref.b, ramp);
            float cr = c[0], cg = c[1], cb = c[2];
            if (!near(se.position.x, se.position.y, 1500)) continue;
            int pts = 0;
            if (newest != null && now - newest.t0 < 320) {   // still firing: the beam starts at the muzzle
                bx[pts] = newest.ox + (se.position.x - newest.sx);
                by[pts] = newest.oy + (se.position.y - newest.sy);
                pts++;
            }
            for (int j = n - 1; j >= 0 && pts < 14; j--) { bx[pts] = beamTmp.get(j).lx; by[pts] = beamTmp.get(j).ly; pts++; }
            if (recentHit && pts < 16) { bx[pts] = h[0]; by[pts] = h[1]; pts++; }
            for (int j = 0; j + 1 < pts; j++) {
                float jx = j == 0 ? 0 : ModFx.rnd(-6, 6) * k, jy = j == 0 ? 0 : ModFx.rnd(-6, 6) * k;
                float x1 = bx[j] + jx, y1 = by[j] + jy, x2 = bx[j + 1], y2 = by[j + 1];
                if (!low) ModFx.strip("fx_beam", x1, y1, x2, y2, 11 * k * wk, cr, cg, cb, 0.45f, true);
                float wh = 0.55f + 0.4f * ramp;   // white-hot core with the ramp
                ModFx.strip("fx_beamcore", x1, y1, x2, y2, 3.2f * k * wk, hot(cr, wh), hot(cg, wh), hot(cb, wh), 0.95f, true);
            }
            if (pts > 0 && !low) ModFx.spr("fx_glow", bx[pts - 1], by[pts - 1], 34 * k * wk, 34 * k * wk, 0, cr, cg, cb, 0.7f, true);
        }
    }

    // ================================================================== ghosts (lines that fade) and emitters
    static final int G_LINE = 0, G_SOFT = 1, G_BOLT = 2;
    static final int GN = 64;
    private static final int[] gT = new int[GN];
    private static final float[] gX1 = new float[GN], gY1 = new float[GN], gX2 = new float[GN], gY2 = new float[GN], gW = new float[GN];
    private static final float[] gR = new float[GN], gG = new float[GN], gB = new float[GN], gA = new float[GN];
    private static final long[] gAt = new long[GN], gLife = new long[GN];
    private static int gNext;

    static void ghost(int type, float x1, float y1, float x2, float y2, float w, float r, float g, float b, float a, long life, Object unused) {
        int i = gNext;
        gNext = (gNext + 1) % GN;
        gT[i] = type; gX1[i] = x1; gY1[i] = y1; gX2[i] = x2; gY2[i] = y2; gW[i] = w;
        gR[i] = r; gG[i] = g; gB[i] = b; gA[i] = a;
        gAt[i] = System.currentTimeMillis();
        gLife[i] = life;
    }

    static final int E_SIZZLE = 0, E_FIRE = 1, E_MARK = 2, E_CRACKLE = 3, E_CRAWL = 4, E_SPUTTER = 5;
    static final int EN = 32;
    private static final int[] eT = new int[EN];
    private static final Element[] eOn = new Element[EN];
    private static final float[] eX = new float[EN], eY = new float[EN], eR = new float[EN], eG = new float[EN], eB = new float[EN], eS = new float[EN];
    private static final long[] eAt = new long[EN], eLife = new long[EN], eEvery = new long[EN], eNext = new long[EN];
    private static int eNextSlot;

    /** An effect that runs for a while; on != null follows that hull (offset kept in world axes). */
    static void emit(int type, Element on, float x, float y, long life, long every, float r, float g, float b, float s) {
        if (quality() == ModVfx.LOW) return;
        int i = eNextSlot;
        eNextSlot = (eNextSlot + 1) % EN;
        eT[i] = type;
        eOn[i] = on;
        eX[i] = on != null ? x - on.position.x : x;
        eY[i] = on != null ? y - on.position.y : y;
        eR[i] = r; eG[i] = g; eB[i] = b; eS[i] = s;
        long now = System.currentTimeMillis();
        eAt[i] = now;
        eLife[i] = life;
        eEvery[i] = every;
        eNext[i] = now;
    }

    /** ModEnemyGuns: the Warden ion arc paused the player's shield regen: the shield ring sputters. */
    static void ionSputter(Element ps) {
        if (ps == null) return;
        float sz = 120;
        try {
            if (ps instanceof PlayerShip && ((PlayerShip) ps).shipSpec != null) sz = ((PlayerShip) ps).shipSpec.drawableSize;
        } catch (Throwable t) {
            // default size
        }
        emit(E_SPUTTER, ps, ps.position.x, ps.position.y, 420, 70, 0.6f, 0.8f, 1.0f, sz);
    }

    private static void runEmitters(long now) {
        for (int i = 0; i < EN; i++) {
            if (eLife[i] <= 0) continue;
            long age = now - eAt[i];
            Element on = eOn[i];
            if (age > eLife[i] || (on != null && on.removed)) { eLife[i] = 0; eOn[i] = null; continue; }
            float x = on != null ? on.position.x + eX[i] : eX[i], y = on != null ? on.position.y + eY[i] : eY[i];
            if (!near(x, y, 300)) continue;
            float t = age / (float) eLife[i], s = eS[i];
            switch (eT[i]) {
                case E_MARK: {   // drawn every frame, sticks to the hull
                    float a = (t < 0.1f ? t / 0.1f : 1 - (t - 0.1f) / 0.9f) * ModFx.rnd(0.7f, 1.0f);
                    ModFx.spr("fx_glow", x, y, s, s, 0, eR[i], eG[i], eB[i], 0.6f * a, true);
                    ModFx.spr("fx_core", x, y, s * 0.35f, s * 0.35f, 0, eR[i], eG[i], eB[i], 0.7f * a, true);
                    break;
                }
                case E_CRAWL: {
                    if (now < eNext[i]) break;
                    eNext[i] = now + eEvery[i];
                    double a = Math.random() * Math.PI * 2;
                    float L = ModFx.rnd(30, 70) * s, sx = x + ModFx.rnd(-30, 30) * s, sy = y + ModFx.rnd(-40, 40) * s;
                    bolt(sx, sy, sx + (float) Math.cos(a) * L, sy + (float) Math.sin(a) * L, 10 * s, 1.6f * s, eR[i], eG[i], eB[i], 0.9f, false);
                    break;
                }
                case E_CRACKLE: {
                    double a = Math.random() * Math.PI * 2;
                    float L = ModFx.rnd(25, 55) * s;
                    bolt(x, y, x + (float) Math.cos(a) * L, y + (float) Math.sin(a) * L, 8 * s, 1.4f * s, eR[i], eG[i], eB[i], 0.9f, false);
                    break;
                }
                default: {
                    if (now < eNext[i]) break;
                    eNext[i] = now + eEvery[i];
                    if (eT[i] == E_SIZZLE) {
                        ModFx.part("fx_smoke", x + ModFx.rnd(-8, 8) * s, y + ModFx.rnd(-8, 8) * s, ModFx.rnd(-20, 20), ModFx.rnd(-60, -20), 700, 8 * s, 30 * s, 0.47f, 0.78f, 0.35f, 0.35f, false, true);
                        if (Math.random() < 0.4) ModFx.spr("fx_glow", x, y, 22 * s, 22 * s, 0, eR[i], eG[i], eB[i], 0.35f, true);
                    } else if (eT[i] == E_FIRE) {
                        ModFx.part("fx_glow", x + ModFx.rnd(-20, 20) * s, y + ModFx.rnd(-20, 20) * s, ModFx.rnd(-20, 20), ModFx.rnd(-40, 0), 380, 16 * s, 40 * s, 1.0f, ModFx.rnd(0.43f, 0.67f), 0.16f, 0.65f, true, true);
                        if (Math.random() < 0.3) ModFx.part("fx_smoke", x, y, ModFx.rnd(-10, 10), ModFx.rnd(-40, -10), 900, 12 * s, 50 * s, 0.27f, 0.26f, 0.24f, 0.3f, false, true);
                    } else if (eT[i] == E_SPUTTER) {
                        if (Math.random() < 0.6) ModFx.spr("fx_ring", x, y, s * 1.3f, s * 1.3f, 0, eR[i], eG[i], eB[i], ModFx.rnd(0.15f, 0.4f), true);
                    }
                    break;
                }
            }
        }
    }

    // ================================================================== charge-up on Large slow guns
    static final class Gun {
        long last, gap;
        int cat, mounts;
        float k, s, r, g, b;
        final float[] lx = new float[8];
    }

    private static final WeakHashMap<Element, Gun> guns = new WeakHashMap<Element, Gun>();

    private static void gun(Shot s) {
        Element se = s.sender;
        if (se == null) return;
        Gun gn = guns.get(se);
        if (gn == null) { gn = new Gun(); guns.put(se, gn); }
        long gap = s.t0 - gn.last;
        if (gap > 250 && gap < 6000) gn.gap = gn.gap == 0 ? gap : (gn.gap * 2 + gap) / 3;
        if (gap > 120) gn.mounts = 0;   // a new volley
        gn.last = s.t0;
        gn.cat = s.cat; gn.k = s.k; gn.s = s.s; gn.r = s.r; gn.g = s.g; gn.b = s.b;
        if (gn.mounts < 4) {
            // muzzle offset in the hull's frame (rotated back by its spin)
            double a = -Math.toRadians(se.spin);
            float dx = s.ox - se.position.x, dy = s.oy - se.position.y;
            gn.lx[gn.mounts * 2] = (float) (dx * Math.cos(a) - dy * Math.sin(a));
            gn.lx[gn.mounts * 2 + 1] = (float) (dx * Math.sin(a) + dy * Math.cos(a));
            gn.mounts++;
        }
    }

    private static void charges(long now) {
        if (quality() != ModVfx.HIGH) return;
        for (Iterator<Map.Entry<Element, Gun>> it = guns.entrySet().iterator(); it.hasNext(); ) {
            Map.Entry<Element, Gun> en = it.next();
            Element se = en.getKey();
            Gun gn = en.getValue();
            if (se == null || se.removed || gn.gap <= 0 || now - gn.last > gn.gap * 2 + 500) continue;
            long left = gn.last + gn.gap - now;
            if (left <= 0 || left >= CHARGE_MS) continue;
            if (!near(se.position.x, se.position.y, 600)) continue;
            float t = 1 - left / (float) CHARGE_MS, s = gn.s, a0 = Math.max(0.5f, gn.k);
            double a = Math.toRadians(se.spin);
            for (int m = 0; m < gn.mounts; m++) {
                float lx = gn.lx[m * 2], ly = gn.lx[m * 2 + 1];
                float x = se.position.x + (float) (lx * Math.cos(a) - ly * Math.sin(a));
                float y = se.position.y + (float) (lx * Math.sin(a) + ly * Math.cos(a));
                ModFx.spr("fx_glow", x, y, (20 + 70 * t) * s, (20 + 70 * t) * s, 0, gn.r, gn.g, gn.b, (0.25f + 0.55f * t) * a0, true);
                ModFx.spr("fx_core", x, y, 10 * t * s, 10 * t * s, 0, 1, 1, 1, t * a0, true);
            }
        }
    }

    // ================================================================== per frame
    private static int budgetMuzzle = 24, budgetImpact = 24, budgetTrail = 40, budgetLight = 2;
    private static long lastLog;

    private static long drawnAt;

    /** Retire shots whose projectile is gone (pooled objects are re-tracked by spawned). From draw, and from spawned
     *  when draw has not run for a while (player dead or docked: the per-frame draw hangs off the player's ship). */
    private static void prune(long now) {
        for (int i = list.size() - 1; i >= 0; i--) {
            Shot s = list.get(i);
            if (s.p != null && !s.p.removed && now - s.t0 < 10000 && live.get(s.p) == s) continue;
            if (!s.hit && quality() != ModVfx.LOW && (s.cat == RAIL || s.cat == LASER || s.cat == LANCE)) endLine(s, s.lx, s.ly);
            if (s.p != null && live.get(s.p) == s) live.remove(s.p);
            int last = list.size() - 1;   // swap-remove: order does not matter
            list.set(i, list.get(last));
            list.remove(last);
            s.p = null;
            s.sender = null;
            if (spare.size() < 200) spare.add(s);
        }
    }

    /** Once per frame from ModWeapons.drawArcs (ModCaps.drawOver): fading lines, emitters, beams, charge glows, cleanup. */
    static void draw(long j) {
        long now = System.currentTimeMillis();
        try {
            budgetMuzzle = 24;
            budgetImpact = 24;
            budgetTrail = 40;
            budgetLight = 2;
            prune(now);
            drawnAt = now;
            if (mapMode()) return;
            for (int i = 0; i < GN; i++) {
                if (gLife[i] <= 0) continue;
                long age = now - gAt[i];
                if (age >= gLife[i]) { gLife[i] = 0; continue; }
                float a = gA[i] * (1 - age / (float) gLife[i]);
                if (!near(gX2[i], gY2[i], 2000)) continue;
                if (gT[i] == G_SOFT) ModFx.strip("fx_beam", gX1[i], gY1[i], gX2[i], gY2[i], gW[i], gR[i], gG[i], gB[i], a, true);
                else if (gT[i] == G_BOLT) bolt(gX1[i], gY1[i], gX2[i], gY2[i], gW[i] * 8, gW[i], gR[i], gG[i], gB[i], a, true);
                else line(gX1[i], gY1[i], gX2[i], gY2[i], gW[i], gR[i], gG[i], gB[i], a, quality() != ModVfx.LOW);
            }
            beams(now);
            runEmitters(now);
            charges(now);
            if (now - lastLog > 5000) {   // emulator runs only (ModDev.ev logs when corsair_nodialog is set)
                lastLog = now;
                StringBuilder sb = new StringBuilder("live=").append(list.size());
                for (int c = 0; c < seen.length; c++) if (seen[c] > 0) sb.append(' ').append(NAME[c]).append('=').append(seen[c]);
                ModDev.ev("shots", sb.toString());
            }
        } catch (Throwable t) {
            // effects skip this frame
        }
    }

    // ================================================================== missiles, flak bursts, Phoenix Lance flames
    /** ModVfx.missile (ModLive.drawPlain, every missile): exhaust flame + glowing ion trail (no smoke). True = handled. */
    static boolean missile(Missile m) {
        try {
            if (m == null || m.removed || mapMode()) return true;
            float x = m.position.x, y = m.position.y;
            if (!near(x, y, 300)) return true;
            float vx = m.speed.x, vy = m.speed.y;
            float v = (float) Math.sqrt(vx * vx + vy * vy);
            float dx = v > 0.0001f ? vx / v : 0, dy = v > 0.0001f ? vy / v : -1;
            int mt = tierOf(m.sender, kTmp);
            float k = SCALE[mt] * 0.8f;
            // exhaust at the tail: the NPC body (missileBody) is MISSILE_PX long, nose to nozzle ~84% of it
            float back = m.sender != null && !m.sender.isPlayer && quality() != ModVfx.LOW ? MISSILE_PX[mt] * 0.42f : 16 * k;
            float bx0 = x - dx * back, by0 = y - dy * back;
            float f = ModFx.rnd(0.85f, 1.15f);
            ModFx.spr("fx_glow", bx0, by0, 28 * k * f, 28 * k * f, 0, 1.0f, 0.65f, 0.35f, 0.85f, true);
            ModFx.spr("fx_core", bx0, by0, 10 * k * f, 10 * k * f, 0, 1, 1, 1, 1, true);
            if (quality() != ModVfx.LOW && budgetTrail-- > 0)
                ModFx.part("fx_glow", bx0, by0, 0, 0, 420, 10 * k, 16 * k, 0.6f, 0.82f, 1.0f, 0.45f, true, false);
        } catch (Throwable t) {
            // stock missile
        }
        return true;
    }

    // v60b (owner 2026-12-01, missile pick A "a small missile body"): NPC missiles use the shaded missile bodies the
    // player's hulls already carry (src/genhw.py, in the APK): the shooter faction's, else a pirate one. Small, Medium
    // and Large sizes; Low quality keeps the stock sprite.
    static final String[] MISSILE_ART = {"hw_missile_secret_spartan", "hw_missile_secret_reaver", "hw_missile_secret_kretari",
        "hw_missile_secret_varn", "hw_missile_secret_ironclad", "hw_missile_secret_helion", "hw_missile_secret_warden",
        "hw_missile_albatros"};
    static final float[] MISSILE_PX = {38, 48, 60};
    private static final ModFx.Sprite[][] missileBodies = new ModFx.Sprite[MISSILE_ART.length][3];

    /** Hook: ModArt.missile (Missile.getDrawableObject) for missiles that are not the player's. Null keeps the stock sprite. */
    static Drawable missileBody(Missile m) {
        try {
            if (m == null || m.sender == null || m.sender.isPlayer || quality() == ModVfx.LOW) return null;
            int f = factionOf(m.sender);
            int a = f >= 0 && f < MISSILE_ART.length - 1 ? f : MISSILE_ART.length - 1;
            int t = tierOf(m.sender, kTmp);
            ModFx.Sprite s = missileBodies[a][t];
            if (s == null) s = missileBodies[a][t] = ModFx.fixed(MISSILE_ART[a], MISSILE_PX[t], MISSILE_PX[t], false);
            if (s.myTexture == null) ModFx.rebind(s, MISSILE_ART[a]);
            return s.myTexture == null ? null : s;
        } catch (Throwable t) {
            return null;
        }
    }

    /** ModTitan.blastRange (Missile.onDestroyed): fireball, smoke and debris; Large shooters add a flash and shockwave ring. */
    static void missileBoom(Missile m) {
        try {
            if (m == null || quality() == ModVfx.LOW || mapMode()) return;
            float x = m.position.x, y = m.position.y;
            if (!near(x, y, 200) || budgetImpact-- <= 0) return;
            int tier = tierOf(m.sender, kTmp);
            float k = SCALE[tier] * 0.8f, bi = tier >= 1 ? (quality() == ModVfx.HIGH ? 1.3f : 1.15f) : 1;
            ModFx.part("fx_core", x, y, 0, 0, 130, 40 * k, 20 * k, 1.0f, 0.9f, 0.75f, 1, true, true);
            ModFx.part("fx_glow", x, y, 0, 0, 330, 60 * k, 110 * k * bi, 1.0f, 0.55f, 0.2f, 0.8f, true, true);
            for (int i = 0; i < 3; i++) {
                ModFx.part("fx_smoke", x, y, ModFx.rnd(-50, 50), ModFx.rnd(-50, 50), 1300, 24 * k, 80 * k, 0.4f, 0.38f, 0.36f, 0.4f, false, true);
                ModFx.lastDrag(0.7f);
            }
            chips(x, y, 4, 0, 1, (float) Math.PI, 4 * k);
            if (tier == 2) {
                ModFx.part("fx_core", x, y, 0, 0, 100, 34 * k, 14 * k, 1, 1, 1, 1, true, true);
                ModFx.part("fx_ring", x, y, 0, 0, 320, 20 * k, 180 * k, 1.0f, 0.86f, 0.7f, 0.7f, true, true);
            }
        } catch (Throwable t) {
            // stock explosion
        }
    }

    /** ModEnemyGuns.burst: bright flash and a cone of shrapnel streaks continuing forward. */
    static void flakBurst(float x, float y, float vx, float vy, int size) {
        try {
            if (quality() == ModVfx.LOW || mapMode() || !near(x, y, 200)) return;
            float k = SCALE[Math.max(0, Math.min(2, size))];
            float v = (float) Math.sqrt(vx * vx + vy * vy);
            float dx = v > 0.0001f ? vx / v : 0, dy = v > 0.0001f ? vy / v : -1;
            ModFx.part("fx_core", x, y, 0, 0, 90, 46 * k, 20 * k, 1, 1, 1, 1, true, true);
            ModFx.part("fx_glow", x, y, 0, 0, 160, 50 * k, 90 * k, 1.0f, 0.5f, 0.25f, 0.6f, true, true);
            sparks(x, y, 7, dx, dy, 0.45f, 600, 1100, 2 * k, 260, 1.0f, 0.75f, 0.45f);
        } catch (Throwable t) {
            // stock burst
        }
    }

    /** ModLance.beam: flames licking off the sides of the molten stream (owner pick C). */
    static void lanceFlames(float x1, float y1, float x2, float y2, float w) {
        try {
            if (quality() == ModVfx.LOW || budgetTrail <= 0) return;
            float dx = x2 - x1, dy = y2 - y1, l = (float) Math.sqrt(dx * dx + dy * dy);
            if (l < 20) return;
            float ux0 = dx / l, uy0 = dy / l;
            for (int i = 0; i < 2 && budgetTrail-- > 0; i++) {
                float t = (float) Math.random(), sg = Math.random() < 0.5 ? 1 : -1, sp = ModFx.rnd(60, 180);
                float px0 = x1 + dx * t - uy0 * sg * w * 0.4f, py0 = y1 + dy * t + ux0 * sg * w * 0.4f;
                ModFx.part("fx_fire", px0, py0, -uy0 * sg * sp + ux0 * 200, ux0 * sg * sp + uy0 * 200, ModFx.rnd(250, 420), w * 0.5f, w * ModFx.rnd(1.4f, 2.4f), 1.0f, ModFx.rnd(0.43f, 0.67f), 0.12f, 0.6f, true, true);
            }
        } catch (Throwable t) {
            // no flames this frame
        }
    }

    static void clear() {
        live.clear();
        list.clear();
        for (int i = 0; i < GN; i++) gLife[i] = 0;
        for (int i = 0; i < EN; i++) { eLife[i] = 0; eOn[i] = null; }
        guns.clear();
        lastHit.clear();
        beamTmp.clear();
        beamDone.clear();
    }
}
