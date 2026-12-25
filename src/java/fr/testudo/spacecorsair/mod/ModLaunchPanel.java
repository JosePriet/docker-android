package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.app.Dialog;
import android.graphics.*;
import android.os.SystemClock;
import android.view.*;
import android.widget.*;

/** Full-window pages over Main. A generation owns its buttons, artwork and timed callbacks. */
class ModLaunchPanel extends Dialog implements android.app.Application.ActivityLifecycleCallbacks {
    static final int BLUE = 0xff74d6ff, GOLD = 0xffffce69, WHITE = 0xffedf5ff, INK = 0xff050b16;
    final Activity a;
    final FrameLayout root;
    final LinearLayout body;
    final ImageView image;
    final ScrollView scroll;
    final float density;
    int page;
    int artRequest;
    boolean disposed;

    ModLaunchPanel(Activity host) {
        super(host, android.R.style.Theme_Black_NoTitleBar_Fullscreen);
        a = host;
        setOwnerActivity(host);
        setCancelable(false);
        density = a.getResources().getDisplayMetrics().density;
        root = new FrameLayout(a);
        root.setBackgroundColor(INK);
        image = new ImageView(a);
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        scroll = new ScrollView(a);
        body = new LinearLayout(a);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setGravity(Gravity.CENTER_VERTICAL);
        int pad = dp(20);
        body.setPadding(pad, pad, pad, pad);
        scroll.setFillViewport(true);
        scroll.addView(body);
        setContentView(root);
        setOnDismissListener(new android.content.DialogInterface.OnDismissListener() {
            public void onDismiss(android.content.DialogInterface d) { closePage(); }
        });
    }

    static String tr(String en, String es) { return ModLang.spanish() ? es : en; }
    int dp(int n) { return Math.round(n * density); }
    boolean gone() {
        if (a.isFinishing()) return true;
        if (android.os.Build.VERSION.SDK_INT >= 17) try {
            return Boolean.TRUE.equals(Activity.class.getMethod("isDestroyed").invoke(a));
        } catch (Exception ignored) { /* API 16 compile target */ }
        return false;
    }
    public void show() {
        super.show();
        a.getApplication().registerActivityLifecycleCallbacks(this);
    }
    public void onActivityDestroyed(Activity x) { if (x == a) leave(); }
    public void onActivityCreated(Activity x, android.os.Bundle b) {}
    public void onActivityStarted(Activity x) {}
    public void onActivityResumed(Activity x) {}
    public void onActivityPaused(Activity x) {}
    public void onActivityStopped(Activity x) {}
    public void onActivitySaveInstanceState(Activity x, android.os.Bundle b) {}
    boolean live(int id) { return !disposed && id == page && !a.isFinishing() && isShowing(); }
    void closePage() {
        if (disposed) return;
        a.getApplication().unregisterActivityLifecycleCallbacks(this);
        disposed = true; page++; image.setImageDrawable(null);
    }
    void leave() { closePage(); dismiss(); }
    void go(String key) { }
    void reset() {
        page++;
        root.removeAllViews();
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        image.setImageDrawable(null);
        body.removeAllViews();
        scroll.scrollTo(0, 0);
        int w = a.getResources().getDisplayMetrics().widthPixels;
        root.addView(image, new FrameLayout.LayoutParams(w / 2, -1, Gravity.RIGHT));
        root.addView(scroll, new FrameLayout.LayoutParams(w * 55 / 100, -1));
    }

    TextView line(String value, int sp, int color) {
        TextView v = new TextView(a);
        v.setTypeface(Typeface.create("sans-serif-condensed", Typeface.NORMAL));
        v.setTextSize(sp);
        v.setTextColor(color);
        v.setText(value);
        v.setPadding(0, dp(4), 0, dp(4));
        body.addView(v);
        return v;
    }

    TextView action(String key, String text, boolean primary) {
        TextView b = line(text, 17, primary ? INK : WHITE);
        bind(b, key);
        b.setBackgroundColor(primary ? GOLD : 0xeb142b43);
        b.setGravity(Gravity.CENTER);
        b.setMinHeight(dp(48));
        ((LinearLayout.LayoutParams)b.getLayoutParams()).topMargin = dp(7);
        return b;
    }

    void bind(View v, final String key) {
        final int id = page;
        v.setFocusable(true);
        v.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) { if (live(id)) go(key); }
        });
    }

    /** Run only on the visible page. Background time doesn't consume a shot or a splash. */
    void animate(final int duration, final String next) {
        final int id = page;
        root.post(new Runnable() {
            int elapsed;
            long last;
            public void run() {
                if (!live(id)) return;
                long now = SystemClock.uptimeMillis();
                if (!root.hasWindowFocus()) { last = 0; root.postDelayed(this, 150); return; }
                if (last != 0) elapsed = step(elapsed, (int) Math.min(150L, now - last));
                last = now;
                if (elapsed >= duration) { go(next); return; }
                frame(elapsed, duration);
                if (live(id)) root.postDelayed(this, 32);
            }
        });
    }
    /** The page time after dt ms on screen. */
    int step(int ms, int dt) { return ms + dt; }
    void frame(int ms, int duration) { }
    void art(final String name) {
        final int id = page;
        final int request = ++artRequest;
        new Thread(new Runnable() {
            public void run() {
                final Bitmap b = ModLaunchArt.model(a.getApplicationContext(), name);
                a.runOnUiThread(new Runnable() {
                    public void run() { if (request == artRequest && live(id)) image.setImageBitmap(b); }
                });
            }
        }, "launch-art").start();
    }

    void warp(String next) {
        reset();
        final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        root.addView(new View(a) {
            protected void onDraw(Canvas c) {
                float t = Math.min(1f, (SystemClock.uptimeMillis() - start) / 650f);
                c.translate(getWidth() / 2f, getHeight() / 2f);
                p.setStrokeWidth(dp(2));
                for (int i = 0; i < 84; i++) {
                    float r = getWidth() * (.04f + (i % 13) * .015f + t*t*.48f);
                    p.setColor(i % 7 == 0 ? GOLD : BLUE);
                    p.setAlpha((int)(220 * (1 - t)));
                    c.drawLine(r, 0, r + getWidth() * (.02f + t * .3f), 0, p);
                    c.rotate(137.5f);
                }
                if (t < 1) postInvalidateDelayed(24);
            }
            final long start = SystemClock.uptimeMillis();
        });
        animate(650, next);
    }
}
