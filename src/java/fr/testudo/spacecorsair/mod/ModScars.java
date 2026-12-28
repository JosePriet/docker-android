package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.ennemis.Ennemis;
import fr.testudo.spacecorsair.business.player.PlayerShip;
import fr.testudo.spacecorsair.business.projectiles.AlienLaser;
import fr.testudo.spacecorsair.business.projectiles.ElectricBullet;
import fr.testudo.spacecorsair.business.projectiles.EnergyLaser;
import fr.testudo.spacecorsair.business.projectiles.LaserBeam;
import fr.testudo.spacecorsair.business.projectiles.LaserBeamBullet;
import fr.testudo.spacecorsair.business.projectiles.Missile;
import fr.testudo.spacecorsair.business.projectiles.Projectile;
import fr.testudo.spacecorsair.business.projectiles.VortexProjectile;
import fr.testudo.spacecorsair.business.world.civil.CivilShip;
import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.Vector2;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Damage states (owner 2026-11-28/30, proposal space-corsair/proposals/damage-states-and-wrecks.md, recommended answers).
 * - Hit marks: every 3% of the hull lost to one weapon family stamps that family's decal (33 GPT kill decals in
 *   scar_atlas, 11 families x 3) where the shot landed, snapped to a spot deep enough inside the hull outline
 *   (ModArt interior grid) so no mark hangs off into space. The mark rides with the ship. Oldest marks go past the cap.
 *   Repairing removes marks (one per 3% of hull regained). Destroyers and bigger only; frigates get none.
 * - Live reaction when a mark lands: missiles/artillery blow plate chunks off, rails/lasers/lances leave a cooling hot
 *   line, blasters/disintegrators a molten glow, autocannon/flak sparks, arc sparks crawling, spines an acid hiss.
 * - HP stages (75 / 50 / 25%): scorch, then cracks with ember glow, on every destroyer+ hull that has no stage layer of
 *   its own (the player's hull, ModCaps, and flagships / police titans, ModCapitals, keep theirs).
 * - Damage share per family and the killing family feed the wreck (ModWreck: variant, pieces, marks carried over).
 * - Visual quality (ModVfx): Low = none of this (the look before), Medium = fewer marks, no glows, High = all.
 * Hook: start of Element.applyDamage (hooks60_scars), after the killer is credited and before the hull drops.
 */
public final class ModScars {
    private ModScars() {}

    // ------------------------------------------------------------------ families (scar_atlas order, scripts/scar_atlas.py)
    static final int RAIL = 0, AUTO = 1, ARTY = 2, BLAST = 3, DISINT = 4, ARC = 5, LASER = 6, MISSILE = 7, FLAK = 8, LANCE = 9, SPINES = 10, NFAM = 11;
    /** ModEnemyGuns faction order (spartan, reaver, kretari, varn, ironclad, helion, warden) to the family its ships fire. */
    static final int[] FACTION_FAMILY = {RAIL, FLAK, SPINES, DISINT, ARTY, BLAST, ARC};
    static final int[] RESKIN_FAMILY = {FLAK, LANCE, SPINES};   // ModWeapons.RESKIN_BASE order

    /** One mark per this share of the max hull lost to one family. */
    static final float STAMP_FRAC = 0.03f;
    /** Mark caps per ship by size class (0 frigate, 1 destroyer, 2 cruiser-class, 3 battleship+), Medium / High. */
    static final int[][] CAP = {{0, 3, 6, 10}, {0, 5, 10, 16}};
    /** Marks drawn per frame across all ships, Medium / High. */
    static final int[] FRAME_CAP = {120, 200};
    /** Mark size as a fraction of the hull canvas by size class (the decal art fills about half its cell). */
    static final float[] SIZE = {0, 0.30f, 0.22f, 0.16f};
    static final float[] FAM_SCALE = {0.9f, 1.0f, 1.3f, 1.0f, 1.05f, 1.0f, 0.9f, 1.3f, 1.0f, 1.0f, 1.0f};
    /** Hot-glow lifetime (ms) after a mark lands, per family (0 = none). High only. */
    static final long[] HOT_MS = {3000, 0, 1500, 8000, 8000, 0, 3000, 1500, 0, 4000, 2000};
    static final float[][] HOT_RGB = {
        {1.0f, 0.55f, 0.2f}, {0, 0, 0}, {1.0f, 0.5f, 0.15f}, {1.0f, 0.45f, 0.12f}, {1.0f, 0.2f, 0.15f}, {0, 0, 0},
        {1.0f, 0.6f, 0.25f}, {1.0f, 0.5f, 0.15f}, {0, 0, 0}, {1.0f, 0.85f, 0.35f}, {0.5f, 1.0f, 0.3f}};
    static final int MAXM = 16;

    static final class State {
        final float[] share = new float[NFAM];
        final float[] pend = new float[NFAM];
        int killFam = -1;   // family of the latest hull damage (the killing blow at death)
        int n, next;        // marks in use, ring slot for the next one
        final float[] u = new float[MAXM], v = new float[MAXM], size = new float[MAXM], rot = new float[MAXM];
        final byte[] cell = new byte[MAXM];
        final long[] born = new long[MAXM];
        float lastHp = 1;
        long nextArc;
    }

    private static final Map<Element, State> STATES = Collections.synchronizedMap(new WeakHashMap<Element, State>());

    static State state(Element e) {
        return e == null ? null : STATES.get(e);
    }

    private static State make(Element e) {
        State s = STATES.get(e);
        if (s == null) {
            s = new State();
            STATES.put(e, s);
        }
        return s;
    }

    /** Sector change: marks belong to the ships of the old sector. */
    static void onLevel() {
        synchronized (STATES) {   // the player's own hull keeps its marks and damage history across sectors
            java.util.Iterator<Element> it = STATES.keySet().iterator();
            while (it.hasNext()) if (!(it.next() instanceof PlayerShip)) it.remove();
        }
        debrisN = 0;
        java.util.Arrays.fill(dTex, null);
    }

    // ------------------------------------------------------------------ the hook
    /** Smali hook (hooks60_scars) at the start of Element.applyDamage(f, sender, projectile). Never changes the damage. */
    public static void damage(Element e, float f, Element sender, Projectile p) {
        ModTestKit.damage(e, f, sender, p);   // dev test kit (test profile only): damage meter
        ModTestKit.guard(e, f);               // and the test range dummy
        try {
            if (f <= 0 || p == null || e == null || e.removed || e.life <= 0) return;
            if (e instanceof ModWreck || e instanceof Projectile || e.isParticule) return;
            if (!(e instanceof Ennemis || e instanceof CivilShip || e instanceof PlayerShip) || Mod.isDrone(e)) return;
            int fam = family(p, sender);
            State s = make(e);
            s.share[fam] += f;
            s.killFam = fam;
            int q = ModVfx.quality();
            if (q == ModVfx.LOW) return;
            int cls = cls(e);
            if (cls < 1) return;
            float max = e.maxLife > 0 ? e.maxLife : 1;
            s.pend[fam] += f;
            ModShipFx.hitAt(e, p.position, fam);   // FX batch 1 #3: seams follow where the damage lands
            if (s.pend[fam] < max * STAMP_FRAC) return;
            s.pend[fam] = 0;
            stamp(e, s, fam, p.position.x, p.position.y, cls, q);
        } catch (Throwable t) {
            // marks are cosmetic: the damage always happens
        }
    }

    /** Reaver plate stripping (ModReaver, owner 2026-12-02): one blown-plate mark (missile family decal) at a world point. */
    static void plateMark(Element e, float x, float y) {
        try {
            int q = ModVfx.quality();
            int cls = cls(e);
            if (q == ModVfx.LOW || cls < 1) return;
            stamp(e, make(e), MISSILE, x, y, cls, q);
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** v48 audit fix: Large-tier FX hull (battleship, titan, capital). The player's battleship counts (cls() puts it with
     *  cruisers for wreck sizing); NPCs keep the physic size class. */
    static boolean big(Element e) {
        if (e instanceof PlayerShip) {
            PlayerShip ps = (PlayerShip) e;
            if (ps.shipSpec == null) return false;
            ModShips.Hull h = ModShips.hullFor(ps.shipSpec);
            int c = h != null ? h.cls : ModShips.originalClass(ps.shipSpec);
            return c == ModShips.BATTLESHIP || c == ModShips.TITAN || c == ModShips.CAPITAL;
        }
        return ModWreck.sizeClass(e) >= 3;
    }

    /** Size class: the player's hull class, otherwise ModWreck's size class from the physic size. */
    static int cls(Element e) {
        if (e instanceof PlayerShip) {
            PlayerShip ps = (PlayerShip) e;
            return ps.shipSpec == null ? 0 : ModWreck.playerClass(ps);
        }
        return ModWreck.sizeClass(e);
    }

    /** Weapon family of a projectile: missiles, mod families and reskins, faction guns, then the stock projectile kinds. */
    static int family(Projectile p, Element sender) {
        if (p instanceof Missile) return MISSILE;
        if (ModLance.isLance(p)) return LANCE;
        if (p instanceof ElectricBullet) return ARC;
        if (p instanceof VortexProjectile) return DISINT;
        if (sender instanceof PlayerShip) {
            int r = ModWeapons.reskinOf(((PlayerShip) sender).laserSpec);
            if (r >= 0 && r < RESKIN_FAMILY.length && ModWeapons.familyOf(p) >= 0) return RESKIN_FAMILY[r];
        }
        if (sender != null && !sender.isPlayer) {
            int[] w = ModEnemyGuns.shooter(sender);
            if (w[0] >= 0 && w[0] < FACTION_FAMILY.length) return FACTION_FAMILY[w[0]];
        }
        int wf = ModWeapons.familyOf(p);   // RAIL..ARC share the scar order
        if (wf >= 0 && wf < ModWeapons.COUNT) return wf;
        if (p instanceof EnergyLaser || p instanceof LaserBeam || p instanceof LaserBeamBullet || p instanceof AlienLaser) return LASER;
        return AUTO;
    }

    // ------------------------------------------------------------------ marks
    private static final Vector2 tmp = new Vector2(), tmp2 = new Vector2();

    static float dimW(Drawable d) {
        if (d instanceof ModFx.Sprite) return ((ModFx.Sprite) d).w;
        return d.dimensions == null ? 0 : d.dimensions.x;
    }

    static float dimH(Drawable d) {
        if (d instanceof ModFx.Sprite) return ((ModFx.Sprite) d).h;
        return d.dimensions == null ? 0 : d.dimensions.y;
    }

    private static void stamp(Element e, State s, int fam, float hx, float hy, int cls, int q) {
        Drawable d = e.getDrawableObject();
        if (d == null) return;
        float W = dimW(d), H = dimH(d);
        if (W <= 0 || H <= 0) return;
        byte[] grid = ModArt.interior(d.myTexture);
        if (grid == null) return;   // stock art the mod never loaded: no outline to keep the mark on
        tmp.set(hx - e.position.x, hy - e.position.y).applyRotatation(-Math.toRadians(e.spin));
        float u = tmp.x / W + 0.5f, v = tmp.y / H + 0.5f;
        if (!snap(grid, u, v, SIZE[Math.min(3, cls)] * FAM_SCALE[fam], snapOut)) return;
        int g = ModArt.GRID, best = (int) snapOut[0];
        float size = snapOut[1];
        float mu = ((best % g) + 0.25f + 0.5f * (float) Math.random()) / g;
        float mv = ((best / g) + 0.25f + 0.5f * (float) Math.random()) / g;
        int cap = Math.min(MAXM, CAP[q == ModVfx.HIGH ? 1 : 0][Math.min(3, cls)]);
        if (cap <= 0) return;
        int i;
        if (s.n < cap) i = s.n++;
        else { i = s.next % cap; s.next = (s.next + 1) % cap; }
        s.u[i] = mu;
        s.v[i] = mv;
        s.size[i] = size;
        s.rot[i] = (float) (Math.random() * 360);
        s.cell[i] = (byte) (fam * 3 + (int) (Math.random() * 3));
        s.born[i] = System.currentTimeMillis();
        react(e, fam, mu, mv, W, H, size * Math.max(W, H), q);
    }

    private static final float[] snapOut = new float[2];

    /**
     * Where a mark of `size` (fraction of the canvas) hit at (u, v) lands: the nearest grid cell deep enough inside the
     * hull for the decal's visible radius (0.3 x size); if none is, the deepest cell and a size shrunk to fit.
     * out = {cell index, size}. False when the grid has no hull at all.
     */
    static boolean snap(byte[] grid, float u, float v, float size, float[] out) {
        int g = ModArt.GRID;
        int need = Math.max(1, (int) Math.ceil(0.3f * size * g));
        int gx = clamp((int) (u * g), 0, g - 1), gy = clamp((int) (v * g), 0, g - 1);
        int best = -1, bestDepth = 0;
        float bestD = Float.MAX_VALUE;
        for (int y = 0; y < g; y++) {
            for (int x = 0; x < g; x++) {
                int dep = grid[y * g + x];
                if (dep <= 0) continue;
                float dd = (x - gx) * (x - gx) + (y - gy) * (y - gy);
                boolean ok = dep >= need, bestOk = bestDepth >= need;
                // deep enough cells win by distance; while none is, the deepest cell (nearest among equals)
                if (best < 0 || ok && (!bestOk || dd < bestD) || !ok && !bestOk && (dep > bestDepth || dep == bestDepth && dd < bestD)) {
                    best = y * g + x;
                    bestDepth = dep;
                    bestD = dd;
                }
            }
        }
        if (best < 0) return false;
        out[0] = best;
        out[1] = bestDepth < need ? Math.max(0.05f, Math.min(size, bestDepth / (0.3f * g))) : size;
        return true;
    }

    private static int clamp(int x, int a, int b) {
        return x < a ? a : x > b ? b : x;
    }

    /** Effects the moment a mark lands (world point of the mark). */
    private static void react(Element e, int fam, float u, float v, float W, float H, float ms, int q) {
        ModFx.local(e.position, e.spin, (u - 0.5f) * W, (v - 0.5f) * H, tmp2);
        float x = tmp2.x, y = tmp2.y;
        boolean high = q == ModVfx.HIGH;
        switch (fam) {
            case MISSILE:
            case ARTY: {
                int n = high ? 2 + (int) (Math.random() * 3) : 1 + (int) (Math.random() * 2);
                for (int k = 0; k < n; k++) {   // plating blown off the hull
                    double ang = Math.random() * Math.PI * 2;
                    float sp = ms * (0.8f + (float) Math.random());
                    ModLive.chunk("debris_sheet", 4, 4, (int) (Math.random() * 16), x, y, ms * (0.18f + (float) Math.random() * 0.12f), 1800,
                        e.speed.x * 100 + (float) Math.cos(ang) * sp, e.speed.y * 100 + (float) Math.sin(ang) * sp);
                }
                ModLive.fx("fx_smoke_sheet", 4, 16, x, y, ms * 0.9f, 1100, 0.35f, 0.33f, 0.32f, false);
                break;
            }
            case AUTO:
            case FLAK:
            case RAIL:
            case LASER:
            case LANCE:
                ModLive.fx("fx_sparks_sheet", 4, 16, x, y, ms * 0.5f, 380, 1.0f, 0.8f, 0.45f, true);
                break;
            case BLAST:
            case DISINT:
                if (high) ModLive.fx("fx_sparks_sheet", 4, 16, x, y, ms * 0.45f, 600, 1.0f, 0.5f, 0.2f, true);   // slag
                break;
            case ARC:
                ModLive.fx("fx_sparks_sheet", 4, 16, x, y, ms * 0.6f, 450, 0.55f, 0.75f, 1.0f, true);
                break;
            case SPINES:
                ModLive.fx("fx_smoke_sheet", 4, 16, x, y, ms * 0.6f, 900, 0.45f, 1.0f, 0.35f, true);   // acid hiss
                break;
            default:
                break;
        }
    }

    // ------------------------------------------------------------------ drawing
    private static int frameDrawn;

    /** ModLive.frame: per-frame mark budget. */
    static void frame() {
        frameDrawn = 0;
        drawDebris();
    }

    /**
     * Over a non-player hull (ModLive.over) and over the player's hull (ModCaps.drawOver). stages: draw the HP-stage layer
     * (enemies without one of their own).
     */
    static void draw(Element e, Drawable d, boolean stages) {
        try {
            int q = ModVfx.quality();
            if (d == null) return;
            if (!(e instanceof Ennemis || e instanceof CivilShip || e instanceof PlayerShip) || Mod.isDrone(e)) return;
            int cls = cls(e);
            if (cls < 1) return;
            float hp = e.maxLife > 0 ? Math.max(0, Math.min(1, e.life / e.maxLife)) : 1;
            if (hp < 0.4f) ModWreck.prefetchVariant(e, ModArt.artOf(d.myTexture), q);   // its wreck art is decoded before the kill
            if (hp >= 0.995f) {   // full hull (repaired, or the player's new life): no marks and a fresh damage history, any quality
                State h = STATES.get(e);
                if (h != null && (h.n > 0 || h.killFam >= 0)) { h.lastHp = 0; heal(h, 1.0f); }
            }
            if (q == ModVfx.LOW) return;
            float W = dimW(d), H = dimH(d);
            if (W <= 0 || H <= 0) return;
            float alpha = Math.max(0, Math.min(1, e.a));
            if (stages && ModCapitals.cap(e) == null) drawStages(e, d, W, H, hp, cls, alpha, q == ModVfx.HIGH);
            ModShipFx.drawSeams(e, d, W, H, hp, alpha);   // FX batch 1 #3: glowing seams on the wreck break lines
            State s = STATES.get(e);
            if (s == null || s.n == 0) return;
            heal(s, hp);
            s.lastHp = hp;
            Texture at = ModArt.ready("scar_atlas");
            if (at == null) return;
            long now = System.currentTimeMillis();
            boolean high = q == ModVfx.HIGH;
            int fcap = FRAME_CAP[high ? 1 : 0];
            float side = Math.max(W, H);
            for (int i = 0; i < s.n && frameDrawn < fcap; i++) {
                frameDrawn++;
                ModFx.local(e.position, e.spin, (s.u[i] - 0.5f) * W, (s.v[i] - 0.5f) * H, tmp2);
                float ms = s.size[i] * side;
                int c = s.cell[i] & 0xff, cc = c % 8, cr = c / 8;
                ModFx.sprTex(at, tmp2.x, tmp2.y, ms, ms, e.spin + s.rot[i], 0.92f, 0.9f, 0.88f, 0.95f * alpha, false,
                    cc / 8.0f, cr / 8.0f, (cc + 1) / 8.0f, (cr + 1) / 8.0f);
                if (!high) continue;
                int fam = c / 3;
                long age = now - s.born[i];
                if (age >= 0 && age < HOT_MS[fam]) {   // cooling glow on a fresh mark
                    float k = 1.0f - age / (float) HOT_MS[fam];
                    float[] rgb = HOT_RGB[fam];
                    ModFx.spr("fx_glow", tmp2.x, tmp2.y, ms * 0.55f, ms * 0.55f, 0, rgb[0], rgb[1], rgb[2], 0.75f * k * k * alpha, true);
                }
                if (fam == ARC && hp < 0.5f && now > s.nextArc) {   // arc burns keep sparking once the hull is badly hurt
                    s.nextArc = now + 400 + (long) (Math.random() * 900);
                    ModLive.fx("fx_sparks_sheet", 4, 16, tmp2.x, tmp2.y, ms * 0.55f, 380, 0.55f, 0.75f, 1.0f, true);
                }
            }
        } catch (Throwable t) {
            // cosmetic
        }
    }

    /** Repairs take marks off: one per STAMP_FRAC of hull regained, oldest first; none left at full hull. */
    static void heal(State s, float hp) {
        if (hp <= s.lastHp + 0.001f) return;
        int keep = (int) Math.ceil((1.0f - hp) / STAMP_FRAC - 0.01f);
        if (hp >= 0.995f) {   // fully repaired (or a new life): the damage history starts over
            keep = 0;
            java.util.Arrays.fill(s.share, 0);
            java.util.Arrays.fill(s.pend, 0);
            s.killFam = -1;
        }
        if (s.n <= keep) return;
        // keep the newest `keep` marks
        int cap = s.n;
        int[] order = new int[cap];
        for (int i = 0; i < cap; i++) order[i] = i;
        for (int i = 1; i < cap; i++) {   // newest first (insertion sort, at most 16)
            int x = order[i], j = i - 1;
            while (j >= 0 && s.born[order[j]] < s.born[x]) { order[j + 1] = order[j]; j--; }
            order[j + 1] = x;
        }
        float[] u = new float[keep], v = new float[keep], sz = new float[keep], r = new float[keep];
        byte[] c = new byte[keep];
        long[] b = new long[keep];
        for (int k = 0; k < keep; k++) {
            int o = order[k];
            u[k] = s.u[o]; v[k] = s.v[o]; sz[k] = s.size[o]; r[k] = s.rot[o]; c[k] = s.cell[o]; b[k] = s.born[o];
        }
        for (int k = 0; k < keep; k++) {   // stored oldest first, so the ring overwrites the oldest once it is full again
            int o = keep - 1 - k;
            s.u[k] = u[o]; s.v[k] = v[o]; s.size[k] = sz[o]; s.rot[k] = r[o]; s.cell[k] = c[o]; s.born[k] = b[o];
        }
        s.n = keep;
        s.next = 0;
    }

    // ------------------------------------------------------------------ HP stages (hulls without their own stage layer)
    private static final Map<Texture, float[]> ANCHORS = Collections.synchronizedMap(new WeakHashMap<Texture, float[]>());

    /** Up to 7 spread-out deep points of the hull ({u, v} pairs), from the interior grid (farthest-point picking). */
    static float[] anchors(Texture t) {
        float[] a = ANCHORS.get(t);
        if (a != null) return a;
        byte[] grid = ModArt.interior(t);
        if (grid == null) return null;
        int g = ModArt.GRID;
        int[] pick = new int[7];
        int n = 0;
        while (n < 7) {
            int best = -1;
            float bestScore = 0;
            for (int i = 0; i < grid.length; i++) {
                if (grid[i] < 2) continue;
                float dmin = 1e9f;
                for (int k = 0; k < n; k++) {
                    float dx = (i % g) - (pick[k] % g), dy = (i / g) - (pick[k] / g);
                    dmin = Math.min(dmin, dx * dx + dy * dy);
                }
                float score = n == 0 ? grid[i] : dmin;
                if (score > bestScore) { bestScore = score; best = i; }
            }
            if (best < 0 || n > 0 && bestScore < 4) break;
            pick[n++] = best;
        }
        a = new float[n * 2];
        for (int k = 0; k < n; k++) {
            a[2 * k] = (pick[k] % g + 0.5f) / g;
            a[2 * k + 1] = (pick[k] / g + 0.5f) / g;
        }
        ANCHORS.put(t, a);
        return a;
    }

    private static void drawStages(Element e, Drawable d, float W, float H, float hp, int cls, float alpha, boolean glow) {
        int stage = hp < 0.25f ? 3 : hp < 0.5f ? 2 : hp < 0.75f ? 1 : 0;
        if (stage == 0) return;
        float[] an = anchors(d.myTexture);
        if (an == null) return;
        int n = Math.min(an.length / 2, stage == 1 ? 2 : stage == 2 ? 4 : 7);
        int fcap = FRAME_CAP[glow ? 1 : 0];
        if (frameDrawn >= fcap) return;   // stage decals share the per-frame mark budget
        frameDrawn += n;
        float side = Math.max(W, H);
        float ds = Math.max(30, side * (cls >= 3 ? 0.12f : 0.16f));
        long t = System.currentTimeMillis();
        boolean burn = ModShipFx.burns(e);   // FX batch 1 #3 (owner note): burn marks only for heat-producing damage
        for (int k = 0; k < n; k++) {
            ModFx.local(e.position, e.spin, (an[2 * k] - 0.5f) * W, (an[2 * k + 1] - 0.5f) * H, tmp2);
            if (burn) ModFx.spr("fx_scorch", tmp2.x, tmp2.y, ds, ds, e.spin + k * 67, 1, 1, 1, 0.85f * alpha, false);   // batch 1: heat only
            if (stage >= 2 && k % 2 == 0) {
                float pulse = 0.55f + 0.45f * (float) Math.sin(t / 130.0d + k);
                ModFx.spr("fx_crack", tmp2.x, tmp2.y, ds * 1.3f, ds * 1.3f, e.spin + k * 41, 1, 1, 1, (0.6f + 0.4f * pulse) * alpha, false);
                if (glow) ModFx.spr("fx_glow", tmp2.x, tmp2.y, ds * 0.9f, ds * 0.9f, 0, 1.0f, 0.45f, 0.1f, 0.25f * pulse * alpha, true);   // High only
            }
        }
    }

    // ------------------------------------------------------------------ wreck support
    /** The family that shaped the wreck: the killing blow's family (unknown: the largest damage share), -1 if none. */
    static int killFamily(Element e) {
        State s = STATES.get(e);
        if (s == null) return -1;
        if (s.killFam >= 0) return s.killFam;
        int best = -1;
        float bv = 0;
        for (int f = 0; f < NFAM; f++) if (s.share[f] > bv) { bv = s.share[f]; best = f; }
        return best;
    }

    /** Wreck variant index for a kill: 0 sliced (rail/laser/lance), 1 snapped (general), 2 blown apart (missile/artillery); 30% any. */
    static int variantFor(int fam, int count) {
        if (count <= 1) return 0;
        if (Math.random() < 0.3) return (int) (Math.random() * count);
        if (fam == RAIL || fam == LASER || fam == LANCE) return 0;
        if (fam == MISSILE || fam == ARTY) return count - 1;
        if (count == 2) return Math.random() < 0.5 ? 0 : 1;   // destroyers: husk or snapped
        return 1;
    }

    /** The marks of e as {u, v, size, rot, cell} rows (for the wreck pieces), or null. */
    static float[] marks(Element e) {
        State s = STATES.get(e);
        if (s == null || s.n == 0) return null;
        float[] r = new float[s.n * 5];
        for (int i = 0; i < s.n; i++) {
            r[5 * i] = s.u[i];
            r[5 * i + 1] = s.v[i];
            r[5 * i + 2] = s.size[i];
            r[5 * i + 3] = s.rot[i];
            r[5 * i + 4] = s.cell[i] & 0xff;
        }
        return r;
    }

    /** Draws one mark row (marks()) on a wreck piece at piece-local (lx, ly). */
    static void drawMark(float x, float y, float size, float rot, int cell, float alpha) {
        Texture at = ModArt.ready("scar_atlas");
        if (at == null) return;
        int cc = cell % 8, cr = cell / 8;
        ModFx.sprTex(at, x, y, size, size, rot, 0.8f, 0.78f, 0.76f, 0.95f * alpha, false, cc / 8.0f, cr / 8.0f, (cc + 1) / 8.0f, (cr + 1) / 8.0f);
    }

    // ------------------------------------------------------------------ persistent debris (frigates, battleship+ debris sheets)
    static final int DEBRIS = 48;
    private static final String[] dTex = new String[DEBRIS];
    private static final int[] dCols = new int[DEBRIS], dRows = new int[DEBRIS], dCell = new int[DEBRIS];
    private static final float[] dX = new float[DEBRIS], dY = new float[DEBRIS], dVX = new float[DEBRIS], dVY = new float[DEBRIS];
    private static final float[] dSize = new float[DEBRIS], dRot = new float[DEBRIS], dSpin = new float[DEBRIS];
    private static final long[] dStart = new long[DEBRIS], dLife = new long[DEBRIS];
    private static int debrisN, debrisNext;

    /** A drifting, spinning chunk (one cell of a cols x rows sheet) that fades over its last 30%; units per second. */
    static void debris(String tex, int cols, int rows, int cell, float x, float y, float size, long ms, float vx, float vy) {
        int i = debrisNext;
        debrisNext = (debrisNext + 1) % DEBRIS;
        if (debrisN < DEBRIS) debrisN++;
        dTex[i] = tex; dCols[i] = cols; dRows[i] = rows; dCell[i] = cell;
        dX[i] = x; dY[i] = y; dVX[i] = vx; dVY[i] = vy; dSize[i] = size;
        dRot[i] = (float) (Math.random() * 360);
        dSpin[i] = (float) (Math.random() - 0.5) * 60;
        dStart[i] = System.currentTimeMillis();
        dLife[i] = ms;
    }

    private static void drawDebris() {
        if (debrisN == 0) return;
        long now = System.currentTimeMillis();
        for (int i = 0; i < DEBRIS; i++) {
            if (dTex[i] == null) continue;
            long age = now - dStart[i];
            if (age < 0 || age >= dLife[i]) { dTex[i] = null; continue; }
            float sec = age / 1000.0f;
            float fade = age > dLife[i] * 0.7f ? 1.0f - (age - dLife[i] * 0.7f) / (dLife[i] * 0.3f) : 1.0f;
            Texture t = ModArt.ready(dTex[i]);
            if (t == null) continue;
            int c = dCell[i] % dCols[i], r = dCell[i] / dCols[i];
            float cu = 1.0f / dCols[i], cv = 1.0f / dRows[i];
            // cells of a square sheet are cols/rows times as tall as wide (wreck debris sheets: 4 x 2)
            ModFx.sprTex(t, dX[i] + dVX[i] * sec, dY[i] + dVY[i] * sec, dSize[i], dSize[i] * dCols[i] / (float) dRows[i], dRot[i] + dSpin[i] * sec,
                0.7f, 0.68f, 0.66f, fade, false, c * cu, r * cv, (c + 1) * cu, (r + 1) * cv);
        }
    }
}
