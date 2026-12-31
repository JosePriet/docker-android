package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.loot.LootRarety;
import fr.testudo.spacecorsair.business.loot.SpaceObject;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.loot.stuff.GearSpec;
import fr.testudo.spacecorsair.business.loot.stuff.alteration.AlterationSpecs;
import fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.EnergyBullet;
import fr.testudo.spacecorsair.business.world.UniverseName;
import fr.testudo.spacecorsair.business.world.station.Station;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * v18 weapon families, EVE-style but simplified to this game's main-gun slot: railgun (long range, heavy slugs),
 * autocannon (rapid, inaccurate), artillery (slow, huge shells with splash), blaster (short-range brawler),
 * disintegrator (damage ramps up on the same target) and arc projector (lightning that chains to nearby enemies).
 * Each family has 4 tiers (levels 0 / 5 / 10 / 15) sold at laser shops; turret ships fire them from every turret.
 * No SpaceObjectType references in static init (enum init order): specs only.
 */
public final class ModWeapons {
    private ModWeapons() {}

    public static final int RAIL = 0, AUTO = 1, ARTY = 2, BLAST = 3, DISINT = 4, ARC = 5, COUNT = 6;
    public static final String[] BASE = {"modRailgun", "modAutocannon", "modArtillery", "modBlaster", "modDisintegrator", "modArcProjector"};
    static final String[] NAME = {ModLang.tr("Railgun"), ModLang.tr("Autocannon"), ModLang.tr("Artillery"), ModLang.tr("Blaster"), ModLang.tr("Disintegrator"), ModLang.tr("Arc Projector")};
    static final String[] TIER_NAME = {ModLang.tr("Light"), ModLang.tr("Standard"), ModLang.tr("Heavy"), ModLang.tr("Siege")};
    // tier-3 stats: damage, reload ms, precision, bullet speed, range factor (bullet lifetime)
    static final float[][] STAT = {
        {230, 1250, 100, -26.0f, 1.8f},
        {19, 100, 84, -12.0f, 1.0f},
        {420, 2400, 97, -11.0f, 1.6f},
        {62, 280, 92, -7.0f, 0.5f},
        {34, 200, 100, -10.0f, 0.9f},
        {95, 520, 100, -14.0f, 1.0f},
    };
    static final float[][] COLOR = {
        {0.55f, 0.95f, 1.0f}, {1.0f, 0.82f, 0.35f}, {1.0f, 0.55f, 0.2f}, {0.35f, 1.0f, 0.65f}, {1.0f, 0.25f, 0.3f}, {0.55f, 0.75f, 1.0f},
    };
    public static final int[] PRICE = {30000, 90000, 250000, 600000};

    static final LaserSpec[][] SPECS = new LaserSpec[COUNT][4];
    /** Bullets carry their family through this per-family alteration object (no special effects). */
    static final AlterationSpecs[] TAG = new AlterationSpecs[COUNT];

    static {
        for (int f = 0; f < COUNT; f++) {
            TAG[f] = new AlterationSpecs();
            for (int t = 0; t < 4; t++) {
                float m = ModSpecs.TIER_MULT[t];
                LaserSpec s = new LaserSpec();
                s.rarety = t == 0 ? LootRarety.RARE : t == 3 ? LootRarety.LEGENDARY : LootRarety.EXCEPTIONAL;
                s.level = ModSpecs.TIER_REQ[t];
                s.damage = Math.max(1, Math.round(STAT[f][0] * m));
                s.reload = (int) STAT[f][1];
                s.precision = (int) STAT[f][2];
                s.bulletSpeed = STAT[f][3];
                s.heatBySec = 5;
                s.r = COLOR[f][0];
                s.g = COLOR[f][1];
                s.b = COLOR[f][2];
                s.alterationSpecs = TAG[f];
                SPECS[f][t] = s;
            }
        }
    }

