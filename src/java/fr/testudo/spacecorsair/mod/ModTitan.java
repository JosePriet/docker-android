package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerCanon;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.projectiles.LaserBeam;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.ArrayList;

/**
 * v17 titan weapons: custom turrets (recoil, muzzle flash, charge glow), heavy bolts, siege missiles with a bigger
 * blast, and the EVE-style doomsday: a charge-up, then a sustained lance in a straight line (Leviathan, X-0) or a
 * furnace nova around the hull (Crimson Throne). While it charges and fires the titan cannot move, turn, shoot or
 * launch missiles. Triggered from the DOOMSDAY button over the game view.
 */
public final class ModTitan {
    private ModTitan() {}

    static final int NONE = 0, LEVIATHAN = 1, THRONE = 2, DEV = 3;

    static int kind(ModCaps.Profile p) {
        if (p == null || !p.titan || p.hull == null) return NONE;
        if (p.hull.dev) return DEV;
        if ("crimson_throne".equals(p.hull.art)) return THRONE;
        return LEVIATHAN;
    }

    static int kind(PlayerShip ps) {
        if (ps == null || ps.shipSpec == null) return NONE;
        return kind(ModCaps.profile(ps));
    }

    private static final float[][] COL = {{1, 1, 1}, {0.55f, 0.85f, 1.0f}, {1.0f, 0.55f, 0.2f}, {0.35f, 1.0f, 0.5f}};
    private static final String[] TURRET = {null, "hw_turret_leviathan", "hw_turret_crimson_throne", "hw_turret_dev_prototype"};
    private static final String[] MISSILE = {null, "hw_missile_leviathan", "hw_missile_crimson_throne", "hw_missile_dev_prototype"};

    // ------------------------------------------------------------------ balance
    /** Per-shot damage and reload multipliers of titan turrets (heavier, slower shots; net ~+60% DPS). */
    public static final float SHOT_DAMAGE = 2.5f, SHOT_RELOAD = 1.55f;
    /** Siege missiles (not the dev hull): damage, blast radius and reload multipliers. */
    public static final float MISSILE_DAMAGE = 1.9f, MISSILE_RANGE = 1.55f, MISSILE_RELOAD = 1.6f;
    /** Doomsday lance: beam width as a share of the titan's width, and how fast the titan turns while it fires (deg/s). */
    static final float BEAM_WIDTH = 0.6f, LANCE_TURN_DPS = 5.0f;
    /** v90 (owner 2026-12-16): the X-0 lance leaves the muzzle thin and widens (drawn beam and hit-box alike) to almost the whole
     *  wingtip-to-wingtip span: width = span x lerp(CONE_MUZZLE, CONE_SPAN, distance / (CONE_GROW x reach)), then holds. */
    static final float CONE_MUZZLE = 0.04f, CONE_SPAN = 0.90f, CONE_GROW = 0.2f;   // full width 520 units out: on screen at normal zoom
    static final int CONE_SEGMENTS = 28;
    public static final float BLAST = 350.0f;

    /** From ModShips.apply after the hull multipliers. */
    public static void apply(PlayerShip ps) {
        int k = kind(ps);
        if (k == NONE) return;
        if (ps.playerCannons != null) {
            for (PlayerCanon c : ps.playerCannons) {
                c.shootDamage = (int) (c.shootDamage * SHOT_DAMAGE);
                c.timeBewteenShootInMilli = (int) (c.timeBewteenShootInMilli * SHOT_RELOAD);
                c.maxSpinSpeed = Math.max(c.maxSpinSpeed, 1.7f);
                c.shootSpeed *= 1.3f;
            }
        }
        if (k != DEV) ps.milleSecBetweenMissileShots = (long) (ps.milleSecBetweenMissileShots * MISSILE_RELOAD);
    }

    // ------------------------------------------------------------------ turrets
    private static final float[] recoil = new float[16];
    private static final float[] flash = new float[16];
    private static final Vector2 a = new Vector2(), b = new Vector2(), c2 = new Vector2();

    /** Hook (Mod.tick): titan turrets are drawn by the mod, so the stock sprite is blanked. */
    public static boolean ownsTurrets(PlayerShip ps) {
        return kind(ps) != NONE;
    }

    static void drawTurrets(PlayerShip ps, ModCaps.Profile p) {
        int k = kind(p);
        if (k == NONE || ps.playerCannons == null) return;
        float sz = ps.shipSpec.drawableSize;
        float ts = sz * 0.12f;
        float[] col = COL[k];
        int fam = ModWeapons.family(ps.laserSpec);
        String tex = fam >= 0 && k != DEV ? ModArt.familyTurretName(fam, ModShips.TITAN) : TURRET[k];   // v23 family turrets (the X-0 keeps its own)
        for (int i = 0; i < ps.playerCannons.length && i < 16; i++) {
            PlayerCanon cn = ps.playerCannons[i];
            float ang = ps.spin - cn.currentDeltaSpinWithShip;
            ModFx.local(ps.position, ps.spin, cn.shipPosition.x, cn.shipPosition.y, a);
            // recoil pushes the turret back along its barrels
            float back = recoil[i] * ts * 0.14f;
            c2.set(0, back).applyRotatation(Math.toRadians(ang));
            ModFx.spr(tex, a.x + c2.x, a.y + c2.y, ts, ts, ang, 1, 1, 1, 1, false);
            // barrel tip
            c2.set(0, -ts * 0.5f).applyRotatation(Math.toRadians(ang));
            float tx = a.x + c2.x, ty = a.y + c2.y;
            if (flash[i] > 0) {
                ModFx.spr("fx_core", tx, ty, ts * 0.9f * flash[i], ts * 0.9f * flash[i], 0, col[0], col[1], col[2], flash[i], true);
                ModFx.spr("fx_streak", tx, ty, ts * 1.3f * flash[i], ts * 0.35f, ang, 1, 1, 1, flash[i] * 0.8f, true);
            }
            // charge glow: grows as the next shot comes up (X-0 and Leviathan capacitors)
            if (k != THRONE && cn.timeBewteenShootInMilli > 0) {
                float ready = 1 - Math.max(0, Math.min(1, cn.nextShootAllowed / (float) cn.timeBewteenShootInMilli * 2));
                if (ps.isShooting && ready > 0.3f) {
                    ModFx.spr("fx_glow", tx, ty, ts * 0.45f * ready, ts * 0.45f * ready, 0, col[0], col[1], col[2], 0.6f * ready, true);
                }
            } else if (k == THRONE) {
                float vent = 0.5f + 0.5f * (float) Math.sin(System.currentTimeMillis() / 260.0d + i);
                ModFx.spr("fx_glow", a.x, a.y, ts * 0.5f, ts * 0.5f, 0, 1.0f, 0.5f, 0.15f, 0.25f + 0.25f * vent, true);
            }
        }
    }

    /** From Mod.addBullet for player bullets: titan bolt colour, recoil + muzzle flash on the firing turret. */
    public static void onBullet(PlayerShip ps, Object o) {
        int k = kind(ps);
        if (k == NONE || !(o instanceof EnergyBullet) || ps.playerCannons == null) return;
        EnergyBullet eb = (EnergyBullet) o;
        float[] col = COL[k];
        eb.r = col[0];
        eb.g = col[1];
        eb.b = col[2];
        eb.a = 1.0f;
        int best = -1;
        float bd = Float.MAX_VALUE;
        for (int i = 0; i < ps.playerCannons.length && i < 16; i++) {
            ModFx.local(ps.position, ps.spin, ps.playerCannons[i].shipPosition.x, ps.playerCannons[i].shipPosition.y, a);
            float d = a.distance(eb.position);
            if (d < bd) { bd = d; best = i; }
        }
        if (best >= 0) {
            recoil[best] = 1;
            flash[best] = 1;
        }
        if (!ModWeapons.playFire(ps)) {
            ModSound.play(k == DEV ? "titan_dev" : k == THRONE ? "titan_throne" : "titan_leviathan", 0.9f, ModFx.rnd(0.94f, 1.06f), 160);
        }
    }

    /** True when the titan cannon sound replaces the stock laser sound. */
    public static boolean ownsLaserSound(PlayerShip ps) {
        return kind(ps) != NONE;
    }

    private static ModFx.Sprite boltL, boltT, boltD;

