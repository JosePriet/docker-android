package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.Vector2;

/**
 * Visual upgrade item 9 (owner 2026-11-27): parallax nebula layers behind the action. Two layers of large soft clouds
 * (additive, low alpha) that drift at 15% and 35% of the camera's movement, so the stock star backdrop reads as deep space
 * with haze in front of it. Tint per sector (from the level name), cloud placement fixed per sector (hashed grid).
 * High: both layers; Medium: the far layer; Low: none. Queued from ModLive.frame, before every ship, so they sit under
 * all elements. Cost is additive fill: each layer covers about 1.3 screens at most.
 * Art: bg_nebula_1 far/diffuse, 2 mid/filaments, 3 near/wisps (Gemini 2026-12-01, greyscale additive, edges 0).
 */
public final class ModNebula {
    private ModNebula() {}

    static final float[] PARALLAX = {0.15f, 0.35f};   // far, near
    static final float[] TILE = {6000f, 4200f};       // grid spacing in layer space
    static final float[] ALPHA = {0.26f, 0.18f};
    static final float SIZE = 1.25f;                  // cloud sprite = this x the spacing (soft edges overlap)
    static final String[] TEX = {"bg_nebula_1", "bg_nebula_2", "bg_nebula_3"};
    private static final float[][] PALETTE = {
        {0.25f, 0.38f, 0.85f},   // deep blue
        {0.52f, 0.26f, 0.78f},   // violet
        {0.18f, 0.62f, 0.62f},   // teal
        {0.75f, 0.24f, 0.28f},   // crimson
        {0.75f, 0.48f, 0.22f},   // amber
    };
    private static String levelName;
    private static int levelHash;

    /** ModLive.frame (game thread, once per frame, before any ship is queued). */
    static void draw() {
        int q = ModVfx.quality();
        if (q == ModVfx.LOW) return;
        try {
            if (ObjectRegistry.INSTANCE.game.mapMode) return;
            Vector2 cam = ObjectRegistry.INSTANCE.camera.centerPosition;
            if (cam == null) return;
            String n = ObjectRegistry.INSTANCE.game.currentLevel.name;
            if (n != levelName) { levelName = n; levelHash = n == null ? 0 : n.hashCode(); }
            float half = ModView.radius() / ModView.INSIDE;   // smaller half-size
            float hw = half * 2.2f, hh = half * 2.2f;          // generous: covers wide screens on either axis
            int layers = q == ModVfx.HIGH ? 2 : 1;
            for (int L = 0; L < layers; L++) layer(L, cam, hw, hh);
        } catch (Throwable t) {
            // no nebula this frame
        }
    }

    private static void layer(int L, Vector2 cam, float hw, float hh) {
        float f = PARALLAX[L], T = TILE[L], S = T * SIZE;
        // layer space: the camera sits at cam * f; a cloud at N in layer space is drawn at cam + (N - cam * f)
        float lx = cam.x * f, ly = cam.y * f;
        int x0 = (int) Math.floor((lx - hw - S / 2) / T), x1 = (int) Math.floor((lx + hw + S / 2) / T);
        int y0 = (int) Math.floor((ly - hh - S / 2) / T), y1 = (int) Math.floor((ly + hh + S / 2) / T);
        // zoomed far out: keep the 4x4 cells round the camera and fade the layer, instead of dropping it all at once
        int cells = (x1 - x0 + 1) * (y1 - y0 + 1);
        float fade = cells > 16 ? 16f / cells : 1f;
        if (fade < 0.15f) return;
        if (cells > 16) {   // the 4x4 cells nearest the camera, centred
            int cx = Math.round(lx / T) - 2, cy = Math.round(ly / T) - 2;
            x0 = Math.max(x0, cx); x1 = Math.min(x1, cx + 3);
            y0 = Math.max(y0, cy); y1 = Math.min(y1, cy + 3);
        }
        for (int ix = x0; ix <= x1; ix++) {
            for (int iy = y0; iy <= y1; iy++) {
                int h = hash(ix, iy, L);
                if ((h & 7) < 2) continue;                    // about a quarter of the cells stay clear
                float jx = ((h >>> 3) & 255) / 255.0f - 0.5f, jy = ((h >>> 11) & 255) / 255.0f - 0.5f;
                float nx = (ix + 0.5f + jx * 0.5f) * T, ny = (iy + 0.5f + jy * 0.5f) * T;
                float wx = cam.x + (nx - lx), wy = cam.y + (ny - ly);
                if (Math.abs(wx - cam.x) > hw + S / 2 || Math.abs(wy - cam.y) > hh + S / 2) continue;
                float[] c = PALETTE[((h >>> 19) & 1) == 0 ? base() : (base() + 1) % PALETTE.length];
                float rot = ((h >>> 20) & 511) * (360f / 512f);
                float a = fade * ALPHA[L] * (0.7f + 0.3f * (((h >>> 24) & 15) / 15.0f));
                float s = S * (0.85f + 0.3f * (((h >>> 28) & 7) / 7.0f));
                // far layer: diffuse cloud or filaments; near layer: wisps or filaments (Gemini README 2026-12-01)
                String tex = TEX[L == 0 ? ((h >>> 16) & 1) : 2 - ((h >>> 16) & 1) * (((h >>> 17) & 3) == 0 ? 1 : 0)];
                ModFx.spr(tex, wx, wy, s, s, rot, c[0], c[1], c[2], a, true);
            }
        }
    }

    private static int base() {
        return (levelHash & 0x7FFFFFFF) % PALETTE.length;
    }

    private static int hash(int x, int y, int l) {
        int h = levelHash ^ (x * 73856093) ^ (y * 19349663) ^ (l * 83492791);
        h ^= h >>> 13;
        h *= 0x5bd1e995;
        h ^= h >>> 15;
        return h;
    }
}