    // ------------------------------------------------------------------ v34 (H3) reskin families
    /** Flak (Reaver), Lance (Helion), Bio-spines (Kre'tari): own stats, names and colours on a parent family's mechanics (its TAG). */
    public static final String[] RESKIN_BASE = {"modFlak", "modLance", "modBioSpine"};
    static final String[] RESKIN_NAME = {ModLang.tr("Shrapnel Flak"), ModLang.tr("Solar Lance"), ModLang.tr("Brood Spines")};   // names: GPT section 9
    static final int[] RESKIN_PARENT = {AUTO, BLAST, AUTO};
    static final String[] RESKIN_FACTION = {"reaver", "helion", "kretari"};
    static final float[][] RESKIN_STAT = {
        {26, 140, 70, -11.0f, 0.6f},
        {150, 700, 98, -16.0f, 1.2f},
        {24, 120, 88, -10.0f, 1.1f},
    };
    static final float[][] RESKIN_COLOR = {{1.0f, 0.5f, 0.25f}, {1.0f, 0.95f, 0.55f}, {0.55f, 1.0f, 0.3f}};
    static final LaserSpec[][] RSPECS = new LaserSpec[3][4];

    static {
        for (int r = 0; r < 3; r++) {
            for (int t = 0; t < 4; t++) {
                float m = ModSpecs.TIER_MULT[t];
                LaserSpec s = new LaserSpec();
                s.rarety = t == 0 ? LootRarety.RARE : t == 3 ? LootRarety.LEGENDARY : LootRarety.EXCEPTIONAL;
                s.level = ModSpecs.TIER_REQ[t];
                s.damage = Math.max(1, Math.round(RESKIN_STAT[r][0] * m));
                s.reload = (int) RESKIN_STAT[r][1];
                s.precision = (int) RESKIN_STAT[r][2];
                s.bulletSpeed = RESKIN_STAT[r][3];
                s.heatBySec = 5;
                s.r = RESKIN_COLOR[r][0];
                s.g = RESKIN_COLOR[r][1];
                s.b = RESKIN_COLOR[r][2];
                s.alterationSpecs = TAG[RESKIN_PARENT[r]];
                RSPECS[r][t] = s;
            }
        }
    }

    // ------------------------------------------------------------------ gear batch 1 (owner 2026-12-31): extra tiers
    /**
     * Five more tiers for all nine families (six families, then the three reskins): Vanguard and Paragon (legendary, +15% range), Field and
     * Veteran (rare), Assault (exceptional). Drop only, except Assault (Omicron Prime). MULT = share of the Siege tier's damage per second.
     */
    static final String[] EXTRA = {"Van", "Par", "Fld", "Vet", "Ast"};
    static final int EXTRA_FIRST = 4, ASSAULT = 8;
    static final String[] EXTRA_NAME = {ModLang.tr("Vanguard"), ModLang.tr("Paragon"), ModLang.tr("Field"), ModLang.tr("Veteran"), ModLang.tr("Assault")};
    static final int[] EXTRA_REQ = {7, 22, 15, 30, 30};
    static final float[] EXTRA_MULT = {0.72f, 0.92f, 0.66f, 0.84f, 0.90f};
    static final float LEGENDARY_RANGE = 1.15f;
    static final LaserSpec[][] XSPECS = new LaserSpec[COUNT + 3][EXTRA.length];

    static {
        for (int f = 0; f < COUNT + 3; f++) {
            boolean rs = f >= COUNT;
            float[] st = rs ? RESKIN_STAT[f - COUNT] : STAT[f], col = rs ? RESKIN_COLOR[f - COUNT] : COLOR[f];
            for (int x = 0; x < EXTRA.length; x++) {
                LaserSpec s = new LaserSpec();
                s.rarety = x < 2 ? LootRarety.LEGENDARY : x < 4 ? LootRarety.RARE : LootRarety.EXCEPTIONAL;
                s.level = EXTRA_REQ[x];
                float exact = st[0] * EXTRA_MULT[x];
                s.damage = Math.max(1, Math.round(exact));
                s.reload = Math.round(st[1] * s.damage / exact);   // whole-number damage: the reload keeps the exact damage per second
                s.precision = (int) st[2];
                s.bulletSpeed = st[3];
                s.heatBySec = 5;
                s.r = col[0];
                s.g = col[1];
                s.b = col[2];
                s.alterationSpecs = TAG[rs ? RESKIN_PARENT[f - COUNT] : f];
                XSPECS[f][x] = s;
            }
        }
    }