    /** Hook: EnergyBullet.getDrawableObject. Heavy bolts for titan shots; null keeps the stock sprite. */
    public static Drawable bullet(EnergyBullet e) {
        Drawable look = ModShots.bullet(e);   // v60: the shot drawn as its weapon's effect (owner picks), no sprite
        if (look != null) return look;
        ModVfx.shot(e);   // visual upgrade: halo, tail, fancy layers under the shot (Visual quality option)
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            Drawable lance = ModLance.bullet(e);   // v43a-17 Phoenix Lance bolts (player and enemy holders)
            if (lance != null) return lance;
            if (e.sender instanceof fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip) return ModCapitals.bullet(e);
            if (e.sender != null && e.sender != ps) {
                Drawable fs = ModEnemyGuns.bullet(e);   // v43a-15: faction ships, police and stations: faction shot art
                if (fs != null) return fs;
            }
            if (e.sender != null && e.sender != ps && ModPolice.isPolice(e.sender)) return ModWeapons.bullet(e, false);   // v43a-9: police faction bolts
            if (e.sender == null || e.sender != ps) return null;
            int k = kind(ps);
            Drawable family = ModWeapons.bullet(e, k != NONE);
            if (family != null) return family;
            if (k == NONE) return null;
            if (boltL == null) {
                boltL = ModFx.fixed("fx_bolt", 30, 92, true);
                boltT = ModFx.fixed("fx_fire", 58, 58, true);
                boltD = ModFx.fixed("fx_bolt", 24, 84, true);
            }
            ModFx.Sprite s = k == THRONE ? boltT : k == DEV ? boltD : boltL;
            if (s.myTexture == null) ModFx.rebind(s, k == THRONE ? "fx_fire" : "fx_bolt");
            return s.myTexture == null ? null : s;
        } catch (Throwable t) {
            return null;
        }
    }

    // ------------------------------------------------------------------ missiles
    /** The hull class factor on the player's missiles, for the stats window (same rule as onMissile). */
    static float missileMult(PlayerShip ps) {
        int k = kind(ps);
        return k == NONE ? ModGear.classMissile(ps) : k == DEV ? 1.0f : MISSILE_DAMAGE;
    }

    /** Hook: PlayerShip.shootMissile, before the missile joins the level. */
    public static void onMissile(Missile m) {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            int k = kind(ps);
            if (k == NONE) {
                ModGear.launched(ps, m);   // owner 2026-12-31: missiles scale with the hull class
                return;
            }
            if (k != DEV) {
                m.damage *= MISSILE_DAMAGE;
                m.radiusDamage *= MISSILE_DAMAGE;
            }
            float[] col = COL[k];
            ModFx.part("fx_core", m.position.x, m.position.y, 0, 0, 220, 40, 150, col[0], col[1], col[2], 1.0f, true, true);
            ModFx.part("fx_smoke", m.position.x, m.position.y, ModFx.rnd(-30, 30), ModFx.rnd(-30, 30), 1200, 50, 160, 0.5f, 0.5f, 0.5f, 0.5f, false, false);
            ModSound.play("titan_missile", 0.8f, ModFx.rnd(0.95f, 1.05f), 250);
        } catch (Exception e) {
            // cosmetic
        }
    }

    private static ModFx.Sprite[] missileSprites;
    private static int trail;

    /** From ModArt.missile: titan missile sprite + exhaust trail; null = not a titan missile. */
    public static Drawable missile(Missile m) {
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (m.sender == null || m.sender != ps) return null;
            int k = kind(ps);
            if (k == NONE) return hullMissile(ps);
            if (missileSprites == null) {
                missileSprites = new ModFx.Sprite[4];
                for (int i = 1; i < 4; i++) missileSprites[i] = ModFx.fixed(MISSILE[i], 104, 104, false);
            }
            ModFx.Sprite s = missileSprites[k];
            if (s.myTexture == null) ModFx.rebind(s, MISSILE[k]);
            if (((trail++) & 1) == 0) {
                float[] col = COL[k];
                ModFx.local(m.position, m.spin, 0, 46, a);
                ModFx.part("fx_smoke", a.x, a.y, ModFx.rnd(-12, 12), ModFx.rnd(-12, 12), 1100, 26, 90, 0.55f, 0.55f, 0.58f, 0.45f, false, false);
                ModFx.part("fx_glow", a.x, a.y, 0, 0, 160, 50, 26, col[0], col[1], col[2], 0.9f, true, false);
            }
            return s.myTexture == null ? null : s;
        } catch (Throwable t) {
            return null;
        }
    }

    // keyed by hull (identity): this runs for every player missile every frame, so no name building per call
    private static final java.util.IdentityHashMap<ModShips.Hull, ModFx.Sprite> hullMissiles = new java.util.IdentityHashMap<ModShips.Hull, ModFx.Sprite>();
    private static final java.util.IdentityHashMap<ModShips.Hull, String> hullMissileNames = new java.util.IdentityHashMap<ModShips.Hull, String>();

    /** Every mod hull fires missiles drawn in its own colours (src/genhw.py). */
    private static Drawable hullMissile(PlayerShip ps) {
        ModCaps.Profile p = ModCaps.profile(ps);
        ModShips.Hull h = p.hull;
        if (h == null) return null;
        ModFx.Sprite s = hullMissiles.get(h);
        if (s == null) {
            String n = "hw_missile_" + h.art;
            hullMissileNames.put(h, n);
            s = ModFx.fixed(n, 64, 64, false);
            hullMissiles.put(h, s);
        }
        if (s.myTexture == null) ModFx.rebind(s, hullMissileNames.get(h));
        return s.myTexture == null ? null : s;
    }

    /** Hook: Missile.onDestroyed. Blast range for applyRadiusDamage (titan siege missiles hit a wider area). */
    public static float blastRange(Missile m) {
        ModShots.missileBoom(m);   // v60: fireball, smoke, debris (Missile.onDestroyed)
        try {
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            if (m.sender == null || m.sender != ps || m.isAntiMissile) return BLAST;
            int k = kind(ps);
            if (k == NONE) return BLAST;
            float range = k == DEV ? BLAST : BLAST * MISSILE_RANGE;
            float[] col = COL[k];
            ModFx.part("fx_core", m.position.x, m.position.y, 0, 0, 380, 80, range * 1.2f, 1.0f, 0.9f, 0.7f, 1.0f, true, true);
            ModFx.part("fx_shock", m.position.x, m.position.y, 0, 0, 650, 60, range * 2.0f, col[0], col[1], col[2], 0.9f, true, true);
            ModFx.boom(m.position.x, m.position.y, range * 1.6f, 900, 1.0f, 0.85f, 0.7f);
            for (int i = 0; i < 7; i++) {
                double ang = Math.random() * Math.PI * 2;
                float sp = ModFx.rnd(60, 200);
                ModFx.part("fx_fire", m.position.x, m.position.y, (float) Math.cos(ang) * sp, (float) Math.sin(ang) * sp, ModFx.rnd(500, 900), 50, 150, 1.0f, ModFx.rnd(0.4f, 0.7f), 0.15f, 0.9f, true, true);
                ModFx.lastDrag(1.5f);
                ModFx.part("fx_smoke", m.position.x, m.position.y, (float) Math.cos(ang) * sp * 0.5f, (float) Math.sin(ang) * sp * 0.5f, 1800, 60, 200, 0.3f, 0.3f, 0.3f, 0.55f, false, false);
                ModFx.lastDrag(1.0f);
            }
            ModSound.play("titan_blast", 0.8f, ModFx.rnd(0.9f, 1.1f), 180);
            ModQol.addShake(0.15f);
            return range;
        } catch (Exception e) {
            return BLAST;
        }
    }

    // ------------------------------------------------------------------ doomsday
    static final int READY = 0, CHARGE = 1, FIRE = 2, COOL = 3, OVER = 4;   // OVER: v38 Leviathan overcharge (moves, no weapons)
    /** Emulator tests only (/data/local/tmp/corsair_doomhold): keep the beam firing so screenshots catch it. */
    static boolean holdFire;
    private static int state = COOL;
    private static int timer = 20000;       // first use 20 s after taking a titan out
    private static int tickAcc;
    private static float lockSpin;
    private static float savedForce = -1;
    private static int ownerKind = NONE;
    static volatile boolean request;
    static volatile String label = "";
    static volatile boolean show;
    static volatile int uiKind;
    static volatile long lastTick;
    static LaserBeam doomShot;
    private static float novaRadius;
    private static int coolSec = -1;
    private static String coolLabel;
    private static boolean levSeq;          // v38: the running cycle is the Spartan Leviathan sequence (ModLevDoom)
    private static float desiredSpin;       // v38: where the player steers while the lance fires (turns at 5 deg/s)
    private static int coolTotal = 1;

    // per kind: charge ms, fire ms, cooldown ms, base damage per tick, per-level damage, tick ms, length/radius, width
    private static final int[] CHARGE_MS = {0, 2500, 2000, 1200};
    private static final int[] FIRE_MS = {0, 4000, 3500, 3000};
    private static final int[] COOL_MS = {0, 90000, 75000, 12000};
    private static final float[] DMG = {0, 1000, 700, 2000};
    private static final float[] DMG_LVL = {0, 90, 60, 200};
    private static final int[] TICK_MS = {0, 200, 250, 200};
    private static final float[] REACH = {0, 2800, 1400, 2600};

    /** FX item 4 (read only): the Leviathan overcharge phase. */
    static boolean overcharged() {
        return state == OVER;
    }

    public static boolean busy() {
        return state == CHARGE || state == FIRE;
    }

    /** Hook (Mod.launchDrones prologue and missiles): nothing else fires while the doomsday runs. */
    public static boolean blocksMissiles() {
        return busy() || state == OVER;
    }

    /** v38: the player's Spartan Leviathan with its doomsday cycle (ModLevDoom overlays). */
    static boolean isLeviathanSeq(PlayerShip ps) {
        return kind(ps) == LEVIATHAN && ModLevDoom.is(ModCaps.profile(ps));
    }

    /** Per frame from ModShips.tick (replaces the old automatic lance). */
    public static void tick(PlayerShip ps, long j) {
        ModDoom.tick();
        int k = kind(ps);
        boolean map = ObjectRegistry.INSTANCE.game.mapMode;
        for (int i = 0; i < 16; i++) {
            if (recoil[i] > 0) recoil[i] = Math.max(0, recoil[i] - j / 260.0f);
            if (flash[i] > 0) flash[i] = Math.max(0, flash[i] - j / 110.0f);
        }
        if (k != ownerKind) {
            // ship changed: reset the cycle
            release(ps);
            ownerKind = k;
            state = COOL;
            timer = k == DEV ? 3000 : 20000;
            coolTotal = timer;
            levSeq = false;
            ModLevDoom.stop();
        }
        uiKind = k;
        lastTick = System.currentTimeMillis();
        ModLevDoom.advance(j);
        show = k != NONE && !map && !ps.isDocked && !ps.removed;
        if (k == NONE) {
            request = false;
            return;
        }
        if (map || ps.removed) {
            if (busy() || state == OVER) { release(ps); state = COOL; timer = COOL_MS[k] / 3; coolTotal = timer; ModLevDoom.abort(); }
            label = "";
            request = false;
            return;
        }
        switch (state) {
            case COOL:
                timer -= j;
                if (levSeq) ModLevDoom.coolFrac = Math.max(0, Math.min(1, 1 - timer / (float) Math.max(1, coolTotal)));
                if (timer <= 0) { state = READY; ModSound.play("repair", 0.4f, 0.7f, 1000); if (levSeq) ModLevDoom.gauge = false; }
                int sec = Math.max(1, (timer + 999) / 1000);
                if (sec != coolSec || coolLabel == null) {   // per frame: build the text once per second
                    coolSec = sec;
                    coolLabel = "DOOMSDAY " + sec + "s";
                }
                label = coolLabel;
                request = false;
                break;
            case READY:
                label = k == THRONE ? ModLang.tr("FURNACE NOVA") : ModLang.tr("DOOMSDAY LANCE");
                if (request) {
                    request = false;
                    if (ps.isDocked) break;
                    state = CHARGE;
                    doomDealt.clear();                   // v42: a new shot, a new % budget per target
                    doomShotSeq++;                       // BH04 prototype: the host keeps a guest shot's budget by this number
                    ModDoom.mine.start(doomShotSeq);
                    levSeq = k == LEVIATHAN && ModLevDoom.is(ModCaps.profile(ps));
                    timer = levSeq ? ModLevDoom.CHARGE_MS : CHARGE_MS[k];
                    lockSpin = ps.spin;
                    desiredSpin = lockSpin;
                    if (levSeq) { ModAnchor.doomsdayClick(ps); ModLevDoom.start(ps); ModDev.ev("v38doom", "charge spin " + (int) lockSpin); }
                    else ModSound.play("doom_charge", 1.0f, 1.0f, 500);
                    Mod.floatText(ps, k == THRONE ? ModLang.tr("FURNACE NOVA CHARGING") : ModLang.tr("DOOMSDAY CHARGING"), COL[k][0], COL[k][1], COL[k][2]);
                    ModSkill.cutIn(ps, k == THRONE ? ModLang.tr("FURNACE NOVA") : ModLang.tr("DOOMSDAY LANCE"), COL[k]);   // v59 item 5
                }
                break;
            case CHARGE:
                lock(ps, j);
                timer -= j;
                label = ModLang.tr("CHARGING");
                if (levSeq) {
                    ModLevDoom.chargeTick(ps, j, COL[k]);
                } else {
                    chargeFx(ps, k, 1 - timer / (float) CHARGE_MS[k]);
                    ModQol.addShake(j / 4000.0f);
                }
                if (timer <= 0) {
                    state = FIRE;
                    timer = levSeq ? ModLevDoom.FIRE_MS : FIRE_MS[k];
                    tickAcc = levSeq ? -ModLevDoom.DAMAGE_DELAY_MS : 0;
                    novaRadius = 200;
                    ModSound.play(levSeq ? "lev_doom_fire" : k == THRONE ? "doom_nova" : "doom_lance", 1.0f, 1.0f, 500);
                    if (levSeq) ModDev.ev("v38doom", "fire t=" + ModLevDoom.sec());
                    ModQol.addShake(0.7f);
                    ModSkill.flash(COL[k], 0.4f);   // v59 item 4: cast flash
                    ModVfx.hitStop();               // v59 item 8 (single player only)
                }
                break;
            case FIRE:
                if (levSeq) turn(ps, j);
                lock(ps, j);
                if (!holdFire || timer > (levSeq ? ModLevDoom.FIRE_MS : FIRE_MS[k]) / 2) timer -= j;   // test switch freezes the lance mid-fire
                label = ModLang.tr("FIRING");
                tickAcc += j;
                if (k == THRONE) novaRadius = Math.min(REACH[k], novaRadius + j * 1.6f);
                while (tickAcc >= TICK_MS[k]) {
                    tickAcc -= TICK_MS[k];
                    damageTick(ps, k);
                }
                fireFx(ps, k);
                ModQol.addShake(j / 900.0f);
                if (timer <= 0) {
                    release(ps);
                    if (levSeq) {
                        ModLevDoom.endRecoil(ps, lockSpin);
                        state = OVER;
                        timer = ModLevDoom.OVER_MS;
                        ModDev.ev("v38doom", "over t=" + ModLevDoom.sec() + " spin " + (int) lockSpin);
                    } else {
                        state = COOL;
                        timer = COOL_MS[k];
                        coolTotal = timer;
                    }
                }
                break;
            case OVER:
                // v38: the titan moves again; its guns and launchers stay offline until the overcharge vents
                timer -= j;
                label = ModLang.tr("VENTING");
                int hold = Math.max(0, Math.min(300, timer));   // guns back exactly when the overcharge ends
                ps.nextShootAlowed = Math.max(ps.nextShootAlowed, hold);
                ps.nextShootMissileAlowed = Math.max(ps.nextShootMissileAlowed, hold);
                if (ps.playerCannons != null) for (PlayerCanon c : ps.playerCannons) c.nextShootAllowed = Math.max(c.nextShootAllowed, hold);
                if (timer <= 0) {
                    state = COOL;
                    timer = COOL_MS[k];
                    coolTotal = timer;
                    ModDev.ev("v38doom", "cool t=" + ModLevDoom.sec());
                }
                break;
            default:
                break;
        }
    }

    /** Immobile, no turning, no weapons while the doomsday charges and fires. */
    private static void lock(PlayerShip ps, long j) {
        if (savedForce < 0) savedForce = ps.maxPouseeForce;
        ps.maxPouseeForce = 0;
        ps.curPouseeForce = 0;
        ps.isPousee = false;
        ps.isBoosterEnabled = false;
        ps.targetAngle = lockSpin;
        ps.spin = lockSpin;
        ps.spinSpeed = 0;
        float damp = (float) Math.pow(0.93, j / 16.0);
        ps.speed.multiply(damp);
        ps.nextShootAlowed = Math.max(ps.nextShootAlowed, 300);
        ps.nextShootMissileAlowed = Math.max(ps.nextShootMissileAlowed, 300);
        if (ps.playerCannons != null) for (PlayerCanon c : ps.playerCannons) c.nextShootAllowed = Math.max(c.nextShootAllowed, 300);
    }

    /** v39 anchor stance (ModAnchor): the planted titan keeps no thrust; shares savedForce with the doomsday lock. */
    static boolean anchorHold;

    static void holdForce(PlayerShip ps) {
        anchorHold = true;
        if (savedForce < 0) savedForce = ps.maxPouseeForce;
        ps.maxPouseeForce = 0;
        ps.curPouseeForce = 0;
    }

    /** Anchor lifted: thrust comes back unless the doomsday still holds the hull. */
    static void anchorRelease(PlayerShip ps) {
        anchorHold = false;
        if (!busy()) release(ps);
    }

    private static void release(PlayerShip ps) {
        if (anchorHold) return;   // v39: still planted, ModAnchor gives the thrust back
        if (savedForce >= 0 && ps != null) {
            ps.maxPouseeForce = savedForce;
        }
        savedForce = -1;
    }

    private static final ArrayList<Element> targets = new ArrayList<Element>();

    /** v38: while the Leviathan lance fires, the hull follows the player's steering at up to 5 deg/s (no translation). */
    private static void turn(PlayerShip ps, long j) {
        if (Math.abs(ps.targetAngle - lockSpin) > 0.01f) desiredSpin = ps.targetAngle;   // new stick input (lock() resets it)
        float d = desiredSpin - lockSpin;
        while (d > 180) d -= 360;
        while (d < -180) d += 360;
        float step = LANCE_TURN_DPS * j / 1000f;
        lockSpin = Element.normalizeSpin(lockSpin + Math.max(-step, Math.min(step, d)));
    }

    private static void damageTick(PlayerShip ps, int k) {
        if (doomShot == null) doomShot = new LaserBeam();
        doomShot.sender = ps;
        doomShot.level = ps.level;
        doomShot.damage = DMG[k] + ps.level * DMG_LVL[k];
        doomShot.destroyedOnImpact = false;
        doomShot.ignoreImactDecalOnTarget = true;
        doomShot.mass = 0.0f;
        doomShot.alterationSpecs = fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs.DEFAULT;
        doomShot.resolveAlteration();
        ModDoom.mine.targets(ObjectRegistry.INSTANCE.game.currentLevel.elements, targets);
        float sz = ps.shipSpec.drawableSize;
        if (k == THRONE) {
            for (int i = 0; i < targets.size(); i++) {
                Element e = targets.get(i);
                if (e.removed) continue;
                if (e.position.distance(ps.position) <= novaRadius + radiusOf(e)) {
                    doomHit(e, DMG[k] + ps.level * DMG_LVL[k], k);
                    ModKretari.scorch(e, null);   // owner 2026-12-02: Furnace Nova ticks are fire hits
                    ModFx.part("fx_fire", e.position.x, e.position.y, 0, 0, 400, 40, 120, 1.0f, 0.5f, 0.15f, 0.9f, true, true);
                    if (e.removed || e.life <= 0) ModFx.boom(e.position.x, e.position.y, Math.max(160, radiusOf(e) * 4), 850, 1.0f, 0.8f, 0.6f);
                }
            }
            // v90: rocks, mines and wreck pieces inside the ring burn up too
            Mod.breakablesInto(targets);
            for (int i = 0; i < targets.size(); i++) {
                Element e = targets.get(i);
                if (e.removed) continue;
                if (e.position.distance(ps.position) <= novaRadius + radiusOf(e) && doomBreak(e)) {
                    ModFx.boom(e.position.x, e.position.y, Math.max(120, radiusOf(e) * 3), 700, 1.0f, 0.7f, 0.4f);
                }
            }
        } else {
            ModFx.local(ps.position, lockSpin, 0, noseY(k, sz), a);   // nose
            b.set(0, -1).applyRotatation(Math.toRadians(lockSpin));  // forward
            float h0 = beamHalfAt(ps, k, 0), h1 = beamHalfAt(ps, k, REACH[k]), grow = growLen(k);   // matches the visible beam
            for (int i = 0; i < targets.size(); i++) {
                Element e = targets.get(i);
                if (e.removed) continue;
                if (inLance(e.position.x - a.x, e.position.y - a.y, b.x, b.y, radiusOf(e), REACH[k], h0, h1, grow)) {
                    doomHit(e, DMG[k] + ps.level * DMG_LVL[k], k);
                    float[] col = COL[k];
                    ModFx.part("fx_core", e.position.x, e.position.y, 0, 0, 260, 60, 180, col[0], col[1], col[2], 1.0f, true, true);
                    if (e.removed || e.life <= 0) ModFx.boom(e.position.x, e.position.y, Math.max(160, radiusOf(e) * 4), 850, 1.0f, 0.85f, 0.7f);
                }
            }
            // v90 (owner 2026-12-16): the lance also breaks asteroids, mines and wreck pieces in its path
            Mod.breakablesInto(targets);
            for (int i = 0; i < targets.size(); i++) {
                Element e = targets.get(i);
                if (e.removed) continue;
                if (inLance(e.position.x - a.x, e.position.y - a.y, b.x, b.y, radiusOf(e), REACH[k], h0, h1, grow) && doomBreak(e)) {
                    ModFx.boom(e.position.x, e.position.y, Math.max(120, radiusOf(e) * 3), 700, 1.0f, 0.85f, 0.7f);
                }
            }
        }
        targets.clear();   // no level elements kept alive between ticks
        if (ModLan.extra && k != DEV) {   // GPT check BH04 prototype: a co-op guest's tick also goes to the host's world
            if (k == THRONE) ModLan.sendDoom(k, ps.position.x, ps.position.y, lockSpin, 0, novaRadius, levSeq, doomShotSeq);
            else ModLan.sendDoom(k, a.x, a.y, lockSpin, beamWidth(ps) / 2, 0, levSeq, doomShotSeq);
        }
    }

    private static int doomShotSeq;

    /** BH04 prototype (host): the doomsday kind of a declared hull (never DEV online-style), and whether it fires the Leviathan sequence. */
    static int declaredKind(fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec s) {
        ModShips.Hull h = s == null ? null : ModShips.hullFor(s);
        if (h == null || !h.doomsday || h.dev) return NONE;
        return "crimson_throne".equals(h.art) ? THRONE : LEVIATHAN;
    }

    static boolean declaredSeq(fr.testudo.spacecorsair.business.loot.stuff.playerShip.PlayerShipSpec s) {
        ModShips.Hull h = s == null ? null : ModShips.hullFor(s);
        return h != null && "leviathan".equals(h.art);
    }
    static LaserBeam guestShot;
    private static int guestShotId = Integer.MIN_VALUE;
    private static final java.util.Map<Element, Float> guestDealt = new java.util.WeakHashMap<Element, Float>();
    private static final ArrayList<Element> guestTargets = new ArrayList<Element>();
    private static final Vector2 ga = new Vector2(), gb = new Vector2();
    static final float GUEST_HALF_MAX = 1500f;   // widest beam half-width a guest may claim

    /** GPT check BH04 prototype (host): one doomsday tick of the co-op guest, fired by its stand-in against this game's enemies,
     *  with the same damage, % caps and per-shot budget as the player's own. Returns targets hit, -1 = refused. */
    static int guestDoomTick(fr.testudo.spacecorsair.business.ennemis.Ennemis from, int level, int k, float ax, float ay, float spin, float half, float nova, boolean seq, int shotId) {
        if (k != LEVIATHAN && k != THRONE) return -1;
        if (seq && k != LEVIATHAN) seq = false;
        if (guestShot == null) guestShot = new LaserBeam();
        if (shotId != guestShotId) { guestShotId = shotId; guestDealt.clear(); ModDoom.guest.start(shotId); }
        guestShot.sender = from;
        guestShot.level = level;
        guestShot.destroyedOnImpact = false;
        guestShot.ignoreImactDecalOnTarget = true;
        guestShot.mass = 0.0f;
        guestShot.alterationSpecs = fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs.DEFAULT;
        guestShot.resolveAlteration();
        float base = DMG[k] + level * DMG_LVL[k];
        float r = Math.max(0, Math.min(REACH[k], nova)), hw = Math.max(0, Math.min(GUEST_HALF_MAX, half));
        ga.set(ax, ay);
        gb.set(0, -1).applyRotatation(Math.toRadians(spin));
        int n = 0;
        ModDoom.guest.targets(ObjectRegistry.INSTANCE.game.currentLevel.elements, guestTargets);
        for (int i = 0; i < guestTargets.size(); i++) {
            Element e = guestTargets.get(i);
            if (e.removed || !guestReaches(e, from, k, r, hw)) continue;
            doomHit(e, base, k, guestShot, guestDealt, seq, ModDoom.guest);
            if (k == THRONE) ModKretari.scorch(e, null);
            n++;
        }
        Mod.breakablesInto(guestTargets);   // owner 2026-12-28: the guest's shot breaks rocks, mines and wrecks here too
        for (int i = 0; i < guestTargets.size(); i++) {
            Element e = guestTargets.get(i);
            if (!e.removed && guestReaches(e, from, k, r, hw) && doomBreak(e, guestShot)) n++;
        }
        guestTargets.clear();
        if (n > 0) ModFx.part("fx_core", from.position.x, from.position.y, 0, 0, 260, 60, 180, COL[k][0], COL[k][1], COL[k][2], 0.6f, true, true);
        return n;
    }

    private static boolean guestReaches(Element e, Element from, int k, float r, float hw) {
        float rad = radiusOf(e);
        if (k == THRONE) return e.position.distance(from.position) <= r + rad;
        float dx = e.position.x - ga.x, dy = e.position.y - ga.y, along = dx * gb.x + dy * gb.y;
        return along >= -rad && along <= REACH[k] && Math.abs(dx * gb.y - dy * gb.x) <= hw + rad;
    }

    /** Full beam width = 60% of the firing titan's width (wingtip to wingtip, from the sprite). */
    static float beamWidth(PlayerShip ps) {
        float sz = ps.shipSpec.drawableSize;
        ModCaps.Profile p = ModCaps.profile(ps);
        float w = p.data >= 0 ? (ModFxData.NAV[p.data][2] - ModFxData.NAV[p.data][0]) * sz : sz * 0.4f;
        return Math.max(sz * 0.2f, w * BEAM_WIDTH);
    }

    /** v90: the titan's wingtip-to-wingtip width (from the sprite's nav box). */
    static float span(PlayerShip ps) {
        float sz = ps.shipSpec.drawableSize;
        ModCaps.Profile p = ModCaps.profile(ps);
        float w = p.data >= 0 ? (ModFxData.NAV[p.data][2] - ModFxData.NAV[p.data][0]) * sz : sz * 0.4f;
        return Math.max(sz * 0.2f / BEAM_WIDTH, w);
    }

    /** v91: doomsday heat for hull overlays (ModX0): 0..1 while charging, 1 while firing, 0 otherwise. */
    static float heat(int k) {
        if (state == FIRE) return 1;
        if (state == CHARGE && CHARGE_MS[k] > 0) return Math.max(0, Math.min(1, 1 - timer / (float) CHARGE_MS[k]));
        return 0;
    }

    /** v91: lance muzzle, ship-local y (-y = forward): the X-0 form's jaw cannon / forked prow, else the nose at 48%. */
    static float noseY(int k, float sz) {
        return k == DEV ? -sz * ModX0.muzzle() : -sz * 0.48f;
    }

    /** v90: lance half-width at distance d from the muzzle: the X-0 cone, or the constant band of the other lances. */
    static float beamHalfAt(PlayerShip ps, int k, float d) {
        if (k != DEV) return beamWidth(ps) / 2;
        return coneHalf(span(ps), d, growLen(k));
    }

    /** Distance over which the lance reaches its full width (0 = constant width). */
    static float growLen(int k) {
        return k == DEV ? REACH[k] * CONE_GROW : 0;
    }

    /** Half-width of the X-0 cone at distance d along a beam that reaches full width at grow. */
    static float coneHalf(float span, float d, float grow) {
        float t = grow <= 0 ? 1 : Math.max(0, Math.min(1, d / grow));
        return span * (CONE_MUZZLE + (CONE_SPAN - CONE_MUZZLE) * t) / 2;
    }

    /** True when a target of radius r at offset (dx, dy) from the muzzle touches a lance pointing along the unit vector (fx, fy):
     *  half-width h0 at the muzzle widening linearly to h1 at distance grow, then h1 out to reach (h0 = h1: a straight band). */
    static boolean inLance(float dx, float dy, float fx, float fy, float r, float reach, float h0, float h1, float grow) {
        float u = dx * fx + dy * fy, v = Math.abs(dx * fy - dy * fx);
        // v50 (Astra v49 #6): a straight band (Leviathan, Throne, guest lances) keeps its pre-v90 reach exactly: centre no
        // further than reach, edges padded by the target radius. Only the X-0 cone uses the exact polygon test below.
        if (grow <= 0 && h0 == h1) return u >= -r && u <= reach && v <= h1 + r;
        if (u < -r || u > reach + r || v > Math.max(h0, h1) + r) return false;
        float g = Math.max(0, Math.min(reach, grow));
        // Astra review: exact circle vs the (convex, mirrored) lance polygon, not the half-width at the centre's distance
        if (u >= 0 && u <= reach && v <= (g <= 0 || u >= g ? h1 : h0 + (h1 - h0) * u / g)) return true;
        float r2 = r * r;
        return segD2(u, v, 0, 0, 0, h0) <= r2                        // muzzle end
            || (g > 0 && segD2(u, v, 0, h0, g, h1) <= r2)             // widening edge
            || segD2(u, v, g, g > 0 ? h1 : h0, reach, h1) <= r2       // full-width edge
            || segD2(u, v, reach, 0, reach, h1) <= r2;                // far end
    }

    /** Squared distance from (px, py) to the segment (ax, ay)-(bx, by). */
    static float segD2(float px, float py, float ax, float ay, float bx, float by) {
        float vx = bx - ax, vy = by - ay, l2 = vx * vx + vy * vy;
        float t = l2 <= 0 ? 0 : Math.max(0, Math.min(1, ((px - ax) * vx + (py - ay) * vy) / l2));
        float x = ax + vx * t - px, y = ay + vy * t - py;
        return x * x + y * y;
    }

    /** v90 (owner 2026-12-16): world objects a doomsday destroys besides ships: asteroids of every kind, mines and solid
     *  wreck pieces (derelicts and kept flagship wrecks too). Ships and stations: ModDoom. Never portals or invincible props. */
    static boolean breakable(Element e) {
        if (e == null || e.removed || e.invincible || e.isPlayer) return false;
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.Ennemis) return false;
        if (e instanceof ModWreck) return !((ModWreck) e).visualOnly;
        return e instanceof fr.testudo.spacecorsair.business.world.Asteroid || e instanceof fr.testudo.spacecorsair.business.world.Mine;
    }

    /** Damage that survives the worst level mitigation (4% at 6+ levels under) and the usual % cuts and shields, so the hit
     *  normally kills; finish() covers the rest. */
    static float lethal(Element e) {
        return Math.max(1e5f, (Math.max(0, e.life) + Math.max(0, e.maxLife)) * 100f);
    }

    /** v90: one doomsday hit on a rock, mine or wreck piece through the normal hit path (loot, mine blast, kept-wreck records);
     *  if anything still leaves it standing, a direct lethal hit finishes it. True when it is gone. */
    static boolean doomBreak(Element e) { return doomBreak(e, doomShot); }

    private static boolean doomBreak(Element e, LaserBeam doomShot) {
        if (!breakable(e)) return false;
        doomShot.damage = lethal(e);
        try { e.applyProjectileHit(doomShot); } catch (Throwable t) { ModFault.log("ModTitan.doomBreak", t); }
        finish(e, doomShot);
        return e.removed || e.life <= 0;
    }

    /** v50 (Astra v49 #4, hooks97_achdmg): damage-dealt achievement credit for one projectile hit (Element.applyProjectileHit,
     *  after level mitigation). A doomsday shot carries a lethal overkill (up to 100x the hull) or a 0.001 marker on capped
     *  targets, so it credits at most the hull the target still has. Every other shot keeps the stock credit. */
    public static int achDamage(Element e, float dmg, fr.testudo.spacecorsair.business.projectiles.Projectile p) {
        if (p != null && (p == doomShot || p == guestShot) && e != null) dmg = e.invincible ? 0 : Math.min(dmg, Math.max(0f, e.life));
        return (int) dmg;
    }

    /** Achievement credit for hull a capped doomsday slice takes straight off the target (bypasses applyProjectileHit). */
    private static void creditSlice(Element sender, float slice) {
        try {
            if (sender != null && sender.isPlayer && slice > 0)
                fr.testudo.spacecorsair.game.achievements.AchievementEventListener.addDamageMadeByPlayer((int) slice);
        } catch (Throwable t) {
            ModFault.log("ModTitan.creditSlice", t);
        }
    }

    /** Last resort after a lethal projectile hit: a target still alive (not invincible) takes its whole hull directly. */
    private static void finish(Element e, LaserBeam shot) {
        try {
            if (!e.removed && e.life > 0 && !e.invincible) e.applyDamage(lethal(e), shot.sender, shot);
        } catch (Throwable t) {
            ModFault.log("ModTitan.finish", t);
        }
    }

    /** Titan-class targets (mission bosses, faction capitals) tank doomsdays: each tick takes a small slice of their hull. */
    static final java.util.Map<Element, Boolean> titanClass = new java.util.WeakHashMap<Element, Boolean>();

    static boolean isTitanClass(Element e) {
        return titanClass.containsKey(e) || ModBoss.isBoss(e);
    }

    /** v42 (owner 2026-11-03 23:33/23:34, Q1): doomsday damage. One whole shot takes at most 10% of a titan's hull and 15% of a
     *  capital's, flagship's or mission boss's, spread evenly over the lance ticks; this % damage ignores resistances and shields. Every other ship takes a fixed 100,000 damage per
     *  second (split per beam tick), which does go through its resistances and shields. */
    static final float DOOM_TITAN_PCT = 0.10f, DOOM_BIG_PCT = 0.15f, DOOM_FIXED_PER_S = 100000f;   // Spartan Leviathan (#1 human titan)
    static final float DOOM_TITAN_PCT_OTHER = 0.07f, DOOM_BIG_PCT_OTHER = 0.10f;                   // every other titan (owner 23:35)
    // Owner 23:36 (kept as a note, audit I2 removed the unused constants): an alien (Kre'tari) titan's doomsday would deal
    // 15% vs titans and 20% vs bosses. No flyable alien titan has a doomsday yet.
    /** % hull already taken from each target by the current shot (cleared when a new shot charges). */
    static final java.util.Map<Element, Float> doomDealt = new java.util.WeakHashMap<Element, Float>();

    /** Damage ticks in one whole shot. The % cap is split over them, so a target held for the whole shot loses the full cap. */
    static int shotTicks(int k, boolean levSeq) {
        return (levSeq ? ModLevDoom.FIRE_MS - ModLevDoom.DAMAGE_DELAY_MS : FIRE_MS[k]) / TICK_MS[k];
    }

    private static void doomHit(Element e, float base, int k) { doomHit(e, base, k, doomShot, doomDealt, levSeq, ModDoom.mine); }

    /** One tick on one target, by its status when the shot started (ModDoom). */
    private static void doomHit(Element e, float base, int k, LaserBeam shot, java.util.Map<Element, Float> dealt, boolean seq, ModDoom.Shot s) {
        int kind = s.kindOf(e);
        if (kind == ModDoom.STATION) {
            float step = doomStep(e, ModStationGuns.doomShare(), k, dealt, seq);
            if (step > 0) ModStationGuns.doomed(e, step);
            return;
        }
        boolean domed = e.invincible && ModTitanAI.domed(e);   // owner 2026-12-28: the Spartan dome does not stop a doomsday
        if (domed) e.invincible = false;
        try {
            if (kind == ModDoom.SPARED) sparedHit(e, k, shot, dealt, seq, s);
            else foeHit(e, k, shot, dealt, seq);
        } finally {
            if (domed && !e.removed) e.invincible = true;
        }
    }

    /** This tick's part of a per-shot share of the hull, 0 when the shot's share is used up. */
    static float doomStep(Element e, float pct, int k, java.util.Map<Element, Float> dealt, boolean seq) {
        Float done = dealt.get(e);
        float d0 = done == null ? 0 : done, step = Math.min(pct / shotTicks(k, seq), pct - d0);
        if (step <= 0) return 0;
        dealt.put(e, d0 + step);
        return step;
    }

    /** Hull share one whole shot takes from a capped target, -1 = no cap (destroyed). */
    static float doomCap(Element e, boolean levSeq) {
        float tp = levSeq ? DOOM_TITAN_PCT : DOOM_TITAN_PCT_OTHER, bp = levSeq ? DOOM_BIG_PCT : DOOM_BIG_PCT_OTHER;
        boolean flagship = ModCapitals.cap(e) != null;
        if (flagship && ModPoliceTitan.isPoliceTitan(e)) return tp;                 // police titans are titans
        if (flagship || ModBoss.isBoss(e)) return bp;
        if (titanClass.containsKey(e)) return tp;
        if (e instanceof fr.testudo.spacecorsair.business.ennemis.Ennemis
            && ModV35.enemyClass((fr.testudo.spacecorsair.business.ennemis.Ennemis) e) >= ModShips.CAPITAL) return bp;
        return -1;
    }

    /** Not hostile when the shot started: 85% less (15% of the hull, or 15% of the cap), straight off the hull. */
    static void sparedHit(Element e, int k, LaserBeam shot, java.util.Map<Element, Float> dealt, boolean seq, ModDoom.Shot s) {
        if (e.invincible) return;   // mission props
        float cap = doomCap(e, seq), step = doomStep(e, (cap > 0 ? cap * ModCcef.doomScale(e) : 1f) * ModDoom.SPARED_SHARE, k, dealt, seq);
        if (step <= 0) return;
        float slice = e.maxLife * step;
        // enemies (burrowed) and pirate stations are nobody's friends: only neutral ships get the free first shot
        boolean accident = (e instanceof fr.testudo.spacecorsair.business.world.civil.CivilShip || ModCcef.isSweeper(e)) && s.accident(e);
        if (e.life - slice > 1) {
            takeSlice(e, slice, shot, !accident);
            if (accident) return;   // no anger, wanted level or standing loss
            shot.damage = 0.001f;
            e.applyProjectileHit(shot);
        } else {
            shot.damage = lethal(e);   // the shot destroys it: the normal kill path, with its consequences
            float before = e.life;
            e.applyProjectileHit(shot);
            if (e.life < before) finish(e, shot);
        }
    }

    /** Hull straight off, no resistances and no shield. counts = it adds to what the ship remembers as damage by the player
     *  (anger; for flagships also the standing loss, pursuit and reward when destroyed). */
    private static void takeSlice(Element e, float slice, LaserBeam shot, boolean counts) {
        e.life -= slice;
        if (counts && e instanceof fr.testudo.spacecorsair.business.world.civil.CivilShip)
            ((fr.testudo.spacecorsair.business.world.civil.CivilShip) e).damageRecievedByPlayer += (int) slice;
        creditSlice(shot.sender, slice);
        ModTestKit.slice(shot.sender, e, slice);   // dev test kit (test profile only)
        ModReaver.slice(shot.sender, e, slice);   // owner 2026-12-03: Furnace Nova slices feed Reaver lifesteal
        e.lifeInPourc = e.maxLife > 0 ? 100f * e.life / e.maxLife : 0;
        fr.testudo.spacecorsair.display.hud.InfoBarEnnemis bar = e instanceof fr.testudo.spacecorsair.business.world.station.DestroyablePirateStation
            ? ((fr.testudo.spacecorsair.business.world.station.DestroyablePirateStation) e).lifeBar : e.lifeBar;   // it hides Element's field
        if (bar != null) bar.setValue(e.lifeInPourc);
    }

    private static void foeHit(Element e, int k, LaserBeam doomShot, java.util.Map<Element, Float> doomDealt, boolean levSeq) {
        int tickMs = TICK_MS[k];
        float pct = doomCap(e, levSeq);
        if (pct > 0) {
            float step = doomStep(e, pct, k, doomDealt, levSeq);
            if (step <= 0) return;                       // this shot's share is used up
            float slice = e.maxLife * step * ModCcef.doomScale(e);   // CCEF: half of the capped share
            if (e.life - slice > 1) {
                takeSlice(e, slice, doomShot, true);
                doomShot.damage = 0.001f;               // still a hit by the player (aggro, hostility, kill credit)
            } else {
                doomShot.damage = e.life + e.maxLife;    // the slice finishes it: the normal kill path
            }
        } else {
            // v90 (owner 2026-12-16 "make sure doomsday weapons actually destroy enemy entities"): the old fixed 100,000/s went
            // through level mitigation (down to 4%), faction and police cuts and shields, so tough ships outlived the lance.
            // Every ship without a % cap now dies on the first tick that touches it, through the normal kill path.
            if (e.isPlayer || ModLan.isProxy(e) || ModLan.isAlly(e)) {
                // Astra review: a PvP stand-in keeps the old fixed damage (the host forwards its hull loss; a kill would skip that)
                doomShot.damage = DOOM_FIXED_PER_S * tickMs / 1000f;
                e.applyProjectileHit(doomShot);
                return;
            }
            doomShot.damage = Math.max(DOOM_FIXED_PER_S * tickMs / 1000f, lethal(e));
            float before = e.life;
            e.applyProjectileHit(doomShot);
            // a hit the game refused (side rules) leaves the hull untouched: never force those
            if (e.life < before) finish(e, doomShot);
            return;
        }
        e.applyProjectileHit(doomShot);
    }

    private static float radiusOf(Element e) {
        try {
            Vector2 d = e.getPhysicDimension();
            return d == null ? 40 : Math.max(d.x, d.y) / 2;
        } catch (Exception x) {
            return 40;
        }
    }

    private static void chargeFx(PlayerShip ps, int k, float t) {
        float sz = ps.shipSpec.drawableSize;
        float[] col = COL[k];
        if (k == THRONE) {
            // the furnace core swells and vents
            float r = sz * (0.1f + 0.35f * t);
            ModFx.part("fx_core", ps.position.x, ps.position.y, 0, 0, 120, r, r * 1.1f, 1.0f, 0.55f, 0.15f, 0.5f + 0.5f * t, true, true);
            if (Math.random() < 0.5) {
                double ang = Math.random() * Math.PI * 2;
                float d = sz * 0.9f;
                float x = ps.position.x + (float) Math.cos(ang) * d, y = ps.position.y + (float) Math.sin(ang) * d;
                ModFx.part("fx_fire", x, y, (ps.position.x - x) * 1.8f, (ps.position.y - y) * 1.8f, 520, 50, 20, 1.0f, 0.5f, 0.15f, 0.9f, true, true);
            }
        } else {
            ModFx.local(ps.position, lockSpin, 0, noseY(k, sz), a);
            float r = sz * (0.05f + 0.3f * t);
            ModFx.part("fx_core", a.x, a.y, 0, 0, 100, r, r, col[0], col[1], col[2], 0.6f + 0.4f * t, true, true);
            // energy drawn into the nose
            if (Math.random() < 0.7) {
                double ang = Math.random() * Math.PI * 2;
                float d = sz * ModFx.rnd(0.4f, 0.8f);
                float x = a.x + (float) Math.cos(ang) * d, y = a.y + (float) Math.sin(ang) * d;
                ModFx.part("fx_spark", x, y, (a.x - x) * 2.2f, (a.y - y) * 2.2f, 450, 18, 8, col[0], col[1], col[2], 1.0f, true, true);
                ModFx.lastStretch(0.05f);
            }
            // arcs between hull lights and the nose
            ModCaps.Profile p = ModCaps.profile(ps);
            if (p.data >= 0 && Math.random() < 0.5) {
                float[] l = ModFxData.LIGHTS[p.data];
                int o = 5 * (int) (Math.random() * (l.length / 5));
                if (o + 1 < l.length) {
                    ModFx.local(ps.position, lockSpin, l[o] * sz, l[o + 1] * sz, b);
                    zigzag(b.x, b.y, a.x, a.y, col);
                }
            }
        }
    }

    private static void zigzag(float x1, float y1, float x2, float y2, float[] col) {
        float px = x1, py = y1;
        for (int s = 1; s <= 6; s++) {
            float t = s / 6.0f;
            float nx = x1 + (x2 - x1) * t + (s < 6 ? ModFx.rnd(-25, 25) : 0);
            float ny = y1 + (y2 - y1) * t + (s < 6 ? ModFx.rnd(-25, 25) : 0);
            ModFx.line(px, py, nx, ny, col[0] * 0.6f + 0.4f, col[1] * 0.6f + 0.4f, col[2] * 0.6f + 0.4f, 0.9f);
            px = nx;
            py = ny;
        }
    }

    private static void fireFx(PlayerShip ps, int k) {
        float sz = ps.shipSpec.drawableSize;
        float[] col = COL[k];
        if (k == THRONE) {
            // expanding ring of fire around the hull
            for (int n = 0; n < 9; n++) {
                double ang = Math.random() * Math.PI * 2;
                float rr = novaRadius * ModFx.rnd(0.85f, 1.05f);
                float x = ps.position.x + (float) Math.cos(ang) * rr, y = ps.position.y + (float) Math.sin(ang) * rr;
                float tx = (float) -Math.sin(ang) * 320, ty = (float) Math.cos(ang) * 320;
                ModFx.part("fx_fire", x, y, tx, ty, 650, 140, 300, 1.0f, ModFx.rnd(0.35f, 0.65f), 0.12f, 1.0f, true, true);
            }
            for (int n = 0; n < 3; n++) {
                double ang = Math.random() * Math.PI * 2;
                float rr = novaRadius * ModFx.rnd(0.2f, 0.8f);
                ModFx.part("fx_fire", ps.position.x + (float) Math.cos(ang) * rr, ps.position.y + (float) Math.sin(ang) * rr, 0, 0, 500, 120, 260, 1.0f, 0.45f, 0.1f, 0.7f, true, true);
            }
            ModFx.part("fx_shock", ps.position.x, ps.position.y, 0, 0, 400, novaRadius * 1.8f, novaRadius * 2.15f, 1.0f, 0.55f, 0.15f, 0.9f, true, true);
            ModFx.part("fx_glow", ps.position.x, ps.position.y, 0, 0, 120, novaRadius * 2.3f, novaRadius * 2.3f, 1.0f, 0.45f, 0.1f, 0.45f, true, false);
        }
    }

    static final String LANCE_CORE = "vfx_lance_core";

    /** Beam drawn every frame while firing (from ModCaps.drawOver). */
    static void drawOver(PlayerShip ps, ModCaps.Profile p) {
        if (state != FIRE && state != CHARGE) return;
        int k = kind(p);
        if (k == NONE) return;
        float sz = ps.shipSpec.drawableSize;
        float[] col = COL[k];
        long now = System.currentTimeMillis();
        if (state == CHARGE) {
            // v24 charge glyph (vfx_doomsday_charge): swells and spins up at the nose (lance) or around the furnace core (nova)
            float t = Math.max(0, Math.min(1, 1 - timer / (float) CHARGE_MS[k]));
            float spin = (now % 100000L) * (0.03f + 0.25f * t);
            float pulse = 0.9f + 0.1f * (float) Math.sin(now / 70.0d);
            if (k == THRONE) {
                float d = sz * (0.6f + 0.9f * t) * pulse;
                ModFx.spr("vfx_doomsday_charge", ps.position.x, ps.position.y, d, d, spin, 1.0f, 0.55f, 0.18f, 0.35f + 0.65f * t, true);
            } else {
                ModFx.local(ps.position, lockSpin, 0, noseY(k, sz), a);
                float d = sz * (0.25f + 0.65f * t) * pulse;
                ModFx.spr("vfx_doomsday_charge", a.x, a.y, d, d, spin, col[0] * 0.7f + 0.3f, col[1] * 0.7f + 0.3f, col[2] * 0.7f + 0.3f, 0.35f + 0.65f * t, true);
            }
            return;
        }
        if (k == THRONE) {
            // v24 furnace nova ring (vfx_nova_ring) riding the damage radius; the fire particles stay on top
            float fadeN = Math.min(1, timer / 500.0f);
            float d = novaRadius * 2.0f;
            ModFx.spr("vfx_nova_ring", ps.position.x, ps.position.y, d, d, (now / 30.0f) % 360, 1.0f, 0.6f, 0.2f, 0.95f * fadeN, true);
            ModFx.spr("vfx_nova_ring", ps.position.x, ps.position.y, d * 0.94f, d * 0.94f, -(now / 45.0f) % 360, 1.0f, 0.85f, 0.55f, 0.45f * fadeN, true);
            return;
        }
        ModFx.local(ps.position, lockSpin, 0, noseY(k, sz), a);
        b.set(0, -1).applyRotatation(Math.toRadians(lockSpin));
        float fade = levSeq ? Math.min(1, timer / 500.0f) * Math.min(1, (ModLevDoom.FIRE_MS - timer) / 150.0f)
            : Math.min(1, timer / 400.0f) * Math.min(1, (FIRE_MS[k] - timer) / 150.0f);
        float len = REACH[k];
        float ex = a.x + b.x * len, ey = a.y + b.y * len;
        float wob = 0.9f + (float) Math.random() * 0.2f;
        if (k == DEV) { drawCone(ps, k, col, fade, wob, len, now); return; }
        float bw = beamWidth(ps);
        // soft halo, then a flat-topped band as wide as the damage band, then a white-hot core
        ModFx.strip("fx_beam", a.x, a.y, ex, ey, bw * 1.9f * wob, col[0], col[1], col[2], 0.6f * fade, true);
        ModFx.strip("fx_lance", a.x, a.y, ex, ey, bw * wob, col[0] * 0.6f + 0.4f, col[1] * 0.6f + 0.4f, col[2] * 0.6f + 0.4f, 0.8f * fade, true);
        if (ModFx.tex(LANCE_CORE) != null) {
            // v24 core layer (vfx_lance_core, 256x1024, tiles along T): repeated at its own 1:4 aspect, scrolling outward
            float cw = bw * 0.55f;
            float rep = len / (cw * 4.0f);
            float off = -((now % 100000L) / 1000.0f) * 2.2f;
            float rot = (float) Math.toDegrees(Math.atan2(ey - a.y, ex - a.x)) - 90.0f;
            ModFx.sprUV(LANCE_CORE, (a.x + ex) / 2, (a.y + ey) / 2, cw, len, rot, 1, 1, 1, 0.95f * fade, true, 0, off, 1, off + rep, true);
        } else {
            ModFx.strip("fx_lance", a.x, a.y, ex, ey, bw * 0.45f, 1, 1, 1, 0.9f * fade, true);
        }
        ModFx.spr("fx_core", a.x, a.y, bw * 1.6f * wob, bw * 1.6f * wob, 0, col[0], col[1], col[2], fade, true);
        ModFx.spr("fx_streak", a.x, a.y, sz * 1.2f, sz * 0.3f, lockSpin, 1, 1, 1, 0.7f * fade, true);
        // rolling energy along the beam
        if (Math.random() < 0.8) {
            float t = (float) Math.random();
            ModFx.part("fx_glow", a.x + b.x * len * t, a.y + b.y * len * t, b.x * 900, b.y * 900, 300, sz * 0.12f, sz * 0.05f, col[0], col[1], col[2], 0.8f, true, true);
        }
    }

    /** v90: the X-0 lance drawn as the same cone as its hit-box: CONE_SEGMENTS widening slices out to the full width, then one
     *  full-width slice to the end. Layers as the straight lance: halo, band, scrolling white core, muzzle flare. */
    private static void drawCone(PlayerShip ps, int k, float[] col, float fade, float wob, float len, long now) {
        float sz = ps.shipSpec.drawableSize;
        float grow = Math.min(len, growLen(k));
        float full = 2 * beamHalfAt(ps, k, len);
        boolean core = ModFx.tex(LANCE_CORE) != null;
        float cwFull = full * 0.55f;
        float off = -((now % 100000L) / 1000.0f) * 2.2f;
        float rot = (float) Math.toDegrees(Math.atan2(b.y, b.x)) - 90.0f;
        int n = CONE_SEGMENTS;
        for (int i = 0; i <= n; i++) {
            float d0 = i < n ? grow * i / n : grow, d1 = i < n ? grow * (i + 1) / n : len;
            if (d1 - d0 < 1) continue;
            float w = 2 * beamHalfAt(ps, k, (d0 + d1) / 2);   // band and core = hit-box width; only the halo wobbles
            float x0 = a.x + b.x * d0, y0 = a.y + b.y * d0, x1 = a.x + b.x * d1, y1 = a.y + b.y * d1;
            ModFx.strip("fx_beam", x0, y0, x1, y1, w * 1.9f * wob, col[0], col[1], col[2], 0.6f * fade, true);
            ModFx.strip("fx_lance", x0, y0, x1, y1, w, col[0] * 0.6f + 0.4f, col[1] * 0.6f + 0.4f, col[2] * 0.6f + 0.4f, 0.8f * fade, true);
            if (core) {
                // vfx_lance_core tiles along T at the full beam's 1:4 aspect, so the scroll runs on unbroken across slices
                float v0 = off + d0 / (cwFull * 4.0f), v1 = off + d1 / (cwFull * 4.0f);
                ModFx.sprUV(LANCE_CORE, (x0 + x1) / 2, (y0 + y1) / 2, w * 0.55f, d1 - d0, rot, 1, 1, 1, 0.95f * fade, true, 0, v0, 1, v1, true);
            } else {
                ModFx.strip("fx_lance", x0, y0, x1, y1, w * 0.45f, 1, 1, 1, 0.9f * fade, true);
            }
        }
        float m = Math.max(sz * 0.12f, 2 * beamHalfAt(ps, k, 0) * 4);   // muzzle flare sized to the thin end
        ModFx.spr("fx_core", a.x, a.y, m * wob, m * wob, 0, col[0], col[1], col[2], fade, true);
        ModFx.spr("fx_streak", a.x, a.y, sz * 0.8f, sz * 0.2f, lockSpin, 1, 1, 1, 0.7f * fade, true);
        if (Math.random() < 0.8) {
            float t = (float) Math.random();
            ModFx.part("fx_glow", a.x + b.x * len * t, a.y + b.y * len * t, b.x * 900, b.y * 900, 300, sz * 0.12f, sz * 0.05f, col[0], col[1], col[2], 0.8f, true, true);
        }
    }

    // ------------------------------------------------------------------ v90 emulator check (/data/local/tmp/corsair_doomtest)
    private static boolean dtOn, dtFired;
    private static final ArrayList<Element> dtSet = new ArrayList<Element>();
    private static final ArrayList<String> dtName = new ArrayList<String>();
    private static final ArrayList<Boolean> dtWant = new ArrayList<Boolean>();

    /** Once a second from ModCaps.tick. Rising edge: an over-levelled enemy, a wide-out enemy, a big asteroid, a mine and a
     *  wreck piece placed in the lance, one enemy beside the thin muzzle end, then the doomsday fires. When the shot is over,
     *  logcat "ModTest v90doom result ..." lists every target (want = should be destroyed). Never present on a phone. */
    static void doomTest(PlayerShip ps, boolean on) {
        try {
            if (on && !dtOn) dtPlace(ps);
            dtOn = on;
            if (dtSet.isEmpty()) return;
            if (state == FIRE) dtFired = true;
            if (dtFired && state != FIRE && state != CHARGE) {
                int ok = 0;
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < dtSet.size(); i++) {
                    Element e = dtSet.get(i);
                    boolean gone = e.removed || e.life <= 0;
                    boolean good = gone == dtWant.get(i);
                    if (good) ok++;
                    sb.append(' ').append(dtName.get(i)).append(gone ? "=gone" : "=alive(" + Math.round(e.life) + "/" + Math.round(e.maxLife) + ")").append(good ? "" : "!");
                }
                ModDev.ev("v90doom", "result " + ok + "/" + dtSet.size() + (ok == dtSet.size() ? " PASS" : " FAIL") + sb);
                dtSet.clear(); dtName.clear(); dtWant.clear();
                dtFired = false;
            }
        } catch (Throwable t) {
            ModDev.ev("v90doom", "error " + t);
        }
    }

    private static void dtPlace(PlayerShip ps) {
        int k = kind(ps);
        dtSet.clear(); dtName.clear(); dtWant.clear(); dtFired = false;
        if (k == NONE || k == THRONE) { ModDev.ev("v90doom", "skip kind " + k); return; }
        float sp = span(ps), sz = ps.shipSpec.drawableSize, s = ps.spin;
        ModFx.local(ps.position, s, 0, noseY(k, sz), a);
        int lvl = Math.max(1, ObjectRegistry.INSTANCE.game.playerInfo.level);
        float h150 = beamHalfAt(ps, k, 150);
        ModDev.ev("v90doom", "place kind " + k + " span " + Math.round(sp) + " half@0 " + Math.round(beamHalfAt(ps, k, 0)) + " half@150 " + Math.round(h150)
            + " half@end " + Math.round(beamHalfAt(ps, k, REACH[k])) + " grow " + Math.round(growLen(k)));
        fr.testudo.spacecorsair.business.ennemis.Ennemis e1 = fr.testudo.spacecorsair.business.ennemis.EnnemisFactory.newDefensor(lvl + 12);
        dtEnemy(e1, s, 0, 700, "enemy_lvl+12_axis", true);
        fr.testudo.spacecorsair.business.ennemis.Ennemis e2 = fr.testudo.spacecorsair.business.ennemis.EnnemisFactory.newAlbatros(lvl);
        dtEnemy(e2, s, sp * 0.38f, 1900, "enemy_wide_far", true);
        fr.testudo.spacecorsair.business.ennemis.Ennemis e3 = fr.testudo.spacecorsair.business.ennemis.EnnemisFactory.newAlbatros(lvl);
        float side = h150 + radiusOf(e3) + 120;   // just outside the thin muzzle end
        dtEnemy(e3, s, side, 150, "enemy_beside_muzzle", false);
        fr.testudo.spacecorsair.business.world.BigAsteroid r = fr.testudo.spacecorsair.business.factory.GamePools.newBigAsteroid();
        r.init(dtAt(s, -sp * 0.1f, 1100), new Vector2(0, 0), 0);
        dtAdd(r, "big_asteroid", true);
        fr.testudo.spacecorsair.business.world.Asteroid r2 = fr.testudo.spacecorsair.business.factory.GamePools.newAsteroid();
        r2.init(dtAt(s, sp * 0.2f, 2300), new Vector2(0, 0), 0);
        dtAdd(r2, "asteroid", true);
        fr.testudo.spacecorsair.business.world.Mine m = fr.testudo.spacecorsair.business.factory.GamePools.newMine()
            .init(dtAt(s, 0, 1500), new Vector2(0, 0), 0.0f, fr.testudo.spacecorsair.business.ennemis.MineSpec.MINESPEC_2);
        dtAdd(m, "mine", true);
        ModWreck w = new ModWreck();
        w.tex = null; w.art = "wreck_edge";
        w.w = 220; w.h = 220; w.u0 = 0; w.v0 = 0; w.u1 = 1; w.v1 = 1;
        w.getPhysicDimension().set(220, 220);
        w.maxLife = 50000; w.life = w.maxLife; w.srcLevel = lvl; w.srcClass = 2;
        w.position.set(dtAt(s, sp * 0.1f, 1250));
        w.speed.set(0, 0);
        ModWreck.add(w);
        dtSet.add(w); dtName.add("wreck_piece"); dtWant.add(true);
        // fire now
        if (state == COOL) { timer = 0; }
        state = READY;
        request = true;
    }

    private static Vector2 dtAt(float spin, float perp, float along) {
        Vector2 v = new Vector2(perp, -along).applyRotatation(Math.toRadians(spin));
        return v.add(a);
    }

    private static void dtEnemy(fr.testudo.spacecorsair.business.ennemis.Ennemis e, float spin, float perp, float along, String n, boolean want) {
        e.position.set(dtAt(spin, perp, along));
        e.updateSapCoords();
        e.setIaDisabled();
        e.addToCurrentLevel();
        dtSet.add(e); dtName.add(n); dtWant.add(want);
    }

    private static void dtAdd(Element e, String n, boolean want) {
        ObjectRegistry.INSTANCE.game.currentLevel.toAdd.add(e);
        dtSet.add(e); dtName.add(n); dtWant.add(want);
    }

    // ------------------------------------------------------------------ DOOMSDAY button over the game view
    // weak: a destroyed game activity (and its view tree) must not stay reachable from a static field
    private static java.lang.ref.WeakReference<Button> btn;
    private static java.lang.ref.WeakReference<Activity> uiAct;

    /** From ModScroll.attach (CommonActivity.onResume) for the game activity. */
    public static void attachUi(final Activity act) {
        try {
            if (!act.getClass().getName().endsWith(".Main")) return;
            if (btn != null && btn.get() != null && uiAct != null && uiAct.get() == act) return;
            final float d = act.getResources().getDisplayMetrics().density;
            final Button bt = new Button(act);
            bt.setAllCaps(false);
            bt.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.0f);
            bt.setTextColor(Color.WHITE);
            bt.setPadding((int) (14 * d), (int) (6 * d), (int) (14 * d), (int) (6 * d));
            bt.setMinWidth(0);
            bt.setMinimumWidth(0);
            bt.setMinHeight(0);
            bt.setMinimumHeight(0);
            bt.setVisibility(View.GONE);
            bt.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) { request = true; }
            });
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            lp.bottomMargin = (int) (64 * d);
            act.addContentView(bt, lp);
            // Below DOOMSDAY (bottom margin 64 dp), clear of the skill at +150 dp.
            final Button forms = new Button(act);
            forms.setAllCaps(false);
            forms.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
            forms.setTextColor(Color.WHITE);
            forms.setPadding(0, 0, 0, 0);
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(8 * d);
            bg.setColor(0xD0103028);
            bg.setStroke((int) (2 * d), 0xFF69E8A0);
            forms.setBackgroundDrawable(bg);
            forms.setVisibility(View.GONE);
            forms.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    fr.testudo.spacecorsair.business.loot.SpaceObjectType t = ModV35.currentShip();
                    if (ModX0.isDev(t) && inGame()) ModRefitPanel.forms(act, t);
                }
            });
            FrameLayout.LayoutParams fp = new FrameLayout.LayoutParams((int) (96 * d), (int) (48 * d),
                Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            fp.bottomMargin = (int) (10 * d);
            act.addContentView(forms, fp);
            btn = new java.lang.ref.WeakReference<Button>(bt);
            uiAct = new java.lang.ref.WeakReference<Activity>(act);
            final Handler h = new Handler(Looper.getMainLooper());
            h.post(new Runnable() {
                String lastText = null;
                int lastKind = -1;
                boolean lastReady;

                public void run() {
                    if (act.isFinishing() || btn == null || btn.get() != bt) return;
                    try {
                        // hidden whenever the game loop is not running (title screen, menus, pause)
                        boolean vis = show && System.currentTimeMillis() - lastTick < 700 && inGame();
                        if ((bt.getVisibility() == View.VISIBLE) != vis) bt.setVisibility(vis ? View.VISIBLE : View.GONE);
                        String s = label;
                        if (vis && s != null && !s.equals(lastText)) {
                            bt.setText(s);
                            lastText = s;
                        }
                        boolean ready = state == READY;
                        int k = uiKind;
                        boolean showForms = vis && k == DEV;
                        if ((forms.getVisibility() == View.VISIBLE) != showForms) {
                            if (showForms) forms.setText(ModLang.tr("FORMS"));
                            forms.setVisibility(showForms ? View.VISIBLE : View.GONE);
                        }
                        if (vis && (k != lastKind || ready != lastReady)) {
                            float[] col = COL[Math.max(0, Math.min(3, k))];
                            int c = Color.rgb((int) (col[0] * 255), (int) (col[1] * 255), (int) (col[2] * 255));
                            GradientDrawable g = new GradientDrawable();
                            g.setCornerRadius(8 * d);
                            g.setColor(ready ? Color.argb(210, (int) (col[0] * 120), (int) (col[1] * 120), (int) (col[2] * 120)) : 0xA0101820);
                            g.setStroke((int) (2 * d), ready ? c : 0xFF4A5560);
                            bt.setBackgroundDrawable(g);
                            bt.setTextColor(ready ? Color.WHITE : 0xFFAAB4BE);
                            lastKind = k;
                            lastReady = ready;
                        }
                    } catch (Throwable t) {
                        // UI is cosmetic
                    }
                    h.postDelayed(this, 200);
                }
            });
        } catch (Throwable t) {
            // no button: the doomsday just stays unavailable
        }
    }

    /** False while the splash/loading screen, the pause menu or the in-game menu is up. */
    static boolean inGame() {
        try {
            if (fr.testudo.spacecorsair.utils.SplashscreenDisplayer.isDisplaying()) return false;
            if (fr.testudo.spacecorsair.utils.MenuDisplayer.isMenuDisplaying) return false;
            fr.testudo.spacecorsair.game.Game g = ObjectRegistry.INSTANCE.game;
            return g != null && g.started && !g.gameThread.paused;
        } catch (Throwable t) {
            return true;
        }
    }

    // ------------------------------------------------------------------ descriptions
    /** Audit B11 (owner 2026-11-17): the Leviathan skill text is built from the code's own numbers, EN and ES. */
    public static String leviathanSkill(ModShips.Hull h) {
        // re-trace B11: the titan's own passive line comes first, as before the audit fix (numbers from the hull and weapon code)
        String ti = ModLang.tr("<b>Titan</b>: +{0}% laser damage, +{1}% shield capacity, heavy turrets ({2}x damage per shot), {3} siege-missile tubes ({4}x damage, {5}% wider blast, slower reload).");
        ti = fill(ti, String.valueOf(Math.round((h.dmg - 1) * 100)), String.valueOf(Math.round((h.shieldCap - 1) * 100)), dec(SHOT_DAMAGE),
            String.valueOf(h.spec == null ? 4 : h.spec.missileCount), dec(MISSILE_DAMAGE), String.valueOf(Math.round((MISSILE_RANGE - 1) * 100)));
        String d = ModLang.tr("<b>Doomsday Lance</b> (DOOMSDAY button): immobilizes the titan and disables its weapons for a {0} s charge, then fires a {1} s lance ({2} range, {3}% of hull width) that destroys everything in its path, taking up to {4}% of a titan's hull and {5}% of a capital's, flagship's or mission boss's hull per shot (ignores resistances); any other hostile ship, asteroid, mine or wreck it touches is destroyed. Ships that are not hostile lose {6}% of their hull (flagships less), and allies are not hurt. While firing, turn speed is limited to {7} deg/s; afterward, movement resumes, but weapons stay offline for {8} s while the titan vents. Cooldown: {9} s.");
        d = fill(d, sec(ModLevDoom.CHARGE_MS), sec(ModLevDoom.FIRE_MS), big(Math.round(REACH[LEVIATHAN])), String.valueOf(Math.round(BEAM_WIDTH * 100)),
            String.valueOf(Math.round(DOOM_TITAN_PCT * 100)), String.valueOf(Math.round(DOOM_BIG_PCT * 100)),
            String.valueOf(Math.round(ModDoom.SPARED_SHARE * 100)), dec(LANCE_TURN_DPS), sec(ModLevDoom.OVER_MS), String.valueOf(COOL_MS[LEVIATHAN] / 1000));
        String an = ModLang.tr("<b>Anchor Stance</b> (passive): after {0} s at a complete stop, the titan anchors and raises a hex shield wall across its bow, blocking enemy shots and protecting ships behind it. The wall has a separate shield ({1}% of the equipped shield's capacity, takes {2}% less damage) that recharges in {3} s only while the wall is down; hold the stick for {4} s to lift the anchor, and the wall folds {5} s later.");
        an = fill(an, sec(ModAnchor.STILL_MS), String.valueOf(Math.round(ModAnchor.CAP_MUL * 100)), String.valueOf(Math.round((1 - ModAnchor.TAKEN) * 100)),
            String.valueOf(ModAnchor.REGEN_MS / 1000), sec(ModAnchor.TRY_MS), sec(ModAnchor.HOLD_MS));
        return ti + "<br>" + d + "<br>" + an + " " + fill(ModLang.tr("Needs refit level {0}+."), String.valueOf(ModAnchor.MIN_STAGE * 2 - 1));
    }

    /** Numbers in the player's language: 5.4 / 100,000 in English, 5,4 / 100.000 in Spanish. */
    private static java.util.Locale loc() {
        return ModLang.spanish() ? new java.util.Locale("es", "ES") : java.util.Locale.US;
    }

    private static String dec(float v) {
        return v == Math.round(v) ? String.valueOf(Math.round(v)) : String.format(loc(), "%.1f", v);
    }

    private static String big(long v) {
        java.text.DecimalFormat f = (java.text.DecimalFormat) java.text.NumberFormat.getIntegerInstance(loc());
        f.setGroupingUsed(true);
        if (ModLang.spanish()) { java.text.DecimalFormatSymbols y = f.getDecimalFormatSymbols(); y.setGroupingSeparator('.'); f.setDecimalFormatSymbols(y); }
        return f.format(v);
    }

    private static String sec(long ms) {
        return ms % 1000 == 0 ? String.valueOf(ms / 1000) : String.format(loc(), "%.1f", ms / 1000f);
    }

    private static String fill(String t, String... v) {
        for (int i = 0; i < v.length; i++) t = t.replace("{" + i + "}", v[i]);
        return t;
    }
}
