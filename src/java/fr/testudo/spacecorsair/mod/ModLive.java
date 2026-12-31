package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.loot.LootElement;
import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.GameRenderer;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.textengine.TextSize;
import java.util.WeakHashMap;

/**
 * v30 "living ships" and side identification, drawn around every visible element (smali hook in GameThread.doPhysic
 * replaces element.registerYourselfToDrawQueue() with draw(element)).
 * - Enemies: hostile marker under the hull, warm rim light (a slightly larger additive copy of the hull drawn beneath it,
 *   so only its outline shows), red-shifted engine glow. The player side gets a cyan rim and friendly marker (ModCaps).
 * - Hulls with ChatGPT glow masks (<art>_glow_l lights / <art>_glow_e engines) light up: lights pulse and flicker when
 *   damaged, engines follow thrust. Alien hulls add the 8-frame appendage loop, healing veins, ichor on hits and a spore
 *   dissolve on death (ModWreck). Damaged hulls smoke below 50% and burn below 25%.
 * - Bosses: rotating sigil, enrage overlay, skull-and-star plate with a purple name and level.
 * - Faction flagships: their faction signature always; the hostile look only when hostile or the player is Unfriendly.
 * - Loot: a light beam over dropped items of Rare and better, tinted by rarity.
 */
public final class ModLive {
    private ModLive() {}

    // ------------------------------------------------------------------ frame bookkeeping
    static long nowMs;

    /** v30b smali hook at the start of GameThread.doPhysic: once per game frame, before any element is drawn. */
    public static void frameStart() {
        frameDone = false;
        underDraws = 0;
        ModVfx.frame();   // visual upgrade: slow-frame watch, per-frame effect budgets
        ModLan.frame();   // v49 LAN co-op: link bookkeeping, guest replays the host's world
    }

    private static boolean frameDone;
    /** FX batch 0: player draws since the last frameStart; a second one means a frame with no frameStart (map, pause). */
    static int underDraws;

    /** Lazily on the first draw of a frame: sprite budget, clock, timed flipbook effects (under every ship). */
    static void frame() {
        if (frameDone) return;
        frameDone = true;
        ModFx.budget = 1000;
        nowMs = System.currentTimeMillis();
        ModV34.incomeTick(nowMs);   // v37: real income for the death-fee cap
        ModVfx.capFrame();   // FX batch 0: additive glow cap for this frame
        try {
            ModFx.drawArrivals(System.nanoTime() / 1000000L);
            ModVfx.tick(nowMs);   // visual upgrade: delayed secondary blasts
            ModNebula.draw();     // v59 item 9: parallax nebula, under every ship
            ModFx.cosmetic = true;   // batch 0: timed flipbooks may be dropped by the additive cap
            try { drawFx(); } finally { ModFx.cosmetic = false; }
            ModScars.frame();   // damage states: per-frame mark budget, persistent debris
        } catch (Throwable t) {
            // effects never break the frame
        }
    }

    /** Smali hook (GameThread.doPhysic): queues an element with the v30 layers around it. */
    public static void draw(Element e) {
        if (ModHelion.skip(e)) return;   // v66: a veiled Helion NPC is not drawn (only its ripple)
        if (ModLan.connected) {   // v49 LAN co-op
            if (ModLan.drawProxy(e)) return;   // host: the guest's ship sprites at its stand-in
            if (ModLan.guestActive()) {
                if (!ModLan.guestDraw(e)) return;   // guest: the world comes from the host's stream
                ModLan.shipStart();
                int hm = ModHelion.mark(e);
                drawPlain(e);
                ModHelion.drawn(e, hm);   // v66: veiled hull alpha, shimmer, after-images (inside the streamed ship range)
                ModLan.shipEnd();
                return;
            }
            if (ModLan.hostHides(e)) {   // v45: the host's own loot is not in the guest's stream (each player rolls its own)
                int from = ModLan.queueSize();
                drawPlain(e);
                ModLan.skipRange(from, ModLan.queueSize());
                return;
            }
        }
        int hm = ModHelion.mark(e);
        drawPlain(e);
        ModHelion.drawn(e, hm);   // v66 Helion cloak look
    }

