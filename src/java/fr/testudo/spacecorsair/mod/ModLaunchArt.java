package fr.testudo.spacecorsair.mod;

import android.content.Context;
import android.graphics.*;
import java.io.InputStream;
import fr.testudo.spacecorsair.engine.Vector2;

/** Worker-side decoding for launch art. No GL or live ship mutations. */
final class ModLaunchArt {
    static Bitmap formation(Context c, boolean fresh) {
        Bitmap lead = model(c, fresh || !ModContent.hasAtlas("leviathan_stage5") ? "poi_base_spartan" : "leviathan");
        if (lead == null || !ModContent.hasAtlas("mantis_stage5")) return lead;
        Bitmap escort = model(c, "mantis");
        if (escort == null) return lead;
        try {
            Bitmap out = Bitmap.createBitmap(960,960,Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(out);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
            canvas.drawBitmap(lead,null,new RectF(70,0,890,820),paint);
            canvas.drawBitmap(escort,null,new RectF(0,600,300,900),paint);
            canvas.drawBitmap(escort,null,new RectF(660,600,960,900),paint);
            return out;
        } catch (OutOfMemoryError low) { return lead; }
    }

    static float[] mounts(ModShips.Hull h) {
        // ModFitting's centre-relative coordinates, with the stage-specific ModV38 override.
        Vector2[] pads = ModV38.pads(h, 5);
        float size = h.size;
        int count;
        if (pads != null) count = pads.length;
        else {
            if (h.spec == null || h.spec.canonPos == null) return null;
            pads = h.spec.canonPos;
            count = Math.min(h.spec.canonCount, pads.length);
            size = h.spec.drawableSize;
        }
        if (size <= 0 || count <= 0) return null;
        float[] xy = new float[count * 2];
        for (int i = 0; i < count; i++) {
            if (pads[i] == null) return null;
            xy[2*i] = pads[i].x / size;
            xy[2*i+1] = pads[i].y / size;
        }
        return xy;
    }

    static Bitmap model(Context c, String art) {
        try {
            if (art.equals("corvette_lost")) return lost(c);
            if (art.startsWith("poi_") || art.startsWith("emblem_"))
                return ModArt.decode(c, art, 768);
            boolean flagship = art.startsWith("cap_");
            String faction = flagship ? art.substring(4) : "spartan";
            float[] xy = flagship ? ModCapitalData.mounts(faction) : null;
            if (!flagship) for (ModShips.Hull h : ModShips.HULLS) {
                if (h == null || h.dev || !art.equals(h.art)) continue;
                xy = mounts(h);
                for (int i = 0; i < ModScene.EN.length; i++)
                    if (ModScene.EN[i].equals(h.faction)) faction = ModScene.KEYS[i];
                break;
            }
            Bitmap hull = xy == null ? null : ModArt.decode(c, flagship ? art : art + "_stage5", 640);
            if (hull == null && xy != null && !flagship)
                hull = ModArt.decode(c, art + "_stage5_armoured", 640);
            Bitmap gun = hull == null ? null : ModArt.decode(c, "hw_turret_" + art, 96);
            if (gun == null) return ModArt.decode(c, "emblem_" + faction, 400);
            Bitmap out = hull.copy(Bitmap.Config.ARGB_8888, true);
            Canvas canvas = new Canvas(out);
            Paint p = new Paint(Paint.FILTER_BITMAP_FLAG);
            float w = out.getWidth(), h = out.getHeight();
            float r = w * (flagship ? .045f : .06f);
            for (int i = 0; i < xy.length; i += 2) {
                float x = w * (.5f + xy[i]), y = h * (.5f + xy[i+1]);
                canvas.drawBitmap(gun, null, new RectF(x-r,y-r,x+r,y+r), p);
            }
            return out;
        } catch (RuntimeException e) { return null; }
        catch (OutOfMemoryError low) { return null; }
    }

    // The breaks of the rescue movie (tools/cinematic/render.py CRACK), in parts of the hull image.
    private static final float[][] BREAKS = {
        {0,0, 1,0, 1,.36f, .62f,.40f, .55f,.46f, .44f,.41f, .36f,.47f, 0,.43f},
        {0,.43f, .36f,.47f, .44f,.41f, .55f,.46f, .62f,.40f, 1,.36f, 1,1, .56f,1, .50f,.82f, .45f,.74f, .40f,.60f, .30f,.62f, 0,.55f},
        {0,.55f, .30f,.62f, .40f,.60f, .45f,.74f, .50f,.82f, .56f,1, 0,1}};
    private static final float[][] DRIFT = {{18,-70,9}, {52,40,-8}, {-60,52,12}};   // x, y, degrees

    /** Rescue slide 2: the shipped Corvette in three pieces over a fire glow. */
    private static Bitmap lost(Context c) {
        Bitmap hull = ModArt.decode(c, "orig_player_ship_corvette", 512);
        if (hull == null) return null;
        Bitmap out = Bitmap.createBitmap(768, 768, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        p.setShader(new RadialGradient(384, 384, 360, new int[]{0xffffe6b0, 0xe6ff8a2c, 0x70c83210, 0x00c83210},
            new float[]{0, .28f, .62f, 1}, Shader.TileMode.CLAMP));
        canvas.drawCircle(384, 384, 360, p);
        p.setShader(new BitmapShader(hull, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP));
        float w = hull.getWidth(), h = hull.getHeight();
        for (int i = 0; i < BREAKS.length; i++) {
            float[] xy = BREAKS[i], d = DRIFT[i];
            Path piece = new Path();
            piece.moveTo(xy[0] * w, xy[1] * h);
            for (int k = 2; k < xy.length; k += 2) piece.lineTo(xy[k] * w, xy[k+1] * h);
            piece.close();
            canvas.save();
            canvas.translate(d[0], d[1]);
            canvas.rotate(d[2], 384, 384);
            canvas.translate(128, 128);
            canvas.scale(512 / w, 512 / h);
            canvas.drawPath(piece, p);
            canvas.restore();
        }
        return out;
    }

    static Bitmap slot(Context c, String path, int limit) {
        if (!ModContent.safeName(path)) return null;
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            InputStream in = ModContent.open(c, path);
            if (in == null) return null;
            try { BitmapFactory.decodeStream(in, null, o); } finally { in.close(); }
            int size = Math.max(o.outWidth, o.outHeight);
            if (size <= 0 || size > 8192) return null;
            o.inSampleSize = 1;
            while (size / o.inSampleSize > limit) o.inSampleSize *= 2;
            o.inJustDecodeBounds = false;
            in = ModContent.open(c, path);
            try { return BitmapFactory.decodeStream(in, null, o); } finally { in.close(); }
        } catch (Exception e) { return null; }
        catch (OutOfMemoryError low) { return null; }
    }

    static boolean red(int argb) {
        int r = (argb >> 16) & 255;
        return (argb >>> 24) > 90 && r > 60 && r > ((argb >> 8) & 255) * 1.45f && r > (argb & 255) * 1.45f;
    }

    static Bitmap emblem(Context c) {
        Bitmap src = slot(c, "ui/splash_emblem.webp", 1024);
        boolean baked = src != null;
        if (!baked) src = ModArt.decode(c, "orig_player_ship_corvette", 320);
        if (src == null) return null;
        int w = src.getWidth(), h = src.getHeight();
        int[] pixels = new int[w*h], glow = new int[w*h];
        src.getPixels(pixels, 0, w, 0, 0, w, h);
        for (int i = 0; i < pixels.length; i++) {
            int px = pixels[i];
            if (red(px)) glow[i] = 0xffff3927;
            else if (!baked) pixels[i] = (px & 0xff000000) | (((px >> 8) & 255) > 70 ? 0xc6deef : 0x344b64);
        }
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        out.setPixels(pixels, 0, w, 0, 0, w, h);
        Bitmap mask = Bitmap.createBitmap(glow, w, h, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShadowLayer(w*.045f, 0, 0, 0xffff1500);
        for (int i = 0; i < 4; i++) canvas.drawBitmap(mask, 0, 0, p);
        return out;
    }
}