    /** Used by the hooks101_gear enum constants: extraSpec(family or 6 + reskin, times 5, + extra tier). */
    public static GearSpec extraSpec(int i) {
        return XSPECS[i / EXTRA.length][i % EXTRA.length];
    }

    /** Range factor of the fitted gun on top of its family's: +15% on Vanguard and Paragon. */
    static float extraRange(LaserSpec s) {
        if (s == null) return 1.0f;
        for (LaserSpec[] f : XSPECS) if (f[0] == s || f[1] == s) return LEGENDARY_RANGE;
        return 1.0f;
    }

    static String tierName(int t) {
        return ModLang.re(t < EXTRA_FIRST ? TIER_NAME[t] : EXTRA_NAME[t - EXTRA_FIRST]);
    }

    /** Item-name suffix of a tier: "" / L5 / L10 / L15, then the extra tiers. */
    static String suffix(int t) {
        return t == 0 ? "" : t < EXTRA_FIRST ? "L" + ModSpecs.TIER_LEVELS[t] : EXTRA[t - EXTRA_FIRST];
    }

    private static int tierOf(String suffix) {
        for (int t = 0; t < EXTRA_FIRST + EXTRA.length; t++) if (suffix(t).equals(suffix)) return t;
        return -1;
    }

    /** Used by the hooks34c enum constants: reskinSpec(reskin * 4 + tier). */
    public static GearSpec reskinSpec(int i) {
        return RSPECS[i / 4][i % 4];
    }

    /** Reskin index of a laser spec, -1 for any other weapon. */
    static int reskinOf(LaserSpec s) {
        if (s == null) return -1;
        for (int r = 0; r < 3; r++) for (int t = 0; t < 4; t++) if (RSPECS[r][t] == s) return r;
        for (int r = 0; r < 3; r++) for (LaserSpec x : XSPECS[COUNT + r]) if (x == s) return r;
        return -1;
    }

    /** Used by the new enum constants (hooks13): spec(family * 4 + tier). */
    public static GearSpec spec(int i) {
        return SPECS[i / 4][i % 4];
    }

    static int family(LaserSpec s) {
        if (s == null) return -1;
        for (int f = 0; f < COUNT; f++) for (int t = 0; t < 4; t++) if (SPECS[f][t] == s) return f;
        for (int f = 0; f < COUNT; f++) if (s.alterationSpecs == TAG[f]) return f;   // v22 faction secret weapons share the family tag
        return -1;
    }

    static final String[] FAMILY_NAMES = {ModLang.tr("Railgun"), ModLang.tr("Autocannon"), ModLang.tr("Artillery"), ModLang.tr("Blaster"), ModLang.tr("Disintegrator"), ModLang.tr("Arc Projector")};
    static final String[] ICONS = {"icon_railgun", "icon_autocannon", "icon_artillery", "icon_blaster", "icon_disintegrator", "icon_arc"};

    static String familyName(int f) {
        return f >= 0 && f < COUNT ? ModLang.re(FAMILY_NAMES[f]) : "";
    }

    static int familyOf(Object bullet) {
        if (!(bullet instanceof EnergyBullet)) return -1;
        AlterationSpecs a = ((EnergyBullet) bullet).alterationSpecs;
        for (int f = 0; f < COUNT; f++) if (TAG[f] == a) return f;
        return -1;
    }

    static String typeName(int f, int t) {
        return BASE[f] + suffix(t);
    }