    private static void drawPlain(Element e) {
        if (e instanceof Projectile || e.isParticule) {
            if (!frameDone && !ObjectRegistry.INSTANCE.game.mapMode) frame();   // v59 item 9: the nebula goes under shots too
            if (e instanceof Projectile) ModAnchor.projectile((Projectile) e);   // v39: Leviathan anchor wall stops enemy shots
            if (e instanceof fr.testudo.spacecorsair.business.projectiles.Missile) ModVfx.missile((fr.testudo.spacecorsair.business.projectiles.Missile) e);   // v59 item 7
            e.registerYourselfToDrawQueue();
            return;
        }
        if (e instanceof ModDrones.Drone) {   // v65: a Mantis feather / Verdant wing in flight is drawn from its hull art
            if (!frameDone && !ObjectRegistry.INSTANCE.game.mapMode) frame();
            ModDrones.draw((ModDrones.Drone) e);
            return;
        }
        boolean on = !ObjectRegistry.INSTANCE.game.mapMode && !e.isPlayer;
        if (e.isPlayer && e == ObjectRegistry.INSTANCE.playerShip && !ObjectRegistry.INSTANCE.game.mapMode && ModQol.radarEdge()) {
            try { radarEdge((PlayerShip) e); } catch (Throwable t) { /* QoL prototype P4 is cosmetic */ }
        }
        if (on) {
            try {
                frame();
                trail(e);   // v59 item 7: engine ribbon under the hull
                ModReaver.under(e);   // owner 2026-12-02: enemy Reaver blood aura
                ModDimension.under(e);   // v67: Kre'tari rift ring and after-images
                under(e);
                ModPolice.under(e);   // v42: police Monolith aura
                ModWings.underEnemy(e);   // v43a-2: Mantis/Verdant s5 enemy rear wings
                ModDrones.underEnemy(e);   // v65: enemy Mantis s5 docked feathers, repair rings
                ModHornet.underEnemy(e);   // v43a-16: Hornet s5 enemy wings, wing shields, Stinger
            } catch (Throwable t) {
                // visuals never break the frame
            }
        }
        int wm = ModWarpOut.active(e) ? ModWarpOut.mark() : -1;
        e.registerYourselfToDrawQueue();
        if (wm >= 0) ModWarpOut.fade(e, wm);   // audit A4/B4: warping out
        if (on) {
            try {
                ModIronclad.skinEnemy(e);   // #21: Ironclad armoured / stripped hull art by armour left (before marks and lights)
                over(e);
                ModReaver.over(e);   // owner 2026-12-02: enemy Reaver veins, plates off hulls a Reaver hit
                ModDimension.over(e);   // v67: shifted Kre'tari hull
                ModIronclad.overEnemy(e);   // v68: NPC Ironclad sub-turrets, armour plates breaking off
                ModPolice.lights(e);   // v42: police light bar
                ModStationGuns.draw(e);   // v44: station turrets on the POI art
            } catch (Throwable t) {
                // visuals never break the frame
            }
        }
    }

    // ------------------------------------------------------------------ helpers
    static float sizeOf(Drawable d) {
        if (d == null) return 0;
        if (d instanceof ModFx.Sprite) return Math.max(((ModFx.Sprite) d).w, ((ModFx.Sprite) d).h);
        return d.dimensions == null ? 0 : Math.max(d.dimensions.x, d.dimensions.y);
    }

    private static boolean hostileEnemy(Element e) {
        return e instanceof Ennemis && !Mod.isDrone(e);
    }

    /** Flagship look: hostile when it is hunting the player or the player is Unfriendly (or worse) with its faction. */
    static boolean titanHostile(GuardianCivilShip g, ModCapitals.Cap c) {
        return g.chasseTarget != null || ModRep.rank(c.f.key) <= ModRep.UNFRIENDLY;
    }

    /** Upright sprite: the scene is drawn y-up, so image rows are flipped back (v from 1 to 0). */
    static void upright(String tex, float x, float y, float w, float h, float r, float g, float b, float a, boolean add) {
        Texture t = ModArt.ready(tex);
        if (t != null) ModFx.sprTex(t, x, y, w, h, 0, r, g, b, a, add, 0, 1, 1, 0);
    }

    /** v59 item 7: engine ribbon for enemy and civilian ships (red-shifted for hostiles). */
    private static void trail(Element e) {
        if (e instanceof LootElement || e instanceof ModWreck || Mod.isDrone(e)) return;
        if (!(e instanceof Ennemis || e instanceof CivilShip)) return;
        Drawable d = e.getDrawableObject();
        if (d == null) return;
        boolean pousee = e instanceof Ennemis ? ((Ennemis) e).isPousee : ((CivilShip) e).isPousee;
        if (hostileEnemy(e)) ModVfx.shipTrail(e, sizeOf(d), 1.0f, 0.45f, 0.3f, pousee ? 1.0f : 0.15f);
        else ModVfx.shipTrail(e, sizeOf(d), 0.55f, 0.8f, 1.0f, pousee ? 1.0f : 0.15f);
    }

    // ------------------------------------------------------------------ under the hull
    private static void under(Element e) {
        if (e instanceof LootElement) {
            lootBeam((LootElement) e);
            return;
        }
        if (e instanceof ModWreck) return;
        Drawable d = e.getDrawableObject();
        if (d == null) return;
        float side = sizeOf(d);
        if (side <= 0) return;
        long t = nowMs;
        ModV34.shieldTick(e, t);
        if (e instanceof GuardianCivilShip) {
            ModCapitals.Cap c = ModCapitals.cap(e);
            if (c != null) {
                // faction signature (identifies the faction at a glance; not a threat display)
                float sz = ModCapitals.SIZE * 1.3f, ga = e.a;     // Varn cloak dims everything
                ModFx.sprR(SIG[ModTitanAI.factionIndex(c)], e.position.x, e.position.y, sz, sz, (t / 90.0f) % 360, c.f.r, c.f.g, c.f.b, 0.55f * ga, true);
                if (titanHostile((GuardianCivilShip) e, c)) {
                    ModFx.sprR("marker_hostile", e.position.x, e.position.y, sz * 0.95f, sz * 0.95f, (t / 60.0f) % 360, 1.0f, 0.22f, 0.15f, 0.45f * ga, true);
                    rim(d, e, 1.035f, 1.0f, 0.3f, 0.18f, 0.6f * ga);
                } else if (ModRep.rank(c.f.key) >= ModRep.FRIENDLY) {
                    rim(d, e, 1.035f, 0.3f, 1.0f, 0.5f, 0.45f * ga);   // v34 standing colour: friendly / allied
                } else {
                    rim(d, e, 1.035f, 0.85f, 0.9f, 1.0f, 0.3f * ga);   // v34 standing colour: neutral
                }
                return;
            }
        }
        if (e instanceof CivilShip) {
            // v34 standing colours (EVE-style): red when it hunts the player, white when neutral
            Element ct = ((CivilShip) e).chasseTarget;
            if (ct != null && ct.isPlayer) rim(d, e, 1.06f, 1.0f, 0.3f, 0.18f, 0.5f);
            else rim(d, e, 1.04f, 0.85f, 0.9f, 1.0f, 0.22f);
            return;
        }
        if (!hostileEnemy(e)) return;
        int boss = ModBoss.kindOf(e);
        if (boss >= 0) {
            float ss = side * 1.9f;
            ModFx.sprR(SIGIL[boss], e.position.x, e.position.y, ss, ss, (t / 45.0f) % 360, 0.78f, 0.38f, 1.0f, 0.75f, true);
            ModFx.sprR(SIGIL[boss], e.position.x, e.position.y, ss * 0.82f, ss * 0.82f, -(t / 70.0f) % 360, 1.0f, 0.78f, 0.3f, 0.35f, true);
        }
        float ms = side * 1.6f;
        ModFx.sprR("marker_hostile", e.position.x, e.position.y, ms, ms, (t / 80.0f) % 360, 1.0f, 0.25f, 0.18f, 0.42f, true);
        rim(d, e, 1.08f, 1.0f, 0.42f, 0.22f, 0.6f);
    }

