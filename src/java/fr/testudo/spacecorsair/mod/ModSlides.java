package fr.testudo.spacecorsair.mod;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.*;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.view.View;
import com.google.gson.*;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.*;

/** v50 loading-screen slides (owner 2026-12-18, codex/onboarding/LOADING-SLIDES.md): the boot and preload pages rotate slides
 *  read from loading/sequence.json in the active content packs. Slides only decorate work already running: they never add
 *  waiting time, and a page change ends them. No valid slide (or no pack) = the built-in boot art exactly as before. */
final class ModSlides {
    static final String SEQUENCE = "loading/sequence.json";
    static final String[] TYPES = {"ship", "scene", "tip"};   // "character" comes later (visual-only portraits)
    static final int MAX_ROWS = 64, MAX_BYTES = 65536, MAX_TITLE = 60, MAX_LORE = 300;
    static final int FADE_MS = 350;
    static final String PREF_FIRST = "slidesFirstDone", PREF_SEEN = "slidesSeen";

    static final class Slide {
        final String id, type, fg, bg, faction, unlock, ship, titleEn, titleEs, loreEn, loreEs;
        final int seconds;
        final boolean first;
        Slide(String id, String type, String fg, String bg, String faction, int seconds, boolean first, String unlock, String ship,
              String titleEn, String titleEs, String loreEn, String loreEs) {
            this.id = id; this.type = type; this.fg = fg; this.bg = bg; this.faction = faction; this.seconds = seconds;
            this.first = first; this.unlock = unlock; this.ship = ship;
            this.titleEn = titleEn; this.titleEs = titleEs; this.loreEn = loreEn; this.loreEs = loreEs;
        }
        String title(boolean es) { return es ? titleEs : titleEn; }
        String lore(boolean es) { return es ? loreEs : loreEn; }
        int tint() { int i = ModScene.index(faction); return i < 0 ? ModLaunchPanel.BLUE : ModScene.TINT[i]; }
        String factionName(boolean es) { int i = ModScene.index(faction); return i < 0 ? "" : (es ? ModScene.ES : ModScene.EN)[i]; }
    }

    /** Pilot facts for the unlock rules: owned hull art keys and their visual stage. Null = no save readable yet. */
    interface Pilot { int stage(String art); }   // -1 = not owned

    // ------------------------------------------------------------------ pure: parsing and validation

    /** A slide art path: lossless WebP in loading/ or a cover/angle render already shipped in covers/. */
    static boolean artPath(String f) {
        return f != null && (f.matches("loading/[a-z0-9_]{1,64}\\.webp") || f.matches("covers/[a-z0-9_]{1,64}\\.webp"));
    }

    static boolean known(String type) {
        for (String t : TYPES) if (t.equals(type)) return true;
        return false;
    }

    static String str(JsonObject o, String k) {
        JsonElement e = o.get(k);
        return e == null || e.isJsonNull() || !e.isJsonPrimitive() ? null : e.getAsString();
    }

    static String lang(JsonObject o, String k, String l) {
        JsonElement e = o.get(k);
        if (e == null || !e.isJsonObject()) return null;
        return str(e.getAsJsonObject(), l);
    }

    /** One row, or null when anything is wrong with it (the other rows still count). files = active pack paths. */
    static Slide row(JsonObject o, Set<String> files) {
        String id = str(o, "id"), type = str(o, "type");
        if (id == null || !id.matches("[a-z0-9_]{1,56}") || !known(type)) return null;
        String faction = str(o, "faction");
        if (faction == null) faction = "";
        if (faction.length() > 0 ? ModScene.index(faction) < 0 : !"tip".equals(type)) return null;   // tips may be neutral
        String fg = str(o, "fg"), bg = str(o, "bg");
        if ("ship".equals(type) && fg == null) return null;          // a 2.5D showcase render
        if ("scene".equals(type) && bg == null) return null;         // a full-bleed launch cover
        for (String f : new String[]{fg, bg}) if (f != null && (!artPath(f) || !files.contains(f))) return null;
        String ten = lang(o, "title", "en"), tes = lang(o, "title", "es"), len = lang(o, "lore", "en"), les = lang(o, "lore", "es");
        if (ten == null || tes == null || len == null || les == null) return null;
        if (ten.length() == 0 || tes.length() == 0 || ten.length() > MAX_TITLE || tes.length() > MAX_TITLE) return null;
        if (len.length() == 0 || les.length() == 0 || len.length() > MAX_LORE || les.length() > MAX_LORE) return null;
        String unlock = str(o, "unlock");
        if (unlock == null) unlock = "always";
        String ship = str(o, "ship");
        if (!"always".equals(unlock) && !"owned".equals(unlock) && !"stage5".equals(unlock)) return null;
        if (!"always".equals(unlock) && (ship == null || !ship.matches("[a-z0-9_]{1,56}"))) return null;
        int seconds = 6;
        JsonElement s = o.get("seconds");
        if (s != null) {
            try { seconds = s.getAsInt(); } catch (RuntimeException bad) { return null; }
            if (seconds < 3 || seconds > 15) return null;
        }
        JsonElement fi = o.get("first");
        boolean first = false;
        if (fi != null) { try { first = fi.getAsBoolean(); } catch (RuntimeException bad) { return null; } }
        return new Slide(id, type, fg, bg, faction, seconds, first, unlock, ship, ten, tes, len, les);
    }