    private static int[] parse(String n) {
        for (int r = 0; r < 3; r++) {
            if (!n.startsWith(RESKIN_BASE[r])) continue;
            int t = tierOf(n.substring(RESKIN_BASE[r].length()));
            if (t >= 0) return new int[]{RESKIN_PARENT[r], t, r};
        }
        for (int f = 0; f < COUNT; f++) {
            if (!n.startsWith(BASE[f])) continue;
            int t = tierOf(n.substring(BASE[f].length()));
            if (t >= 0) return new int[]{f, t};
        }
        return null;
    }

    public static String label(SpaceObjectType t) {
        String lance = ModLance.label(t);   // v43a-17
        if (lance != null) return lance;
        int[] ft = parse(t.name());
        if (ft != null && ft.length > 2) return tierName(ft[1]) + " " + ModLang.re(RESKIN_NAME[ft[2]]);
        return ft == null ? null : tierName(ft[1]) + " " + ModLang.re(NAME[ft[0]]);
    }

    public static String desc(SpaceObjectType t) {
        String lance = ModLance.desc(t);   // v43a-17
        if (lance != null) return lance;
        int[] ft = parse(t.name());
        if (ft == null) return null;
        String d;
        if (ft.length > 2) {
            String[] rd = {ModLang.tr("A Reaver shell scatters jagged metal across the target's path."), ModLang.tr("A Helion focusing array channels its charge into a narrow, brilliant lance."),
                ModLang.tr("Living Kre'tari weapons shed hardened spines grown within their own bodies.")};
            return "<b>" + ModLang.re(RESKIN_NAME[ft[2]]) + "</b>: " + rd[ft[2]] + source(ft[0], ft[1]);
        }
        switch (ft[0]) {
            case RAIL: d = ModLang.tr("<b>Railgun</b>: magnetic slug thrower. Very long range, near-instant slugs, heavy damage per shot, slow reload."); break;
            case AUTO: d = ModLang.tr("<b>Autocannon</b>: rapid-fire projectile gun. Small shells, huge rate of fire, spread at range."); break;
            case ARTY: d = ModLang.tr("<b>Artillery</b>: siege gun. Very slow reload, enormous shells that also hit everything within 180 of the impact (50%)."); break;
            case BLAST: d = ModLang.tr("<b>Blaster</b>: short-range plasma brawler. The highest damage per second, but the bolts fizzle out quickly."); break;
            case DISINT: d = ModLang.tr("<b>Disintegrator</b>: entropic beam pulses. Damage ramps up to +100% while you keep hitting the same target, resets when you switch."); break;
            default: d = ModLang.tr("<b>Arc Projector</b>: lightning bolts that jump from the target to 2 more enemies within 450 (60% damage each)."); break;
        }
        return d + source(ft[0], ft[1]);
    }

    /** Where a gun comes from: its shops, or the enemy level it drops around (extra tiers no shop sells). */
    private static String source(int f, int t) {
        String range = t == EXTRA_FIRST || t == EXTRA_FIRST + 1 ? "<br><br>" + ModLang.tr("15% longer range than other guns of its kind.") : "";
        if (t >= EXTRA_FIRST && t != ASSAULT) {
            return range + ModLang.tr("<br><br><font color='#c8c8c8'><b>Found:</b> dropped by enemies around level ") + EXTRA_REQ[t - EXTRA_FIRST] + ".</font>";
        }
        return ModLang.tr("<br><br><font color='#6ad0ff'><b>Sold at:</b> ") + soldAt(f, t) + "</font>";
    }

    // ------------------------------------------------------------------ shops
    private static String soldAt(int f, int t) {
        List<String> s = new ArrayList<String>();
        for (String[] r : SHOP_RULES(f, t)) s.add(r[1]);
        return s.isEmpty() ? ModLang.tr("rare drop") : android.text.TextUtils.join(", ", s);
    }