    /** A slightly larger additive copy of the hull beneath it: only the outline shows (rim light). */
    static void rim(Drawable d, Element e, float scale, float r, float g, float b, float a) {
        Texture tex = d.myTexture;
        if (tex == null || tex.name <= 0) return;
        float w, h;
        if (d instanceof ModFx.Sprite) { w = ((ModFx.Sprite) d).w; h = ((ModFx.Sprite) d).h; }
        else { w = d.dimensions.x; h = d.dimensions.y; }
        ModFx.flatNext = true;
        ModFx.sprTex(tex, e.position.x, e.position.y, w * scale, h * scale, e.spin, r, g, b, a * 0.6f, true, 0, 0, 1, 1);
        float s2 = 1.0f + (scale - 1.0f) * 0.5f;
        ModFx.flatNext = true;
        ModFx.sprTex(tex, e.position.x, e.position.y, w * s2, h * s2, e.spin, r, g, b, a, true, 0, 0, 1, 1);
    }

    // ------------------------------------------------------------------ over the hull
    private static void over(Element e) {
        if (e instanceof LootElement || e instanceof ModWreck) return;
        Drawable d = e.getDrawableObject();
        if (d == null) return;
        if (e instanceof GuardianCivilShip && capOutlevels((GuardianCivilShip) e)) capSkull(e, d);   // QoL prototype P1
        boolean enemy = hostileEnemy(e);
        boolean pousee = e instanceof Ennemis ? ((Ennemis) e).isPousee
            : e instanceof fr.testudo.spacecorsair.business.world.civil.CivilShip && ((fr.testudo.spacecorsair.business.world.civil.CivilShip) e).isPousee;
        living(e, d, enemy, pousee ? 1.0f : 0.15f, false);
        ModScars.draw(e, d, true);   // damage states: hit marks by weapon family, HP-stage scorch and cracks
        ModV34.shieldDraw(e, sizeOf(d));
        if (enemy) {
            int boss = ModBoss.kindOf(e);
            if (boss >= 0) bossPlate((Ennemis) e, d, boss);
            else if (outlevels(e)) skullTag((Ennemis) e, d);
        }
    }

    // ------------------------------------------------------------------ v43a-8 outlevel skull (owner 2026-11-14)
    /** Level gap at which an enemy counts as clearly outleveling the player: skull on its level tag and radar blip. Tune here. */
    public static final int SKULL_GAP = 5;
    /** Skull tint (red) and on-screen size: name tag height in world units, radar blip height in radar units (mission icon = 8). */
    static final float SKULL_R = 1.0f, SKULL_G = 0.22f, SKULL_B = 0.18f, SKULL_TAG_H = 22.0f, SKULL_RADAR_H = 13.0f;
    /** icon_skull.webp is 40 x 48. */
    static final float SKULL_ASPECT = 40.0f / 48.0f;

    /** True for a hostile enemy (not a drone) at least SKULL_GAP levels above the player. */
    static boolean outlevels(Element e) {
        if (e instanceof GuardianCivilShip) return capOutlevels((GuardianCivilShip) e);   // QoL prototype P1
        if (!(e instanceof Ennemis) || Mod.isDrone(e)) return false;
        return ((Ennemis) e).level - ModV34.playerLevel() >= SKULL_GAP;
    }

    /** QoL prototype P1 (proposal, not approved): a hostile flagship or police titan (ModCapitals.Cap.lvl) SKULL_GAP+ levels up. */
    static boolean capOutlevels(GuardianCivilShip g) {
        ModCapitals.Cap c = ModCapitals.cap(g);
        if (c == null || !(c.police || titanHostile(g, c))) return false;
        return c.lvl - ModV34.playerLevel() >= SKULL_GAP;
    }

    /** QoL prototype P1: pulsing skull centred above a flagship / police titan hull (they have no stock level tag). */
    private static void capSkull(Element e, Drawable d) {
        float side = sizeOf(d);
        float sh = SKULL_TAG_H * 1.6f, sw = sh * SKULL_ASPECT;
        float pulse = 0.8f + 0.2f * (float) Math.sin(nowMs / 220.0d);
        upright("icon_skull", e.position.x, e.position.y + side * 0.5f + 30.0f, sw, sh, SKULL_R, SKULL_G, SKULL_B, pulse * e.a, false);
    }

