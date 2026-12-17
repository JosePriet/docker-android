package fr.testudo.spacecorsair.mod;

import android.content.Context;
import android.graphics.*;
import java.io.InputStream;

/** Worker-side decoding for launch art. No GL or live ship mutations. */
final class ModLaunchArt {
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
