package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.display.Drawable;
import fr.testudo.spacecorsair.display.hud.InfoBar;
import fr.testudo.spacecorsair.display.hud.InfoBarEnnemis;
import fr.testudo.spacecorsair.display.RenderElement;
import fr.testudo.spacecorsair.display.RenderElementType;
import fr.testudo.spacecorsair.display.Texture;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import fr.testudo.spacecorsair.engine.RenderQueue;
import fr.testudo.spacecorsair.engine.Vector2;
import fr.testudo.spacecorsair.textengine.TextSize;
import java.io.DataOutputStream;
import java.lang.reflect.Field;
import static fr.testudo.spacecorsair.mod.ModLan.*;

/** Capture and replay the shared render queue. Session state remains in ModLan. */
final class ModLanRender {
    private ModLanRender() {}

    // ------------------------------------------------------------------ render-list capture (sender side)
    static int size(RenderQueue queue) throws IllegalAccessException { return fQSize.getInt(queue); }

    private static Field fType, fPos, fSpin, fA, fR, fG, fB, fZoom, fBack, fText, fTSize, fPSize, fQSize, fQIdx, fInfo;
    private static boolean reflOk;

    static boolean refl() {
        if (reflOk) return true;
        try {
            Class<?> c = RenderElement.class;
            fType = acc(c, "renderType"); fPos = acc(c, "position"); fSpin = acc(c, "spin");
            fA = acc(c, "a"); fR = acc(c, "r"); fG = acc(c, "g"); fB = acc(c, "b");
            fZoom = acc(c, "zoomInsensitive"); fBack = acc(c, "backgroundMode"); fText = acc(c, "text");
            fTSize = acc(c, "textSize"); fPSize = acc(c, "pointSize"); fInfo = acc(c, "infoBar");
            fQSize = acc(RenderQueue.class, "queueSize"); fQIdx = acc(RenderQueue.class, "waitingQueueIndex");
            reflOk = true;
        } catch (Throwable t) {
            ModFault.log("ModLanRender.refl", t);
            reflOk = false;
        }
        return reflOk;
    }

    static Field acc(Class<?> c, String n) throws NoSuchFieldException {
        Field f = c.getDeclaredField(n);
        f.setAccessible(true);
        return f;
    }

    static int queueSize() {
        try {
            RenderQueue q = ObjectRegistry.INSTANCE.renderQueue;
            return refl() ? fQSize.getInt(q) : -1;
        } catch (Throwable t) {
            ModFault.log("ModLanRender.queueSize", t);
            return -1;
        }
    }

    static int b255(float v) {
        if (!(v > 0)) return 0;
        return v >= 1 ? 255 : (int) (v * 255.0f + 0.5f);
    }