    /** Every valid row in file order (duplicate ids keep the first). Never throws. */
    static List<Slide> parse(String json, Set<String> files) {
        ArrayList<Slide> out = new ArrayList<Slide>();
        if (json == null || json.length() > MAX_BYTES) return out;
        try {
            JsonArray a = new JsonParser().parse(json).getAsJsonObject().get("slides").getAsJsonArray();
            HashSet<String> ids = new HashSet<String>();
            for (int i = 0; i < Math.min(MAX_ROWS, a.size()); i++) {
                try {
                    Slide sl = a.get(i).isJsonObject() ? row(a.get(i).getAsJsonObject(), files) : null;
                    if (sl != null && ids.add(sl.id)) out.add(sl);
                } catch (RuntimeException badRow) { /* skip it */ }
            }
        } catch (RuntimeException badFile) { return new ArrayList<Slide>(); }
        catch (StackOverflowError nested) { return new ArrayList<Slide>(); }
        return out;
    }

    /** Unlock rule. A missing save hides owned/stage5 slides; it never unlocks them. */
    static boolean unlocked(Slide s, Pilot p) {
        if ("always".equals(s.unlock)) return true;
        if (p == null) return false;
        int st;
        try { st = p.stage(s.ship); } catch (RuntimeException e) { return false; }
        return "owned".equals(s.unlock) ? st >= 0 : st >= 5;
    }

    static List<Slide> visible(List<Slide> all, Pilot p) {
        ArrayList<Slide> out = new ArrayList<Slide>();
        for (Slide s : all) if (unlocked(s, p)) out.add(s);
        return out;
    }

    /** Next slide: on the first boot the "first" slides in file order; after that random among the unseen ones, starting over
     *  once all were seen (never the one just shown when another exists). seen is updated. */
    static Slide next(List<Slide> list, boolean firstBoot, Set<String> seen, Slide last, Random rng) {
        if (list.isEmpty()) return null;
        if (firstBoot) for (Slide s : list) if (s.first && !seen.contains(s.id)) { seen.add(s.id); return s; }
        ArrayList<Slide> pool = new ArrayList<Slide>();
        for (Slide s : list) if (!seen.contains(s.id)) pool.add(s);
        if (pool.isEmpty()) {
            for (Slide s : list) seen.remove(s.id);
            for (Slide s : list) if (s != last || list.size() == 1) pool.add(s);
        }
        Slide s = pool.get(rng.nextInt(pool.size()));
        seen.add(s.id);
        return s;
    }

    static Set<String> split(String csv) {
        HashSet<String> out = new HashSet<String>();
        if (csv != null) for (String x : csv.split(",")) if (x.length() > 0) out.add(x);
        return out;
    }

    static String join(Set<String> ids) {
        StringBuilder b = new StringBuilder();
        for (String x : new TreeSet<String>(ids)) { if (b.length() > 0) b.append(','); b.append(x); }
        return b.toString();
    }

    // ------------------------------------------------------------------ device: loading

    static String read(Context c) {
        try {
            InputStream in = ModContent.open(c, SEQUENCE);
            if (in == null) return null;
            try {
                ByteArrayOutputStream out = new ByteArrayOutputStream();
                byte[] buf = new byte[4096];
                for (int n; (n = in.read(buf)) > 0;) {
                    if (out.size() + n > MAX_BYTES) return null;
                    out.write(buf, 0, n);
                }
                return out.toString("UTF-8");
            } finally { in.close(); }
        } catch (Throwable t) { return null; }
    }

    static Set<String> files(Context c) {
        HashSet<String> out = new HashSet<String>();
        for (String folder : new String[]{"loading/", "covers/"})
            for (String n : ModContent.names(c, folder)) out.add(folder + n + ".webp");
        return out;
    }

