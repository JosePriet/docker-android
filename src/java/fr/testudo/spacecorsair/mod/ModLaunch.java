package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.widget.ProgressBar;
import android.widget.TextView;
import java.io.File;

/** The launch UI never writes the pack chain. ModUpdate owns consent, resume and validation. */
final class ModLaunch extends ModLaunchPanel {
    private ModUpdate.Plan plan;
    private TextView progress;
    private ProgressBar packBar, totalBar;
    private boolean required;
    ModLaunch(Activity host) { super(host); }

    void begin() {
        show();
        plan = ModUpdate.last;
        required = plan != null && plan.content.changed && !ModContent.safeMode(a) && ModContent.notice == null;
        if (ModUpdate.downloading()) { transfer(); return; }
        if (ModUpdate.installed()) { apply(); return; }
        if (required) { choice(false); return; }
        splash();
    }

    private TextView skip;
    private int splashTime;
    static final int SPLASH = 2000;
    static boolean skippable(int ms) { return ms >= 1000; }

    void splash() {
        reset();
        root.removeAllViews();
        final int id = page;
        int height = a.getResources().getDisplayMetrics().heightPixels;
        int center = android.view.Gravity.CENTER;
        android.widget.LinearLayout stack = new android.widget.LinearLayout(a);
        stack.setOrientation(android.widget.LinearLayout.VERTICAL);
        stack.setGravity(center);
        root.addView(stack, -1, -1);
        stack.addView(image, -1, height / 2);
        TextView maker = new TextView(a);
        maker.setText("Corsair Enterprise & Co");
        maker.setTextSize(25);
        maker.setTextColor(WHITE);
        maker.setGravity(center);
        stack.addView(maker);
        skip = new TextView(a);
        skip.setText(tr("Skip","Omitir"));
        skip.setGravity(center);
        skip.setTextColor(GOLD);
        skip.setVisibility(android.view.View.INVISIBLE);
        root.addView(skip, new android.widget.FrameLayout.LayoutParams(dp(112), dp(48),
            android.view.Gravity.RIGHT | android.view.Gravity.BOTTOM));
        bind(skip, "skip");
        new Thread(new Runnable() {
            public void run() {
                try {
                    final android.graphics.Bitmap b = ModLaunchArt.emblem(a.getApplicationContext());
                    a.runOnUiThread(new Runnable() {
                        public void run() { if (live(id)) image.setImageBitmap(b); }
                    });
                } catch (OutOfMemoryError low) { /* keep the maker's name */ }
            }
        }, "launch-emblem").start();
        animate(SPLASH, "boot");
    }

    void frame(int ms, int duration) {
        if (duration != SPLASH) return;
        splashTime = ms;
        if (skippable(ms)) skip.setVisibility(android.view.View.VISIBLE);
        image.setAlpha(Math.min(1f, (SPLASH - ms) / 380f) * (.9f + .1f * (float)Math.sin(ms / 120f)));
    }

    static boolean insufficient(long free, long need) { return free >= 0 && free < need; }
    static int percent(long done, long size) {
        return size <= 0 ? 0 : (int)Math.min(100, Math.max(0, 100.0 * done / size));
    }