    /** {station name, readable place} for a family / tier. */
    private static String[][] SHOP_RULES(int f, int t) {
        List<String[]> out = new ArrayList<String[]>();
        if (t == 0) out.add(new String[]{UniverseName.STATION_REPLEX_INC, "Replex laser inc (Ventohigh)"});
        if (t == 1 && (f == AUTO || f == BLAST || f == RAIL)) out.add(new String[]{UniverseName.STATION_REPLEX_INC, "Replex laser inc (Ventohigh)"});
        if ((t == 1 || t == 2) && (f == AUTO || f == ARTY || f == DISINT)) out.add(new String[]{"smuggler", ModLang.tr("Smuggler stations (Pirate Bay, Solar Field)")});
        if ((t == 1 || t == 2) && (f == RAIL || f == BLAST || f == ARTY || f == ARC)) out.add(new String[]{UniverseName.SPARTAN_LASER_FACTORY, "Laser shop (Spartan HQ)"});
        if (t == 3 || t == ASSAULT || (t == 2 && (f == DISINT || f == ARC))) out.add(new String[]{UniverseName.STATION_OMICRON_PRIME_GOODS, "Omicron goods station (Omicron Prime)"});
        return out.toArray(new String[out.size()][]);
    }

    private static final Map<Station, Boolean> stocked = new WeakHashMap<Station, Boolean>();

    static boolean factionShop(Station shop) { return Boolean.TRUE.equals(stocked.get(shop)); }

    /** On every sector load (ModCaps.tick): put the families on the matching stations' shelves. */
    public static void stockShops() {
        try {
            List<Element> els = ObjectRegistry.INSTANCE.game.currentLevel.elements;
            for (int i = 0; i < els.size(); i++) {
                Element e = els.get(i);
                if (!(e instanceof Station) || stocked.containsKey(e)) continue;
                Station st = (Station) e;
                if (st.name == null) continue;
                String n = st.name.toLowerCase();
                boolean any = false;
                for (int f = 0; f < COUNT; f++) {
                    for (int t = 0; t <= ASSAULT; t++) {
                        for (String[] r : SHOP_RULES(f, t)) {
                            if (r[0] != null && n.contains(r[0].toLowerCase())) {
                                st.inventory.addObject(SpaceObject.ofInfinite(SpaceObjectType.valueOf(typeName(f, t))));
                                for (int k = 0; k < 3; k++) {
                                    if (RESKIN_PARENT[k] != f) continue;   // v34: reskins sit next to their parent family
                                    st.inventory.addObject(SpaceObject.ofInfinite(SpaceObjectType.valueOf(RESKIN_BASE[k] + suffix(t))));
                                }
                                any = true;
                            }
                        }
                    }
                }
                stocked.put(st, Boolean.valueOf(any));
            }
        } catch (Throwable t) {
            // shops keep their stock
        }
    }

    // ------------------------------------------------------------------ firing
    /** From Mod.addBullet: per-family bullet colour and range. */
    public static void onBullet(PlayerShip ps, Object o) {
        try {
            int f = familyOf(o);
            if (f < 0) return;
            EnergyBullet b = (EnergyBullet) o;
            int rs = ps == null ? -1 : reskinOf(ps.laserSpec);
            float[] col = rs >= 0 ? RESKIN_COLOR[rs] : COLOR[f];
            b.r = col[0];
            b.g = col[1];
            b.b = col[2];
            b.a = 1.0f;
            b.lifeTimeInMilli = (long) (b.lifeTimeInMilli * STAT[f][4] * (ps == null ? 1.0f : extraRange(ps.laserSpec)));
            // v60: the muzzle effect is ModShots.spawned's (per weapon look)
        } catch (Throwable t) {
            return;
        }
    }

    static final String[] SOUND = {"wpn_rail", "wpn_auto", "wpn_arty", "wpn_blast", "wpn_disint", "wpn_arc"};
    static final long[] GAP = {120, 70, 200, 90, 90, 120};