    /** The pilot as the save shows it, or null before a save is readable (boot). Skips the DEV hull and temporary profiles. */
    static Pilot pilot() {
        if (ModPrologue.active || ModTestMode.profileUncertain) return null;
        try {
            final HashMap<String, Integer> owned = new HashMap<String, Integer>();
            for (fr.testudo.spacecorsair.business.loot.SpaceObjectType t : fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE.game.playerInfo.availShips) {
                ModShips.Hull h = ModShips.hull(t);
                if (h != null && !h.dev) owned.put(h.art, ModV35.stage(ModV35.level(t)));
            }
            return new Pilot() {
                public int stage(String art) { Integer s = owned.get(art); return s == null ? -1 : s; }
            };
        } catch (Throwable unavailable) { return null; }
    }

    /** Worker thread: the slides this pilot may see, empty when there is no valid pack sequence. */
    static List<Slide> load(Context c) {
        try {
            ModContent.ensure(c);
            List<Slide> all = parse(read(c), files(c));
            return all.isEmpty() ? all : visible(all, pilot());
        } catch (Throwable t) { return new ArrayList<Slide>(); }
    }

    // ------------------------------------------------------------------ device: the slide layer

    /** Draws the current slide: art over the left 65% (scene full-bleed under it, ship render over its background) and a dark
     *  panel on the right 35% with the game name, the slide title and one lore line. Status and progress stay in the page's
     *  own text column. Rotates while its page is live; the page change (reset) removes it. */
    private static Set<String> sessionSeen;
    private static boolean sessionFirst;

    static final class Layer extends View {
        final ModLaunchPanel page;
        final int pageId;
        final List<Slide> list;
        final Set<String> seen;
        final boolean firstBoot;
        Set<String> pending;
        final Random rng = new Random();
        final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        final TextPaint text = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        Slide cur, old;
        Bitmap fg, bg, oldFg, oldBg;
        long shownAt, fadeFrom;
        int loading;

        Layer(ModLaunchPanel page, List<Slide> list) {
            super(page.a);
            this.page = page;
            this.pageId = page.page;
            this.list = list;
            synchronized (ModSlides.class) {   // one read per process: boot and preload layers share the first-boot order
                if (sessionSeen == null) {
                    SharedPreferences p = ModEntry.prefs(page.a);
                    sessionFirst = !p.getBoolean(PREF_FIRST, false);
                    sessionSeen = split(p.getString(PREF_SEEN, ""));
                }
            }
            firstBoot = sessionFirst;
            seen = sessionSeen;
            advance();
        }

        boolean live() { return page.live(pageId) && getParent() != null; }

        void advance() {
            final Set<String> after = new HashSet<String>(seen);   // marked seen only once it is actually shown
            final Slide s = next(list, firstBoot, after, cur, rng);
            if (s == null) return;
            pending = after;
            final int request = ++loading;
            final Context app = page.a.getApplicationContext();
            new Thread(new Runnable() {
                public void run() {
                    final Bitmap b = s.bg == null ? null : ModLaunchArt.slot(app, s.bg, 2400);
                    final Bitmap f = s.fg == null ? null : ModLaunchArt.slot(app, s.fg, 1536);
                    page.a.runOnUiThread(new Runnable() {
                        public void run() {
                            if (request != loading || !page.live(pageId)) return;
                            show(s, f, b);
                        }
                    });
                }
            }, "launch-slide").start();
        }

        void show(Slide s, Bitmap f, Bitmap b) {
            if (pending != null) {
                seen.clear();
                seen.addAll(pending);
                pending = null;
                boolean allFirst = true;   // the first-boot order lasts until every "first" slide was shown
                for (Slide x : list) if (x.first && !seen.contains(x.id)) allFirst = false;
                try {
                    ModEntry.prefs(page.a).edit().putBoolean(PREF_FIRST, allFirst || !firstBoot).putString(PREF_SEEN, join(seen)).apply();
                } catch (Throwable t) { /* rotation still works this boot */ }
            }
            old = cur; oldFg = fg; oldBg = bg;
            cur = s; fg = f; bg = b;
            long now = android.os.SystemClock.uptimeMillis();
            fadeFrom = old == null ? 0 : now;
            shownAt = now;
            invalidate();
            if (list.size() > 1) postDelayed(new Runnable() {
                public void run() {
                    if (!live()) return;
                    if (!hasWindowFocus()) { postDelayed(this, 500); return; }   // background time does not use up a slide
                    advance();
                }
            }, s.seconds * 1000L);
        }