    /** Pulsing red skull just left of the stock level text (drawn at -w/2 - 10, or - 18 from L10, and h/2 + 8 by the game). */
    private static void skullTag(Ennemis e, Drawable d) {
        float w, h;
        if (d instanceof ModFx.Sprite) { w = ((ModFx.Sprite) d).w; h = ((ModFx.Sprite) d).h; }
        else if (d.dimensions != null) { w = d.dimensions.x; h = d.dimensions.y; }
        else return;
        float sh = SKULL_TAG_H, sw = sh * SKULL_ASPECT;
        float x = e.position.x - w / 2.0f - (e.level < 10 ? 10.0f : 18.0f) - 4.0f - sw / 2.0f;
        float y = e.position.y + h / 2.0f + 8.0f + sh * 0.35f;
        float pulse = 0.8f + 0.2f * (float) Math.sin(nowMs / 220.0d);
        upright("icon_skull", x, y, sw, sh, SKULL_R, SKULL_G, SKULL_B, pulse, false);
    }

    // ------------------------------------------------------------------ QoL prototype P4: radar-edge pointers
    /** Bosses, hostile flagships and police titans outside radar range (up to RADAR_EDGE_MAX x range) are pinned to the radar rim. */
    static final float RADAR_EDGE_MAX = 4.0f, RADAR_EDGE_H = 12.0f;
    private static final Vector2 edgeAt = new Vector2();

    private static void radarEdge(PlayerShip ps) {
        float range = ps.radarPortee;
        if (range <= 0 || fr.testudo.spacecorsair.display.hud.Radar.drawPosition == null) return;
        java.util.List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
        float rim = fr.testudo.spacecorsair.display.hud.Radar.DEMI_DIM - 14;
        for (int i = 0; i < els.size(); i++) {
            Element e = els.get(i);
            if (e == null || e.removed || e.life <= 0) continue;
            boolean boss = false, cap = false;
            if (e instanceof GuardianCivilShip) {
                ModCapitals.Cap c = ModCapitals.cap(e);
                cap = c != null && (c.police || titanHostile((GuardianCivilShip) e, c));
            } else if (e instanceof Ennemis && !Mod.isDrone(e)) boss = ModBoss.kindOf(e) >= 0;
            if (!boss && !cap) continue;
            float dx = e.position.x - ps.position.x, dy = e.position.y - ps.position.y;
            float d2 = dx * dx + dy * dy;
            if (d2 < range * range || d2 > range * range * RADAR_EDGE_MAX * RADAR_EDGE_MAX) continue;
            float d = (float) Math.sqrt(d2);
            edgeAt.setSameAs(fr.testudo.spacecorsair.display.hud.Radar.drawPosition).add(dx / d * rim, dy / d * rim);
            boolean skull = outlevels(e);
            Texture t = ModArt.ready(skull ? "icon_skull" : "icon_boss");
            if (t == null) continue;
            float h = skull ? SKULL_RADAR_H : RADAR_EDGE_H, w = skull ? h * SKULL_ASPECT : h;
            float a = 0.55f + 0.45f * (1.0f - Math.min(1.0f, (d - range) / (range * (RADAR_EDGE_MAX - 1.0f))));   // nearer = brighter
            if (skull) ModFx.hudTex(t, edgeAt.x, edgeAt.y, w, h, SKULL_R, SKULL_G, SKULL_B, a);
            else if (boss) ModFx.hudTex(t, edgeAt.x, edgeAt.y, w, h, 0.78f, 0.45f, 1.0f, a);
            else ModFx.hudTex(t, edgeAt.x, edgeAt.y, w, h, 1.0f, 0.35f, 0.25f, a);
        }
    }

    // ------------------------------------------------------------------ living ships
    private static final java.util.Map<Element, float[]> state = java.util.Collections.synchronizedMap(new WeakHashMap<Element, float[]>());   // audit B1: draw + game threads
    // per element: 0 last life, 1 heal-until (ms, low bits), 2 hit-until, 3 last spin, 4 phase, 5 fired-until (v59 item 7)
    private static final java.util.HashMap<String, Boolean> ALIEN = new java.util.HashMap<String, Boolean>();
    static {
        for (String a : new String[]{"harbinger", "secret_kretari", "cap_kretari", "orig_alien_blatte", "orig_alien_rat0",
            "pol_harbinger", "pol_secret_kretari", "pol_cap_kretari"}) ALIEN.put(a, Boolean.TRUE);
    }

    static boolean alienArt(String art) {
        return art != null && ALIEN.containsKey(art);
    }

    private static float[] st(Element e) {
        float[] s = state.get(e);
        if (s == null) {
            s = new float[]{e.life, 0, 0, e.spin, (float) (Math.random() * 6.28), 0};
            state.put(e, s);
        }
        return s;
    }

    /** Called by ModLive.hit for any ship hit: flinch / ichor timing. */
    static void onHit(Element e) {
        float[] s = state.get(e);
        if (s != null) s[2] = (float) ((System.currentTimeMillis() + 260) % 1000000L);
    }

    /** v59 visual item 7 (ModVfx.spawned): the element just fired; its hull lights and engines flare for 180 ms. */
    static void fired(Element e) {
        float[] s = state.get(e);
        if (s != null) s[5] = (float) ((System.currentTimeMillis() + 180) % 1000000L);
        ModFactionFx.fired(e);   // FX batch 2: Ironclad battery sequence
        ModParts.fired(e);   // FX item 4: turret recoil, hatches, claws
    }