    /**
     * Writes queue entries [from, to) of the waiting queue, minus [skipFrom, skipTo), as records; positions relative to
     * (ox, oy). Returns the number written.
     */
    static int capture(RenderQueue q, int from, int to, int skipFrom, int skipTo, float ox, float oy, DataOutputStream o, int max) throws Exception {
        RenderElement[] arr = q.objectQueue[fQIdx.getInt(q)];
        int n = 0;
        for (int i = from; i < to && n < max; i++) {
            if (i >= skipFrom && i < skipTo) continue;
            if (skipN > 0 && role == HOST && skipped(i)) continue;
            RenderElement re = arr[i];
            if (re == null || re.cameraRelative || fBack.getBoolean(re)) continue;
            Object type = fType.get(re);
            Vector2 p = (Vector2) fPos.get(re);
            if (p == null) continue;
            float a = fA.getFloat(re) * ModHelion.peerAlpha(i), r = fR.getFloat(re), g = fG.getFloat(re), b = fB.getFloat(re);   // v66: my veiled hull as the other player sees it
            boolean zoom = fZoom.getBoolean(re);
            if (type == RenderElementType.SPRITE) {
                Drawable d = re.drawable;
                if (d == null || d == ModFx.EMPTY || d == ModFx.PUMP) continue;
                if (d instanceof ModPoliceData.Tinted) {
                    r *= ModPoliceData.TINT_R; g *= ModPoliceData.TINT_G; b *= ModPoliceData.TINT_B;
                    d = ((ModPoliceData.Tinted) d).base;
                }
                int id = defId(d.myTexture);
                if (id < 0) continue;
                boolean fx = d instanceof ModFx.Sprite;
                if (ModLanSync.on) {
                    ModFx.Sprite s = fx ? (ModFx.Sprite) d : null;
                    // data saver: small glow effects far from the other player are left out (ships, shots and big beams stay)
                    if (fx && ModLanSync.saver && role == HOST && s.additive && s.w < FAR_FX_SIZE && s.h < FAR_FX_SIZE) {
                        InState gs = inState;
                        if (gs != null) { float gx = p.x - gs.x, gy = p.y - gs.y; if (gx * gx + gy * gy > FAR_FX * FAR_FX) { fxDropped++; continue; } }
                    }
                    int fl = fx ? (zoom ? 1 : 0) | (s.additive ? 2 : 0) | (s.flat ? 4 : 0) | (s.repeatT ? 8 : 0) | (s.edgeA != null ? 16 : 0) | ((s.blend & 3) << 5) : (zoom ? 1 : 0);   // v67: blend in bits 5-6
                    if (ModLanSync.sprite(o, fx, id, p.x - ox, p.y - oy, fSpin.getFloat(re), b255(a), b255(r), b255(g), b255(b), fl,
                        fx ? s.w : d.dimensions.x, fx ? s.h : d.dimensions.y, fx ? s.u0 : 0, fx ? s.v0 : 0, fx ? s.u1 : 1, fx ? s.v1 : 1,
                        fx && s.edgeA != null, fx && s.edgeA != null ? s.edgeA[0] : 0, fx && s.edgeA != null ? s.edgeA[1] : 0)) n++;
                    continue;
                }
                o.writeByte(fx ? R_FX : R_SPRITE);
                o.writeShort(id);
                o.writeFloat(p.x - ox); o.writeFloat(p.y - oy); o.writeFloat(fSpin.getFloat(re));
                o.writeByte(b255(a)); o.writeByte(b255(r)); o.writeByte(b255(g)); o.writeByte(b255(b));
                if (fx) {
                    ModFx.Sprite s = (ModFx.Sprite) d;
                    int fl = (zoom ? 1 : 0) | (s.additive ? 2 : 0) | (s.flat ? 4 : 0) | (s.repeatT ? 8 : 0) | (s.edgeA != null ? 16 : 0) | ((s.blend & 3) << 5);   // v67: blend
                    o.writeByte(fl);
                    o.writeFloat(s.w); o.writeFloat(s.h);
                    o.writeFloat(s.u0); o.writeFloat(s.v0); o.writeFloat(s.u1); o.writeFloat(s.v1);
                    if (s.edgeA != null) { o.writeFloat(s.edgeA[0]); o.writeFloat(s.edgeA[1]); }
                } else {
                    o.writeByte(zoom ? 1 : 0);
                    o.writeFloat(d.dimensions.x); o.writeFloat(d.dimensions.y);
                }
                n++;
            } else if (type == RenderElementType.TEXT) {
                String txt = (String) fText.get(re);
                TextSize ts = (TextSize) fTSize.get(re);
                if (txt == null || ts == null || txt.length() > 200) continue;
                if (ModLanSync.on) { if (ModLanSync.text(o, p.x - ox, p.y - oy, b255(a), b255(r), b255(g), b255(b), zoom ? 1 : 0, ts.ordinal(), ModLang.forWire(txt))) n++; continue; }
                o.writeByte(R_TEXT);
                o.writeFloat(p.x - ox); o.writeFloat(p.y - oy);
                o.writeByte(b255(a)); o.writeByte(b255(r)); o.writeByte(b255(g)); o.writeByte(b255(b));
                o.writeByte(zoom ? 1 : 0);
                o.writeByte(ts.ordinal());
                o.writeUTF(ModLang.forWire(txt));   // audit C8
                n++;
            } else if (type == RenderElementType.POINT) {
                if (ModLanSync.on) { if (ModLanSync.point(o, p.x - ox, p.y - oy, b255(a), b255(r), b255(g), b255(b), fPSize.getFloat(re))) n++; continue; }
                o.writeByte(R_POINT);
                o.writeFloat(p.x - ox); o.writeFloat(p.y - oy);
                o.writeByte(b255(a)); o.writeByte(b255(r)); o.writeByte(b255(g)); o.writeByte(b255(b));
                o.writeFloat(fPSize.getFloat(re));
                n++;
            } else if (type == RenderElementType.INFOBAR) {   // v44: enemy life / shield bars
                Object ib = fInfo.get(re);
                if (!(ib instanceof InfoBarEnnemis)) continue;   // HUD bars stay local
                InfoBar bar = (InfoBar) ib;
                if (ModLanSync.on) {
                    int[] c = barCol;
                    c[0] = b255(bar.fillA); c[1] = b255(bar.fillR); c[2] = b255(bar.fillG); c[3] = b255(bar.fillB);
                    c[4] = b255(bar.extA); c[5] = b255(bar.extR); c[6] = b255(bar.extG); c[7] = b255(bar.extB);
                    if (ModLanSync.bar(o, p.x - ox, p.y - oy, bar.centerPosition.x, bar.centerPosition.y, bar.witdh, bar.height, bar.pourcentageValue, c)) n++;
                    continue;
                }
                o.writeByte(R_BAR);
                o.writeFloat(p.x - ox); o.writeFloat(p.y - oy);
                o.writeFloat(bar.centerPosition.x); o.writeFloat(bar.centerPosition.y);
                o.writeFloat(bar.witdh); o.writeFloat(bar.height); o.writeFloat(bar.pourcentageValue);
                o.writeByte(b255(bar.fillA)); o.writeByte(b255(bar.fillR)); o.writeByte(b255(bar.fillG)); o.writeByte(b255(bar.fillB));
                o.writeByte(b255(bar.extA)); o.writeByte(b255(bar.extR)); o.writeByte(b255(bar.extG)); o.writeByte(b255(bar.extB));
                n++;
            }
        }
        return n;
    }