    /** True when the equipped gun is one of the families (its own sound, deeper on bigger hulls). */
    public static boolean playFire(PlayerShip ps) {
        try {
            int f = family(ps.laserSpec);
            if (f < 0) return false;
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            int cls = h == null ? -1 : h.cls;
            float rate = cls == ModShips.TITAN ? 0.72f : (cls == ModShips.BATTLESHIP || cls == ModShips.CAPITAL) ? 0.84f
                : (cls == ModShips.CRUISER || cls == ModShips.BATTLECRUISER) ? 0.93f : 1.0f;
            float gain = cls == ModShips.TITAN ? 1.0f : 0.75f;
            ModSound.play(SOUND[f], gain, rate * ModFx.rnd(0.96f, 1.04f), GAP[f]);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    // ------------------------------------------------------------------ visuals
    private static ModFx.Sprite[] sprites;
    private static int trail;

    /** From ModTitan.bullet: family bullet sprites (bigger on titans) + trails. Null = not a family bullet. */
    public static Drawable bullet(EnergyBullet e, boolean titan) {
        return bullet(e, titan, true);
    }

    /** v43a-15: trails = false for small enemy ships (owner rule: fancy effects on big classes only). */
    static Drawable bullet(EnergyBullet e, boolean titan, boolean trails) {
        int f = familyOf(e);
        if (f < 0) return null;
        if (sprites == null) {
            sprites = new ModFx.Sprite[COUNT * 2];
            String[] tex = {"fx_bolt", "fx_bolt", "fx_core", "fx_glow", "fx_bolt", "fx_spark"};
            float[][] wh = {{24, 190}, {10, 36}, {64, 64}, {44, 44}, {18, 64}, {44, 44}};
            for (int k = 0; k < COUNT; k++) {
                sprites[k] = ModFx.fixed(tex[k], wh[k][0], wh[k][1], true);
                sprites[COUNT + k] = ModFx.fixed(tex[k], wh[k][0] * 1.8f, wh[k][1] * 1.6f, true);
            }
        }
        ModFx.Sprite s = sprites[(titan ? COUNT : 0) + f];
        if (s.myTexture == null) ModFx.rebind(s, f == ARTY ? "fx_core" : f == BLAST ? "fx_glow" : f == ARC ? "fx_spark" : "fx_bolt");
        if (trails) trail(e, f);
        return s.myTexture == null ? null : s;
    }

    /** Family trail particles for one bullet this frame (v43a-15: shared with ModEnemyGuns). */
    static void trail(EnergyBullet e, int f) {
        if (f == RAIL) {
            ModFx.part("fx_beam", e.position.x, e.position.y, 0, 0, 320, 16, 6, COLOR[f][0], COLOR[f][1], COLOR[f][2], 0.85f, true, false);
            ModFx.part("fx_glow", e.position.x, e.position.y, 0, 0, 180, 70, 20, COLOR[f][0], COLOR[f][1], COLOR[f][2], 0.6f, true, false);
        } else if (f == ARTY) {
            ModFx.part("fx_glow", e.position.x, e.position.y, 0, 0, 160, 110, 50, 1.0f, 0.6f, 0.25f, 0.75f, true, false);
            if (((trail++) & 1) == 0)
                ModFx.part("fx_smoke", e.position.x, e.position.y, 0, 0, 900, 30, 80, 0.5f, 0.45f, 0.4f, 0.6f, false, false);
        } else if (f == ARC && Math.random() < 0.5) {
            ModFx.part("fx_spark", e.position.x + ModFx.rnd(-14, 14), e.position.y + ModFx.rnd(-14, 14), 0, 0, 120, 20, 8, 0.7f, 0.85f, 1.0f, 1.0f, true, false);
        }
    }

    // ------------------------------------------------------------------ impacts
    private static Element rampTarget, rampTargetE;
    private static long rampSinceE, rampLastE, rampLast;
    private static float rampLevel;
    private static final ArrayList<Element> near = new ArrayList<Element>();
    static final float[] arcs = new float[6 * 8];   // x1,y1,x2,y2,ttl,unused per arc
    static int arcCount;

    /** Hook: EnergyBullet.onImpactWithElement (before the hit's damage is applied). */
    public static void onImpact(EnergyBullet b, Element target) {
        try {
            if (ModLance.onImpact(b, target)) return;   // v43a-17 Phoenix Lance (no family)
            if (ModEnemyGuns.lanceRepeat(b, target)) return;   // audit F3: a Helion flagship lance passing through
            int f = familyOf(b);
            if (target == null) return;
            boolean drawn = ModShots.impact(b, target);   // v60: impact per weapon look (stock bullets too)
            if (f < 0) return;
            if (!drawn) ModVfx.impact(b, target, f);   // visual upgrade: sparks, flash, impact art (wrapped)
            PlayerShip ps = ObjectRegistry.INSTANCE.playerShip;
            float[] c = COLOR[f];
            boolean mine = b.sender == ps;          // v33: flagship batteries fire the families too: no splash/chains on the player's side
            if (!mine) ModEnemyGuns.onImpact(b, target, f);   // v43a-15 faction signatures (acid, ion)
            switch (f) {
                case DISINT: {
                    long now = System.currentTimeMillis();
                    if (!mine) {
                        if (target != rampTargetE || now - rampLastE > 1000) { rampTargetE = target; rampSinceE = now; }   // a pause restarts the ramp
                        rampLastE = now;
                        b.damage *= 1 + Math.min(1.0f, (now - rampSinceE) / 3000.0f);
                        ModFx.part("fx_core", target.position.x, target.position.y, 0, 0, 160, 30, 90, 1.0f, 0.35f, 0.3f, 0.9f, true, true);
                        break;
                    }
                    // audit A5 (owner): +100% after 3 s on the same target; the bonus drains to zero over 3 s of not
                    // firing (a gap over 1 s, the enemy version's pause rule, counts as not firing)
                    long gap = rampLast == 0 ? 0 : now - rampLast;
                    if (target != rampTarget) { rampTarget = target; rampLevel = 0; }
                    else if (gap <= 1000) rampLevel = Math.min(1.0f, rampLevel + gap / 3000.0f);
                    else rampLevel = Math.max(0.0f, rampLevel - (gap - 1000) / 3000.0f);
                    rampLast = now;
                    float ramp = rampLevel;
                    b.damage *= 1 + ramp;
                    ModFx.part("fx_core", target.position.x, target.position.y, 0, 0, 160, 30, 60 + 80 * ramp, 1.0f, 0.25f + 0.2f * ramp, 0.3f, 0.9f, true, true);
                    break;
                }
                case ARTY: {
                    if (mine) Mod.enemiesInto(near);
                    else near.clear();
                    for (int i = 0; i < near.size(); i++) {
                        Element e = near.get(i);
                        if (e == target || e.removed) continue;
                        if (e.position.distance(target.position) < 180) e.applyDamage(b.damage * 0.5f, b.sender, b);
                    }
                    if (!mine && ps != null && target != ps && ps.position.distance(target.position) < 220
                        && !(b.sender instanceof fr.testudo.spacecorsair.business.world.station.Station && !ModStationGuns.playerWanted()))   // v44: station splash spares a peaceful player
                        ps.applyDamage(ModStationGuns.damageIn(ps, b.damage * 0.5f, b), b.sender, b);
                    ModFx.part("fx_core", target.position.x, target.position.y, 0, 0, 260, 40, 260, 1.0f, 0.75f, 0.4f, 1.0f, true, true);
                    ModFx.part("fx_shock", target.position.x, target.position.y, 0, 0, 380, 40, 380, 1.0f, 0.55f, 0.2f, 0.8f, true, true);
                    for (int i = 0; i < 4; i++) {
                        ModFx.part("fx_smoke", target.position.x, target.position.y, ModFx.rnd(-60, 60), ModFx.rnd(-60, 60), 1200, 40, 120, 0.35f, 0.33f, 0.3f, 0.6f, false, true);
                        ModFx.lastDrag(1.2f);
                    }
                    ModSound.play("titan_blast", 0.45f, 1.25f, 150);
                    break;
                }
                case ARC: {
                    if (mine) Mod.enemiesInto(near);
                    else near.clear();
                    Element from = target;
                    int jumps = 0;
                    for (int n = 0; n < 2; n++) {
                        Element best = null;
                        float bd = 450;
                        for (int i = 0; i < near.size(); i++) {
                            Element e = near.get(i);
                            if (e == target || e == from || e.removed) continue;
                            float d = e.position.distance(from.position);
                            if (d < bd) { bd = d; best = e; }
                        }
                        if (best == null) break;
                        best.applyDamage(b.damage * 0.6f, b.sender, b);
                        addArc(from.position.x, from.position.y, best.position.x, best.position.y);
                        near.remove(best);
                        from = best;
                        jumps++;
                    }
                    ModFx.part("fx_spark", target.position.x, target.position.y, 0, 0, 200, 60, 20, c[0], c[1], c[2], 1.0f, true, true);
                    break;
                }
                case RAIL:
                    ModFx.part("fx_streak", target.position.x, target.position.y, 0, 0, 200, 120, 60, c[0], c[1], c[2], 1.0f, true, true);
                    break;
                default:
                    ModFx.part("fx_core", target.position.x, target.position.y, 0, 0, 140, 24, 60, c[0], c[1], c[2], 0.9f, true, true);
                    break;
            }
        } catch (Throwable t) {
            // the hit still lands
        }
    }

    /** v43a-15: enemy disintegrator ramp 0..1 (ModEnemyGuns Varn bolts thicken with it). */
    /** v60: the player's disintegrator ramp 0..1 (ModShots beam width / colour), draining like the damage bonus. */
    static float playerRamp() {
        long gap = rampLast == 0 ? Long.MAX_VALUE : System.currentTimeMillis() - rampLast;
        if (gap <= 1000) return rampLevel;
        return Math.max(0.0f, rampLevel - (gap - 1000) / 3000.0f);
    }

    static float enemyRamp() {
        long now = System.currentTimeMillis();
        if (rampTargetE == null || now - rampLastE > 1000) return 0;
        return Math.min(1.0f, (now - rampSinceE) / 3000.0f);
    }

    static void addArc(float x1, float y1, float x2, float y2) {
        int i = (arcCount % 8) * 6;
        arcs[i] = x1; arcs[i + 1] = y1; arcs[i + 2] = x2; arcs[i + 3] = y2; arcs[i + 4] = 160;
        arcCount++;
    }

    /** Per frame from ModCaps.drawOver: lightning arcs. */
    static void drawArcs(long j) {
        ModShots.draw(j);   // v60: fading shot lines, beams, emitters, charge glows
        for (int k = 0; k < 8; k++) {
            int i = k * 6;
            if (arcs[i + 4] <= 0) continue;
            arcs[i + 4] -= j;
            float x1 = arcs[i], y1 = arcs[i + 1], x2 = arcs[i + 2], y2 = arcs[i + 3];
            float px = x1, py = y1;
            for (int s = 1; s <= 7; s++) {
                float t = s / 7.0f;
                float nx = x1 + (x2 - x1) * t + (s < 7 ? ModFx.rnd(-22, 22) : 0);
                float ny = y1 + (y2 - y1) * t + (s < 7 ? ModFx.rnd(-22, 22) : 0);
                ModFx.line(px, py, nx, ny, 0.75f, 0.85f, 1.0f, 1.0f);
                px = nx;
                py = ny;
            }
            ModFx.spr("fx_glow", x2, y2, 70, 70, 0, 0.55f, 0.75f, 1.0f, 0.8f, true);
        }
    }
}