    private static boolean before(float until) {
        float now = (float) (System.currentTimeMillis() % 1000000L);
        return until > now && until - now < 5000;
    }

    /**
     * Glow masks, alien overlays and damage effects for one hull. x/y/spin from the element; thrust 0..1.
     * Used for the player too (ModCaps.drawOver), where enemy = false.
     */
    static void living(Element e, Drawable d, boolean enemy, float thrust, boolean rel) {
        String art = ModArt.artOf(d.myTexture);
        float w = sizeOf(d);
        if (w <= 0) return;
        // stock sprites without glow masks (most original enemies) still smoke, burn, spark and puff
        if (art == null) {
            if (!e.isPlayer) damage(e, null, w, thrust);
            ModFactionFx.over(e, d, null, w, thrust);   // FX batch 2: faction signature (pinlights, spall, ribbons)
            return;
        }
        // the Arwing / alien rat animates through 11 stock frames and only frame 0 has a remaster: no overlay (it would blink)
        if (art.equals("orig_alien_rat0")) return;
        try {
            ModFx.relative = rel;
            layers(e, art, w, enemy, thrust, rel);
        } finally {
            ModFx.relative = false;
        }
        damage(e, art, w, thrust);
        ModShipFx.over(e, w, nowMs != 0 ? nowMs : System.currentTimeMillis(), st(e)[4]);   // FX batch 1 #3: fault light, hot barrels
        ModFactionFx.over(e, d, art, w, thrust);   // FX batch 2: faction signature
    }

    /** Derived asset names per art (built once; the draw path runs for every visible hull every frame). */
    private static final java.util.HashMap<String, String[]> NAMES = new java.util.HashMap<String, String[]>();
    private static final String[] SIG = new String[ModCapitals.FACTIONS.length];
    private static final String[] SIGIL = new String[3], ENRAGE = new String[3];
    static {
        for (int i = 0; i < SIG.length; i++) SIG[i] = "titan_signature_" + ModCapitals.FACTIONS[i].key;
        for (int i = 0; i < 3; i++) { SIGIL[i] = "boss_sigil_" + ModBoss.ID[i]; ENRAGE[i] = "boss_enrage_" + ModBoss.ID[i]; }
    }

    /** 0 glow_l, 1 glow_e, 2..9 anim frames, 10 veins. */
    private static String[] names(String art) {
        String[] n = NAMES.get(art);
        if (n == null) {
            n = new String[11];
            n[0] = art + "_glow_l";
            n[1] = art + "_glow_e";
            for (int i = 0; i < 8; i++) n[2 + i] = art + "_anim_0" + (i + 1);
            n[10] = art + "_veins";
            NAMES.put(art, n);
        }
        return n;
    }

    private static void layers(Element e, String art, float w, boolean enemy, float thrust, boolean rel) {
        String[] nm = names(art);
        float x = rel ? GameRenderer.screenCenter.x : e.position.x, y = rel ? GameRenderer.screenCenter.y : e.position.y, sp = e.spin;
        long t = nowMs != 0 ? nowMs : System.currentTimeMillis();
        float[] s = st(e);
        float hp = e.maxLife > 0 ? Math.max(0, Math.min(1, e.life / e.maxLife)) : 1;
        boolean healing = e.life > s[0] + 0.01f && s[0] > 0;
        if (healing) s[1] = (float) ((System.currentTimeMillis() + 900) % 1000000L);
        s[0] = e.life;
        boolean alien = alienArt(art);
        float ph = s[4];
        // lights: slow pulse (aliens: a breathing swell), random dropouts when the hull is badly hurt
        float la = alien ? 0.45f + 0.35f * (float) Math.sin(t / 900.0d + ph) : 0.6f + 0.25f * (float) Math.sin(t / 650.0d + ph);
        if (hp < 0.35f && Math.random() < 0.18) la *= 0.15f;
        if (before(s[2])) la = Math.min(1.0f, la + 0.35f);           // flinch flash
        boolean fire = ModVfx.quality() != ModVfx.LOW && before(s[5]);
        if (fire) la = Math.min(1.0f, la + 0.3f);                    // v59 item 7: lights flare on each shot
        float lr = 1, lg = 1, lb = 1;
        if (enemy) { lr = 1.0f; lg = 0.8f; lb = 0.75f; }
        if (!enemy && e.isPlayer) la *= ModLevDoom.lightMul();   // v38: Leviathan doomsday power-down / reboot
        float[] em = alien ? null : ModShipFx.emergency(hp, t, ph);   // FX batch 1 #3: red emergency lighting under 25%
        if (em != null) { lr = em[0]; lg = em[1]; lb = em[2]; la = Math.min(la, em[3]); }
        float bk = !alien && e.isPlayer && e instanceof fr.testudo.spacecorsair.business.player.PlayerShip
            ? ModShipFx.boostTint(((fr.testudo.spacecorsair.business.player.PlayerShip) e).isBoosterEnabled, t) : 0;
        if (bk > 0.01f) {   // v50 (FX plan item 4 EVE touch): under boost the hull warms red all over, lights shift toward red
            if (em == null) {   // smooth with the ease; the Leviathan power-down still dims it
                lg = lg - (lg - 0.35f) * bk; lb = lb - (lb - 0.25f) * bk;
                la += Math.max(0, 0.85f - la) * 0.4f * bk * ModLevDoom.lightMul();
            }
            if (ModVfx.quality() != ModVfx.LOW) {
                boolean was = ModFx.cosmetic;
                ModFx.cosmetic = true;
                ModFx.sprR(art, x, y, w, w, sp, 1.0f, 0.28f, 0.16f, 0.2f * bk, true);
                ModFx.cosmetic = was;
            }
        }
        ModParts.draw(e, art, x, y, w, sp, t);   // FX item 4: moving parts (under the light layer)
        ModFx.sprR(nm[0], x, y, w, w, sp, lr, lg, lb, la, true);
        if (ModVents.has(art)) ModVents.draw(e, art, x, y, w, sp, thrust, enemy, rel, t, ph);   // v73: Crucible stern vents
        // engines follow thrust; enemies burn red-shifted
        float ea = 0.18f + 0.82f * Math.max(0, Math.min(1, thrust));
        if (fire) ea = Math.min(1.0f, ea + 0.25f);
        if (!enemy && e.isPlayer) ea *= ModLevDoom.engineMul();
        if (enemy) ModFx.sprR(nm[1], x, y, w, w, sp, 1.0f, 0.42f, 0.3f, ea, true);
        else ModFx.sprR(nm[1], x, y, w, w, sp, 1, 1, 1, ea, true);
        if (alien) {
            // appendage loop (alpha-blended over the static hull)
            int f = (int) ((t / 120 + (long) (ph * 10)) % 8);
            float flinch = before(s[2]) ? 0.85f : 1.0f;
            ModFx.sprR(nm[2 + f], x, y, w * flinch + w * (1 - flinch) * 0.5f, w * flinch + w * (1 - flinch) * 0.5f, sp, 1, 1, 1, 1, false);
            if (before(s[1])) {
                float va = 0.35f + 0.35f * (float) Math.sin(t / 160.0d);
                ModFx.sprR(nm[10], x, y, w, w, sp, 0.55f, 1.0f, 0.6f, va, true);
            }
        }
    }