        protected void onDraw(Canvas c) {
            if (cur == null) return;
            long now = android.os.SystemClock.uptimeMillis();
            float t = fadeFrom == 0 ? 1f : Math.min(1f, (now - fadeFrom) / (float) FADE_MS);
            if (t < 1f && old != null) drawSlide(c, old, oldFg, oldBg, 255);
            else { oldFg = oldBg = null; old = null; }   // release the previous slide's bitmaps once faded
            drawSlide(c, cur, fg, bg, (int) (255 * t));
            if (t < 1f) postInvalidateDelayed(24);
        }

        void drawSlide(Canvas c, Slide s, Bitmap f, Bitmap b, int alpha) {
            int w = getWidth(), h = getHeight();
            float artW = w * 0.65f, d = page.density;
            paint.setAlpha(alpha);
            if (b != null) {   // centre-crop into the art area
                float sc = Math.max(artW / b.getWidth(), (float) h / b.getHeight());
                float bw = b.getWidth() * sc, bh = b.getHeight() * sc;
                c.save();
                c.clipRect(0, 0, artW, h);
                c.drawBitmap(b, null, new RectF((artW - bw) / 2, (h - bh) / 2, (artW + bw) / 2, (h + bh) / 2), paint);
                c.restore();
            }
            if (f != null) {   // fit the render in the right part of the art area, clear of the status column's fade
                float box = Math.min(artW * 0.62f, h * 0.86f);
                float sc = Math.min(box / f.getWidth(), box / f.getHeight());
                float fw = f.getWidth() * sc, fh = f.getHeight() * sc, cx = artW * 0.64f, cy = h * 0.5f;
                c.drawBitmap(f, null, new RectF(cx - fw / 2, cy - fh / 2, cx + fw / 2, cy + fh / 2), paint);
            }
            // fade under the page's status column (the layer sits above the page shade)
            paint.setShader(new LinearGradient(0, 0, w * 0.55f, 0, 0xe0050b16, 0x00050b16, Shader.TileMode.CLAMP));
            paint.setAlpha(alpha);
            c.drawRect(0, 0, w * 0.55f, h, paint);
            paint.setShader(null);
            // side panel
            paint.setColor(0xf0050b16);
            paint.setAlpha(Math.min(255, alpha * 240 / 255));
            c.drawRect(artW, 0, w, h, paint);
            int tint = s.tint();
            paint.setColor(tint);
            paint.setAlpha(alpha);
            c.drawRect(artW, 0, artW + 2 * d, h, paint);
            boolean es = ModLang.spanish();
            float x = artW + 18 * d, colW = w - x - 16 * d;
            if (colW < 40 * d) return;
            text.setTypeface(Typeface.create("sans-serif-condensed", Typeface.BOLD));
            text.setTextSize(13 * d);
            text.setColor(ModLaunchPanel.GOLD);
            text.setAlpha(alpha);
            float y = Math.max(28 * d, h * 0.16f);
            c.drawText("SPACE CORSAIR", x, y, text);
            y += 30 * d;
            String fac = s.factionName(es);
            if (fac.length() > 0) {
                text.setTypeface(Typeface.create("sans-serif-condensed", Typeface.NORMAL));
                text.setTextSize(12 * d);
                text.setColor(tint);
                text.setAlpha(alpha);
                c.drawText(android.text.TextUtils.ellipsize(fac, text, colW, android.text.TextUtils.TruncateAt.END).toString(), x, y, text);
                y += 8 * d;
            }
            y = para(c, s.title(es), x, y, colW, 22, ModLaunchPanel.WHITE, Typeface.BOLD, alpha) + 10 * d;
            para(c, s.lore(es), x, y, colW, 15, 0xffb3bec9, Typeface.NORMAL, alpha);
        }

        float para(Canvas c, String s, float x, float y, float w, int sp, int color, int style, int alpha) {
            text.setTypeface(Typeface.create("sans-serif-condensed", style));
            text.setTextSize(sp * page.density);
            text.setColor(color);
            text.setAlpha(alpha);
            StaticLayout l = new StaticLayout(s, text, (int) w, Layout.Alignment.ALIGN_NORMAL, 1.1f, 0, false);
            int maxH = (int) (getHeight() - y - 16 * page.density);
            c.save();
            c.translate(x, y);
            c.clipRect(0, 0, w, Math.max(0, maxH));
            l.draw(c);
            c.restore();
            return y + Math.min(l.getHeight(), Math.max(0, maxH));
        }
    }
}