    void check() {
        reset();
        line("SPACE CORSAIR", 30, GOLD);
        line(tr("Checking for updates…","Buscando actualizaciones…"), 17, BLUE);
        final int id = page;
        final Context app = a.getApplicationContext();
        new Thread(new Runnable() {
            public void run() {
                ModContent.ensure(app);
                final ModUpdate.Plan found = ModUpdate.online(app) ? ModUpdate.fetch(app) : null;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        if (!live(id)) return;
                        if (found == null) {
                            if (required) retry();
                            else preload();
                        } else {
                            plan = found;
                            if (plan.content.changed && !ModContent.safeMode(app) && ModContent.notice == null) {
                                required = true;
                                choice(false);
                            } else preload();
                        }
                    }
                });
            }
        }, "launch-check").start();
        root.postDelayed(new Runnable() {
            public void run() {
                if (live(id) && !required) action("offline", tr("Play offline","Jugar sin conexión"), false);
            }
        }, 4000);
    }

    boolean metered() {
        try {
            ConnectivityManager cm = (ConnectivityManager)a.getSystemService(Context.CONNECTIVITY_SERVICE);
            NetworkInfo network = cm.getActiveNetworkInfo();
            return network == null || network.getType() != ConnectivityManager.TYPE_WIFI
                || (android.os.Build.VERSION.SDK_INT >= 16 && cm.isActiveNetworkMetered());
        } catch (Exception e) { return true; }
    }

    long space() {
        File f = ModContent.dir(a);
        return f == null ? -1 : f.getUsableSpace();
    }

    void choice(boolean failed) {
        reset();
        art("crimson_throne");
        ModUpdate.Packs packs = plan.content;
        line(tr("ART PACKS","PAQUETES GRÁFICOS"), 23, GOLD);
        if (failed) line(ModUpdate.pauseDownload ? tr("Paused","En pausa") :
            tr("Download interrupted. Check your connection and storage.","Descarga interrumpida. Revisa tu conexión y el espacio disponible."), 15, GOLD);
        for (ModUpdate.Pack p : packs.missing) {
            String name = ModLang.spanish() && p.es.length() > 0 ? p.es : p.en;
            line((name.length() == 0 ? p.id : name) + "   " + ModUpdate.mb(p.size), 15, WHITE);
        }
        line(ModUpdate.quote(packs.bytes, packs.space), 16, BLUE);
        long free = space();
        if (free >= 0) line(tr("Available  ","Disponible  ") + ModUpdate.mb(free), 15, WHITE);
        if (insufficient(free, packs.space)) {
            line(tr("Not enough free space.","No hay suficiente espacio libre."), 16, GOLD);
            action("low", tr("Continue without downloading","Continuar sin descargar"), true);
            action("recheck", tr("Check again","Volver a verificar"), false);
        } else {
            line(metered() ? tr("Mobile data charges may apply.","Tu operador podría cobrar por los datos móviles.")
                : tr("Wi-Fi connected","Wi-Fi conectado"), 15, WHITE);
            action("download", failed ? tr("Resume","Reanudar") : tr("Download","Descargar"), true);
        }
    }

    void retry() {
        reset();
        line(tr("Could not verify the download.","No se pudo verificar la descarga."), 18, WHITE);
        action("check", tr("Retry","Reintentar"), true);
    }

    ProgressBar bar() {
        ProgressBar v = new ProgressBar(a, null, android.R.attr.progressBarStyleHorizontal);
        v.setMax(100);
        body.addView(v, -1, dp(12));
        return v;
    }

    void transfer() {
        reset();
        final int id = page;
        line(tr("INSTALLING ART PACKS","INSTALANDO PAQUETES GRÁFICOS"), 21, GOLD);
        progress = line("", 15, WHITE);
        packBar = bar();
        final TextView total = line("", 16, BLUE);
        totalBar = bar();
        final TextView tip = line("", 15, WHITE);
        final TextView pause = action("pause", tr("Pause","Pausar"), false);
        root.post(new Runnable() {
            int tick;
            public void run() {
                if (!live(id)) return;
                if (!ModUpdate.downloading()) {
                    if (ModUpdate.installed()) { apply(); return; }
                    plan = ModUpdate.last;
                    required = true;
                    if (plan == null) retry();
                    else if (plan.content.changed) choice(true);
                    else preload();
                    return;
                }
                if ((tick++ % 36) == 0) {
                    boolean red = tick % 72 == 1;
                    art(red ? "crimson_throne" : "cap_spartan");
                    tip.setText(red ? tr("Reavers steal hull with every hit.","Los Reaver recuperan casco con cada impacto.")
                        : tr("Circle the Aegis to avoid its frontal shield.","Rodea la Aegis para evitar su escudo frontal."));
                }
                pause.setEnabled(ModUpdate.transferring && !ModUpdate.pauseDownload);
                progress.setText(ModUpdate.pauseDownload ? tr("Pausing…","Pausando…") :
                    ModUpdate.currentPack + "  " + ModUpdate.mb(ModUpdate.packDone) + " / " + ModUpdate.mb(ModUpdate.packTotal));
                packBar.setProgress(percent(ModUpdate.packDone, ModUpdate.packTotal));
                total.setText("Total   " + ModUpdate.mb(ModUpdate.allDone) + " / " + ModUpdate.mb(ModUpdate.allTotal));
                totalBar.setProgress(percent(ModUpdate.allDone, ModUpdate.allTotal));
                root.postDelayed(this, 250);
            }
        });
    }

    void go(String key) {
        if ("boot".equals(key) || ("skip".equals(key) && skippable(splashTime))) {
            ((android.view.ViewGroup)image.getParent()).removeView(image);
            image.setAlpha(1f);
            check();
        } else if ("check".equals(key)) check();
        else if ("offline".equals(key) && !required) preload();
        else if ("low".equals(key) && insufficient(space(), plan.content.space)) preload();
        else if ("low".equals(key) || "recheck".equals(key)) choice(false);
        else if ("pause".equals(key)) ModUpdate.pauseTransfer();
        else if ("download".equals(key) && metered() && plan.content.bytes > 0) {
            reset();
            line(tr("Use mobile data? ","¿Usar datos móviles? ") + ModUpdate.mb(plan.content.bytes), 19, WHITE);
            action("confirm", tr("Use data","Usar datos"), true);
            action("recheck", tr("Cancel","Cancelar"), false);
        } else if ("download".equals(key) || "confirm".equals(key)) {
            if (insufficient(space(), plan.content.space)) { choice(false); return; }
            ModUpdate.launchDownload(a, plan);
            transfer();
        } else if ("restart".equals(key)) ModUpdate.restart(a);
    }

    void apply() {
        reset();
        action("restart", tr("Restart to apply","Reiniciar para aplicar"), true);
    }
    void preload() { leave(); ModEntry.finish(); }
}