    private static void damage(Element e, String art, float w, float thrust) {
        float x = e.position.x, y = e.position.y, sp = e.spin;
        float[] s = st(e);
        float hp = e.maxLife > 0 ? Math.max(0, Math.min(1, e.life / e.maxLife)) : 1;
        boolean alien = alienArt(art);
        // v59 item 7: battle damage decals on ordinary hulls (the player and flagships draw their own)
        if (!alien && !e.isPlayer && !(e instanceof GuardianCivilShip && ModCapitals.cap(e) != null)) ModVfx.hullDecals(e, w, hp, nowMs);
        // damage: smoke below 50%, fire below 25% (anchored on the hull, drifting)
        if (hp < 0.5f && Math.random() < (hp < 0.25f ? 0.30 : 0.14)) {
            float ox = (float) (Math.random() - 0.5) * w * 0.5f, oy = (float) (Math.random() - 0.5) * w * 0.5f;
            if (alien) {
                fx("fx_ichor_sheet", 4, 16, x + ox, y + oy, w * 0.22f, 700, 0.55f, 0.25f, 0.95f, true);
            } else {
                fx("fx_smoke_sheet", 4, 16, x + ox, y + oy, w * 0.3f, 1400, 0.5f, 0.5f, 0.5f, true);
                if (hp < 0.25f) fx("fx_fire_sheet", 4, 16, x + ox * 0.6f, y + oy * 0.6f, w * 0.2f, 700, 1.0f, 0.6f, 0.25f, true);
                if (Math.random() < 0.25) fx("fx_sparks_sheet", 4, 16, x + ox, y + oy, w * 0.18f, 400, 1.0f, 0.85f, 0.5f, true);
            }
        }
        // living hulls shed a faint spore trail from the stern under thrust
        if (alien && thrust > 0.5f && Math.random() < 0.22) {
            ModFx.local(e.position, sp, (float) (Math.random() - 0.5) * w * 0.3f, w * 0.45f, tmp);
            fx("fx_spore_sheet", 4, 16, tmp.x, tmp.y, w * 0.16f, 1100, 0.6f, 0.95f, 0.55f, true);
        }
        // manoeuvring thrusters: puffs at the bow when turning hard
        float dl = normDelta(sp - s[3]);
        s[3] = sp;
        if (!alien && ModShipFx.steers(e)) ModShipFx.steer(e, w, dl);   // FX batch 1 #2: thin steering trails on cruiser+ hulls
        else if (!alien && Math.abs(dl) > 1.2f && Math.random() < 0.35) {
            float side = dl >= 0 ? 1 : -1;
            ModFx.local(e.position, sp, side * w * 0.22f, -w * 0.3f, tmp);
            fx("fx_vent_sheet", 4, 16, tmp.x, tmp.y, w * 0.12f, 380, 0.75f, 0.85f, 1.0f, true);
        }
    }

    private static final Vector2 tmp = new Vector2(), tmp2 = new Vector2();

    static float normDelta(float d) {
        while (d > 180) d -= 360;
        while (d < -180) d += 360;
        return d;
    }

    // ------------------------------------------------------------------ boss plate
    private static String[] plateText = new String[3];
    private static int[] plateLevel = {-1, -1, -1};
    private static float[] plateHalf = new float[3];