    private static final int[] barCol = new int[8];
    // ------------------------------------------------------------------ replay of received records (receiver side)
    private static final ModFx.Sprite[][] pools = new ModFx.Sprite[3][];
    static int poolFrame;
    private static final Vector2[][] vpools = new Vector2[3][];
    private static final TextSize[] SIZES = TextSize.values();

    /** Queues the records at (ox, oy) + their offsets into the waiting queue. */
    static void replay(Rec[] recs, int n, float ox, float oy) {
        try {
            if (recs == null || !refl()) return;
            RenderQueue q = ObjectRegistry.INSTANCE.renderQueue;
            RenderElement[] arr = q.objectQueue[fQIdx.getInt(q)];
            int size = fQSize.getInt(q);
            int slot = poolFrame % 3;
            if (pools[slot] == null) { pools[slot] = new ModFx.Sprite[MAX_REMOTE]; vpools[slot] = new Vector2[MAX_REMOTE]; }
            ModFx.Sprite[] sp = pools[slot];
            Vector2[] vp = vpools[slot];
            int used = 0;
            int bars = 0;
            for (int i = 0; i < n && size < arr.length - 300 && used < MAX_REMOTE; i++) {
                Rec r = recs[i];
                RenderElement re = arr[size];
                if (re == null) break;
                Vector2 at = vp[used];
                if (at == null) at = vp[used] = new Vector2();
                at.set(ox + r.x, oy + r.y);
                boolean zoom = (r.flags & 1) != 0;
                if (r.kind == R_SPRITE || r.kind == R_FX) {
                    Texture t = texFor(r.id);
                    if (t == null) continue;
                    ModFx.Sprite s = sp[used];
                    if (s == null) s = sp[used] = new ModFx.Sprite();
                    s.myTexture = t;
                    s.w = r.w; s.h = r.h;
                    s.u0 = r.u0; s.v0 = r.v0; s.u1 = r.u1; s.v1 = r.v1;
                    s.additive = (r.flags & 2) != 0;
                    s.flat = (r.flags & 4) != 0;
                    s.blend = (r.flags >> 5) & 3;   // v67 dimension shift: invert / multiply
                    s.repeatT = (r.flags & 8) != 0;
                    if ((r.flags & 16) != 0) {
                        if (s.edgeA == null) s.edgeA = new float[2];
                        s.edgeA[0] = r.e0; s.edgeA[1] = r.e1;
                    } else s.edgeA = null;
                    re.set(s, at, false, r.spin, r.a, r.r, r.g, r.b, zoom, false);
                } else if (r.kind == R_TEXT) {
                    if (r.tsize >= SIZES.length) continue;
                    re.setAsText(at, r.text, false, r.r, r.g, r.b, r.a, SIZES[r.tsize]);
                } else if (r.kind == R_POINT) {
                    re.setAsPoint(at, false, r.r, r.g, r.b, r.a, r.psize);
                } else if (r.kind == R_BAR) {
                    InfoBarEnnemis bar = barFor(slot, bars++, r);
                    if (bar == null) continue;
                    re.set(at, bar);
                } else continue;
                size++;
                used++;
            }
            fQSize.setInt(q, size);
        } catch (Throwable t) {
            ModFault.log("ModLanRender.replay", t);
            // a broken remote frame is skipped
        }
    }

    private static final int MAX_BARS = 96;
    private static final InfoBarEnnemis[][] barPool = new InfoBarEnnemis[3][MAX_BARS];

    /** A pooled enemy bar shaped like the host's (rebuilt only when its size or offset changes). */
    private static InfoBarEnnemis barFor(int slot, int k, Rec r) {
        if (k >= MAX_BARS) return null;
        InfoBarEnnemis b = barPool[slot][k];
        if (b == null || b.witdh != (int) r.w || b.height != (int) r.h || b.centerPosition.x != r.u0 || b.centerPosition.y != r.v0) {
            b = barPool[slot][k] = new InfoBarEnnemis(new Vector2(r.u0, r.v0), (int) r.w, (int) r.h);
        }
        b.fillA = r.a; b.fillR = r.r; b.fillG = r.g; b.fillB = r.b;
        b.extA = r.xa; b.extR = r.xr; b.extG = r.xg; b.extB = r.xb;
        if (b.pourcentageValue != r.psize) b.setValue(r.psize);
        return b;
    }
}