    private static void bossPlate(Ennemis b, Drawable d, int kind) {
        float side = sizeOf(d);
        float x = b.position.x, y = b.position.y + side * 0.5f + 46.0f;
        if (plateText[kind] == null || plateLevel[kind] != b.level) {
            plateText[kind] = ModBoss.displayName(kind) + (ModLang.spanish() ? "  Niv " : "  Lv ") + b.level;
            plateLevel[kind] = b.level;
            plateHalf[kind] = GameRenderer.glTextMedium == null ? plateText[kind].length() * 7 : GameRenderer.glTextMedium.getLength(plateText[kind]) / 2.0f;
        }
        float half = plateHalf[kind];
        float pw = Math.max(280.0f, half * 2.0f + 150.0f);
        upright("ui_boss_plate", x + 20, y + 10, pw, pw / 8.0f, 1, 1, 1, 0.95f, false);
        float ic = 64.0f;
        upright("icon_boss", x - half - 26.0f, y + 10, ic, ic, 1, 1, 1, 1, false);
        if (outlevels(b)) {   // QoL prototype P1: bosses 5+ levels up also get the skull, left of the boss icon
            float sh = SKULL_TAG_H * 1.4f;
            upright("icon_skull", x - half - 26.0f - ic * 0.5f - sh * 0.6f, y + 10, sh * SKULL_ASPECT, sh, SKULL_R, SKULL_G, SKULL_B, 0.8f + 0.2f * (float) Math.sin(nowMs / 220.0d), false);
        }
        tmp2.set(x - half + 14.0f, y);
        ObjectRegistry.INSTANCE.renderQueue.addTextToTextWaitingQueue(tmp2, false, plateText[kind], 0.78f, 0.45f, 1.0f, 1.0f, TextSize.MEDIUM);
        if (ModBoss.enragedOf(b)) {
            float pulse = 0.55f + 0.45f * (float) Math.sin(nowMs / 140.0d);
            ModFx.sprR(ENRAGE[kind], b.position.x, b.position.y, side * 1.7f, side * 1.7f, (nowMs / 30.0f) % 360, 1.0f, 0.35f, 0.85f, 0.65f * pulse, true);
        }
    }

    // ------------------------------------------------------------------ loot beam
    private static void lootBeam(LootElement l) {
        if (l.spaceObjectType == null) return;
        LootRarety r = l.spaceObjectType.getRarety();
        if (r == null || r.getRaretySort() < LootRarety.RARE.getRaretySort()) return;
        float cr, cg, cb;
        switch (r) {
            case RARE: cr = 0.35f; cg = 0.6f; cb = 1.0f; break;
            case EXCEPTIONAL: cr = 0.8f; cg = 0.4f; cb = 1.0f; break;
            default: cr = 1.0f; cg = 0.75f; cb = 0.25f; break;   // legendary
        }
        float pulse = 0.75f + 0.25f * (float) Math.sin(nowMs / 300.0d);
        float h = 520.0f;
        Texture t = ModArt.ready("loot_beam");
        if (t != null) ModFx.sprTex(t, l.position.x, l.position.y + h * 0.42f, 130.0f, h, 0, cr, cg, cb, 0.8f * pulse, true, 0, 1, 1, 0);
    }

    // ------------------------------------------------------------------ timed flipbooks (wall clock: they run while the player is dead too)
    private static final int FXN = 64;
    private static final String[] fxTex = new String[FXN];
    private static final int[] fxCols = new int[FXN], fxFrames = new int[FXN];
    private static final float[] fxX = new float[FXN], fxY = new float[FXN], fxSize = new float[FXN], fxRot = new float[FXN];
    private static final float[] fxR = new float[FXN], fxG = new float[FXN], fxB = new float[FXN];
    private static final long[] fxStart = new long[FXN], fxDur = new long[FXN];
    private static final boolean[] fxAdd = new boolean[FXN];
    private static final int[] fxCell = new int[FXN], fxRows = new int[FXN];
    private static final float[] fxVX = new float[FXN], fxVY = new float[FXN], fxSpin = new float[FXN];
    private static int fxNext;

    /** A still flipbook cell (debris chunk) drifting at vx/vy world units per second, spinning, fading at the end. */
    static void chunk(String tex, int cols, int rows, int cell, float x, float y, float size, long ms, float vx, float vy) {
        fx(tex, cols, cols * rows, x, y, size, ms, 0.8f, 0.78f, 0.75f, false);
        int i = (fxNext + FXN - 1) % FXN;
        fxCell[i] = cell;
        fxRows[i] = rows;
        fxVX[i] = vx;
        fxVY[i] = vy;
        fxSpin[i] = (float) (Math.random() - 0.5) * 240;
    }

    /** Play a row-major flipbook once at a world point. */
    static void fx(String tex, int cols, int frames, float x, float y, float size, long ms, float r, float g, float b, boolean add) {
        int i = fxNext;
        fxNext = (fxNext + 1) % FXN;
        fxTex[i] = tex; fxCols[i] = cols; fxFrames[i] = frames;
        fxX[i] = x; fxY[i] = y; fxSize[i] = size; fxRot[i] = (float) (Math.random() * 360);
        fxR[i] = r; fxG[i] = g; fxB[i] = b; fxAdd[i] = add;
        fxStart[i] = System.currentTimeMillis();
        fxDur[i] = Math.max(60, ms);
        fxCell[i] = -1;
        fxRows[i] = (frames + cols - 1) / cols;
        fxVX[i] = 0;
        fxVY[i] = 0;
        fxSpin[i] = 0;
    }

    private static void drawFx() {
        long now = nowMs;
        for (int i = 0; i < FXN; i++) {
            if (fxTex[i] == null) continue;
            long age = now - fxStart[i];
            if (age < 0 || age >= fxDur[i]) {
                fxTex[i] = null;
                continue;
            }
            int f = fxCell[i] >= 0 ? fxCell[i] : (int) (age * fxFrames[i] / fxDur[i]);
            int rows = fxRows[i];
            float fade = age > fxDur[i] * 0.7f ? 1.0f - (age - fxDur[i] * 0.7f) / (fxDur[i] * 0.3f) : 1.0f;
            float sec = age / 1000.0f;
            ModFx.flipR(fxTex[i], fxCols[i], rows, f, fxX[i] + fxVX[i] * sec, fxY[i] + fxVY[i] * sec, fxSize[i], fxRot[i] + fxSpin[i] * sec,
                fxR[i], fxG[i], fxB[i], fade, fxAdd[i]);
        }
    }

    // ------------------------------------------------------------------ hits
    /**
     * Smali hook in Element.applyProjectileHit, right before applyDamage: returns the damage actually applied. Boss and
     * flagship skills (shield wall, armour plates) reduce it here; the player's shell records the impact point.
     */
    public static float hit(Element target, float dmg, Projectile p) {
        float out = dmg;
        try {
            ModDrones.onHit(target, p);   // v65: drone boats remember who they shot and who shot them
            out = ModAnchor.beam(target, out, p);   // v39: enemy beams through the Leviathan anchor wall
            if (out <= 0 && dmg > 0) return 0;
            out = ModGear.hitIn(target, out, p);   // Hullcracker torpedoes: x1.5 on battleships and bigger, x0.5 on frigates
            out = ModReaver.outgoing(p, out);  // owner 2026-12-02: Reaver blood drain damage ramp (+5% to +25%)
            out = ModHelion.hitIn(target, out, p);   // v66: cloaked big Helion +20-35% out, 10% less in; combat state
            out = ModDimension.hitIn(target, out, p);   // v67 Kre'tari dimension shift: +30% dealt, NPCs -35% taken, +1% energy per hit
            out = ModSkill.damageIn(target, out, p);   // v59 Bulwark Field: less damage inside the dome
            out = ModV34.damage(target, out, p);
            out = ModEnemyGuns.damageIn(target, out, p);   // v43a-15: Helion shield breaker
            out = ModV35.damage(target, out, p);   // v35 kill-time targets by advantage
            out = ModResolute.hitIn(target, out, p);   // v64 Resolute: fire-back vs big targets, police Resolute window, engaged target
            out = ModTitanAI.damageIn(target, out, p);
            out = ModPolice.armor(target, out);   // v43a-11 (owner 11-14): police take 25% less, police titans 30% less
            out = ModStationGuns.damageIn(target, out, p);   // owner 2026-12-29: players' ships resist station turrets by class
            out = ModCcef.damageIn(target, out, p);   // CCEF hunt: CCEF hulls take 50%, the player deals +15%
            float pre = out;   // Reaver lifesteal counts shield and hull damage
            out = ModPoliceTitan.overAbsorb(target, out);   // owner 2026-11-12: police titan overshield, before its shield
            float preShield = out;
            out = ModV34.shieldAbsorb(target, out, p);   // v37: big enemies' default shield
            ModTestKit.shield(target, p, pre - out);   // dev test kit (test profile only): overshield + shield
            ModResolute.shieldTaken(target, preShield - out);   // v64: police Resolute trigger counts its shield
            out = ModPolice.hit(target, out, p);   // v42: police heat from player hits, police-only weapons on the player
            out = ModHornet.damageIn(target, out, p);   // v43a-16: Hornet s5 wing shields
            out = ModResolute.capPlayer(target, out, p);   // v64: police Resolute fire-back at most 40% of the player's hull
            ModKretari.onHit(target, p, out);   // owner 2026-12-02: fire hits on the hull (after the shield) scorch the Brood-Mother
            ModReaver.onHit(target, p, pre, out);   // owner 2026-12-02: Reaver lifesteal, combat state, plate stripping
            ModIronclad.playerHit(target, p);   // v68: the ship the player fights (police / faction ships join the sub-turrets' targets)
            onHit(target);
            ModFactionFx.hit(target, p);   // FX batch 2: hit side for spall, ticks, pinlights, wounds
            if (target.isPlayer && p != null) {
                PlayerShip ps = (PlayerShip) target;
                ModLevFx.hit(ps, out);   // v43a-3: Leviathan war drum speeds up under fire
                if (ps.shield != null && ps.shield.currentValue > 0) {
                    float deg = Element.normalizeSpin(((float) Math.toDegrees(ps.position.getAngularWithInRad(p.position))) % 360.0f + 90.0f);
                    ModShield.impact(deg, ps.shield.capacity > 0 ? out / ps.shield.capacity : 0);
                    ModMonolith.hit(ps, p.position, out);   // v38: Monolith s4/s5 aura reacts to the hit
                }
            } else if (p != null && dmg > 0) {
                ModShipFx.npcHit(target, p.position, dmg);   // FX batch 1 #1: big NPC shield ripple at the impact point
                Drawable d = target.getDrawableObject();
                if (d != null && alienArt(ModArt.artOf(d.myTexture)) && Math.random() < 0.6) {
                    fx("fx_ichor_sheet", 4, 16, p.position.x, p.position.y, Math.max(60, sizeOf(d) * 0.18f), 520, 0.6f, 0.3f, 1.0f, true);
                }
            }
        } catch (Throwable t) {
            out = dmg;
        }
        ModTestKit.ownShield(target, p, out);   // dev test kit (test profile only)
        ModQol.onHit(target, out, p);
        return out;
    }
}
