package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.graphics.*;
import android.view.View;
import java.io.File;

/** The launch UI never writes the pack chain. ModUpdate owns consent, resume and validation. */
final class ModLaunch extends ModLaunchPanel {
    private ModUpdate.Plan plan;
    private TextView progress;
    private ProgressBar packBar, totalBar;
    private boolean required;
    static final int OFFLINE_MS = 6000;
    private Bitmap cover;
    private boolean manual, panoramic, picker, onTitle, coop, noticeOpen;
    private ModCovers catalog;
    private int preview;
    private Bitmap previewArt;
    private boolean previewWide;
    private ModCovers.Item current;
    ModLaunch(Activity host) { super(host); }

    void begin() {
        show();
        ModActivation.track(this);
        if (!ModUpdate.installed() && ModActivation.returned(a)) { preload(); return; }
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

    void backdrop(final ModScene scene) {
        reset();
        root.addView(new View(a) {
            protected void onDraw(Canvas c) {
                int w = getWidth(), h = getHeight();
                Paint p = new Paint();
                p.setShader(new RadialGradient(w*.78f,h*.5f,w*.53f,
                    (scene.tint() & 0xffffff) | 0x59000000, INK, Shader.TileMode.CLAMP));
                c.drawPaint(p);
                p.setShader(null);
                p.setColor(0x90e0efff);
                java.util.Random stars = new java.util.Random(96);
                for (int i = 0; i < 164; i++)
                    c.drawCircle(stars.nextFloat()*w, stars.nextFloat()*h, density*(.24f + stars.nextFloat()*.55f), p);
            }
        }, 0, new android.widget.FrameLayout.LayoutParams(-1,-1));
        View shade = new View(a);
        shade.setBackgroundDrawable(new android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.LEFT_RIGHT,
            new int[]{0xf5050b16,0xc0050b16,0x00050b16}));
        root.addView(shade, 2, new android.widget.FrameLayout.LayoutParams(-1,-1));
    }

    void picture(Bitmap b, boolean wide) {
        if (wide) {
            image.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
            image.setLayoutParams(new android.widget.FrameLayout.LayoutParams(-1,-1));
        }
        image.setImageBitmap(b);
    }

    private TextView caption, captionLore;

    ProgressBar status(ModScene scene, boolean running) {
        caption = line(scene.label(), 15, 0xffb3bec9);
        captionLore = line(tr(scene.en,scene.es), 16, 0xff9ba9bd);
        progress = line("", 15, scene.tint());
        ProgressBar v = bar();
        v.setIndeterminate(running);
        android.graphics.drawable.Drawable d = running ? v.getIndeterminateDrawable() : v.getProgressDrawable();
        if (d != null) d.mutate().setColorFilter(scene.tint(), PorterDuff.Mode.SRC_IN);
        return v;
    }

    /** v50 loading slides: once the pack sequence is read (worker), the slide layer replaces the page's single art and its
     *  caption; status and progress stay. No valid slide = nothing changes. Ends with the page (reset removes it). */
    void slides() {
        final int id = page;
        final Context app = a.getApplicationContext();
        new Thread(new Runnable() {
            public void run() {
                final java.util.List<ModSlides.Slide> list = ModSlides.load(app);
                if (list.isEmpty()) return;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        if (!live(id)) return;
                        try {
                            int at = root.indexOfChild(scroll);   // above the backdrop shade, under the status column
                            root.addView(new ModSlides.Layer(ModLaunch.this, list), at < 0 ? root.getChildCount() : at,
                                new android.widget.FrameLayout.LayoutParams(-1, -1));
                            image.setVisibility(View.INVISIBLE);
                            if (caption != null) caption.setVisibility(View.GONE);
                            if (captionLore != null) captionLore.setVisibility(View.GONE);
                        } catch (RuntimeException e) { ModFault.log("ModLaunch.slides", e); }
                    }
                });
            }
        }, "launch-slides").start();
    }

    void check() {
        final ModScene scene = ModScene.ALL[0];
        backdrop(scene);
        status(scene, true);
        progress.setText(tr("Checking for updates…","Buscando actualizaciones…"));
        slides();
        final int id = page;
        final Context app = a.getApplicationContext();
        new Thread(new Runnable() {
            public void run() {
                Bitmap b = ModLaunchArt.slot(app, scene.file(), 2400);
                final boolean wide = b != null;
                final Bitmap art = wide ? b : ModLaunchArt.model(app, scene.art);
                a.runOnUiThread(new Runnable() {
                    public void run() { if (live(id)) picture(art, wide); }
                });
            }
        }, "launch-scene").start();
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
                            if (plan.game && !offered) { offered = true; offer(); }
                            else proceed();
                        }
                    }
                });
            }
        }, "launch-check").start();
        root.postDelayed(new Runnable() {
            public void run() {
                if (live(id) && !required) action("offline", tr("Play offline","Jugar sin conexión"), false);
            }
        }, OFFLINE_MS);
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

    /** A newer game version is offered once per start, before its packs (v49 did this with a dialog). Never mandatory. */
    private static boolean offered;
    void offer() {
        reset();
        art("cap_spartan");
        line(tr("NEW GAME VERSION","NUEVA VERSIÓN DEL JUEGO") + "   " + plan.manifest.apkVersion, 23, GOLD);
        line(ModUpdate.quote(plan.bytes, plan.space), 16, BLUE);
        if (!plan.afterInstall.missing.isEmpty()) {
            line(tr("Art packs after the update","Paquetes gráficos después de actualizar"), 15, WHITE);
            line(ModUpdate.quote(plan.afterInstall.bytes, plan.afterInstall.space), 15, BLUE);
        }
        if (metered()) line(tr("Mobile data charges may apply.","Tu operador podría cobrar por los datos móviles."), 15, WHITE);
        action("game", tr("Update the game","Actualizar el juego"), true);
        action("later", tr("Later","Más tarde"), false);
    }

    void proceed() {
        if (plan.content.changed && !ModContent.safeMode(a) && ModContent.notice == null) {
            required = true;
            choice(false);
        } else preload();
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
        else if ("game".equals(key) || "confirmGame".equals(key)) {
            if (ModUpdate.working()) { ModUpdate.show(a); return; }
            if (ModUpdate.last != null && ModUpdate.last != plan) {   // a failed try re-planned: show the new size first
                plan = ModUpdate.last;
                if (plan.game) offer(); else proceed();
            } else if ("game".equals(key) && metered() && plan.bytes > 0) {
                reset();
                line(tr("Use mobile data? ","¿Usar datos móviles? ") + ModUpdate.mb(plan.bytes), 19, WHITE);
                action("confirmGame", tr("Use data","Usar datos"), true);
                action("offer", tr("Cancel","Cancelar"), false);
            } else { if ("confirmGame".equals(key)) offer(); ModUpdate.launchGame(a, plan); }
        }
        else if ("offer".equals(key)) offer();
        else if ("later".equals(key)) {
            if (ModUpdate.working()) ModUpdate.show(a);   // the installer download still runs
            else { if (ModUpdate.last != null) plan = ModUpdate.last; proceed(); }
        }
        else if ("download".equals(key) && metered() && plan.content.bytes > 0) {
            reset();
            line(tr("Use mobile data? ","¿Usar datos móviles? ") + ModUpdate.mb(plan.content.bytes), 19, WHITE);
            action("confirm", tr("Use data","Usar datos"), true);
            action("recheck", tr("Cancel","Cancelar"), false);
        } else if ("download".equals(key) || "confirm".equals(key)) {
            if (insufficient(space(), plan.content.space)) { choice(false); return; }
            ModUpdate.launchDownload(a, plan);
            transfer();
        } else if ("activate".equals(key)) {
            activationPage = page;
            ModActivation.activate(this);
        } else if ("retryActivation".equals(key)) apply();
        else if ("keepPlaying".equals(key)) { ModActivation.pending = false; leave(); }
        else if ("covers".equals(key)) browse(0);
        else if ("prev".equals(key)) browse(preview - 1);
        else if ("next".equals(key)) browse(preview + 1);
        else if ("title".equals(key)) title();
        else if ("use".equals(key) && previewArt != null) {
            current = catalog.items.get(preview);
            ModEntry.prefs(a).edit().putString(ModCovers.key(), current.id).apply();
            cover = previewArt; panoramic = previewWide;
            title();
        } else if ("settings".equals(key) || "credits".equals(key)) {
            String target = "settings".equals(key) ? "SettingsActivity_" : "CreditsActivity_";
            try {
                a.startActivity(new android.content.Intent().setClassName(a, "fr.testudo.spacecorsair.activity." + target));
            } catch (RuntimeException unavailable) {
                line(tr("Unavailable on this device","No disponible en este dispositivo"), 14, GOLD);
            }
        } else if ("updates".equals(key)) ModUpdate.show(a);
        else if ("start".equals(key) || "coop".equals(key)) {
            if (ModUpdate.working() && !ModUpdate.downloading()) { ModUpdate.show(a); return; }
            if (ModUpdate.installed()) { apply(); return; }
            if (ModUpdate.downloading()) { transfer(); return; }
            coop = "coop".equals(key);
            if (coop && !canJoin()) { title(); return; }
            if (ModNotice.muted(a) || ModLan.connected) enter();
            else notices(false);
        } else if ("notices".equals(key)) notices(true);
        else if ("mute".equals(key)) { ModNotice.mute(a); closeBoard(); }
        else if ("enter".equals(key)) closeBoard();
        else if ("flight".equals(key)) {
            leave();
            ModEntry.finish();
            if (coop && canJoin()) ModLan.showMenu(a);
        }
    }

    void enter() {
        if (ModPrologue.waiting()) { leave(); ModEntry.finish(); }
        else warp("flight");
    }

    void closeBoard() {
        if (manual || ModUpdate.installed() || ModUpdate.downloading()) title();
        else enter();
    }

    void notices(boolean fromMenu) {
        manual = fromMenu;
        reset();
        noticeOpen = true;
        final int id = page;
        art("poi_outpost_1");
        line(tr("NOTICE BOARD","TABLÓN DE AVISOS") + "  /  " + ModUpdate.myBuild(a), 21, GOLD);
        line(tr("Watch the Bloodforge's prow. Its ram now gives you time to dodge.",
            "Vigila la proa de la Bloodforge. Ahora tienes tiempo para esquivar su embestida."), 16, WHITE);
        final TextView local = line(tr("Checking local signals…","Buscando señales locales…"), 15, BLUE);
        line(tr("Check the mission board for local bounties.",
            "Consulta las recompensas locales en el tablón de misiones."), 15, WHITE);
        action("enter", manual ? tr("Back","Volver") : tr("Continue","Continuar"), true);
        action("mute", tr("Don't show today","No mostrar hoy"), false);
        scroll.setTranslationX(-dp(42));
        scroll.animate().translationX(0).setDuration(180);
        final ModNotice note = ModNotice.request();
        root.post(new Runnable() {
            int attempts;
            public void run() {
                if (!live(id)) return;
                if (note.text != null) local.setText(note.text);
                else if (++attempts < 12) root.postDelayed(this, 80);
                else local.setText(tr("Local feed unavailable.","Boletín local no disponible."));
            }
        });
    }

    boolean activating;
    int activationPage = -1;
    public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused && activating && activationPage == page) {
            final int id = page;
            root.post(new Runnable() {
                public void run() { if (live(id)) ModActivation.activate(ModLaunch.this); }
            });
        }
    }
    void failedActivation() {
        activating = false;
        activationPage = -1;
        reset();
        line(tr("Could not load the new content.","No se pudo cargar el contenido nuevo."),16,WHITE);
        action("retryActivation",tr("Retry","Reintentar"),true);
        // In flight the new content can wait for the next start. At launch there is no game to go back to yet.
        if (!ModEntry.hold) action("keepPlaying",tr("Keep playing","Seguir jugando"),false);
    }
    void apply() {
        activationPage = -1;
        activating = true;
        ModScene scene = ModScene.ALL[1];
        backdrop(scene);
        art(scene.art);
        status(scene,true);
        progress.setText(tr("Loading installed content…","Cargando el contenido instalado…"));
        animate(500,"activate");
    }
    void preload() {
        final ModScene scene = ModScene.ALL[1];
        backdrop(scene);
        final int id = page;
        final ProgressBar bar = status(scene, false);
        final Context app = a.getApplicationContext();
        final String[] labels = {tr("Preparing cover","Preparando portada"),tr("Loading instruments","Cargando instrumentos"),
            tr("Checking weapons","Revisando armas"),tr("Scanning sector","Explorando sector")};
        progress.setText(labels[0]);
        slides();
        scroll.setVisibility(View.INVISIBLE);
        root.postDelayed(new Runnable() {
            public void run() { if (live(id)) scroll.setVisibility(View.VISIBLE); }
        }, 200);
        new Thread(new Runnable() {
            public void run() {
                final ModCovers list = ModCovers.load(app);
                final ModCovers.Item item = list.selected(app);
                ModCovers.Item loading = list.loading(scene);
                final Bitmap background = loading == null ? null : render(loading);
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        if (!live(id)) return;
                        if (background != null) picture(background,true);
                        else art(scene.art);
                    }
                });
                Bitmap b = item == loading ? background : item == null ? null : render(item);
                final boolean wide = b != null && item.wide;
                final ModCovers.Item chosen = b == null ? null : item;
                final Bitmap art = b != null ? b : ModLaunchArt.formation(app, ModPrologue.waiting());
                for (int step = 1; step <= 4; step++) {
                    boolean ready = step == 1 && art != null;
                    try {
                        if (step == 2) {
                            ready = ModArt.warmPair("map_border", "emblem_spartan");
                        } else if (step == 3) {
                            ModShips.Hull h = ModShips.hull(ModV35.currentShip());
                            if (h != null) ready = ModArt.warmPair(h.art, h.hwTurret);
                        } else if (step == 4) {
                            ready = ModArt.warmPair("cap_reaver", "hw_turret_cap_reaver");
                        }
                    } catch (RuntimeException ignored) { /* lazy GL registration can still be pending */ }
                    final int done = step;
                    final boolean warmed = ready;
                    a.runOnUiThread(new Runnable() {
                        public void run() {
                            if (!live(id)) return;
                            if (done == 1) {
                                catalog = list; current = chosen; cover = art; panoramic = wide;
                            }
                            if (warmed) bar.incrementProgressBy(25);
                            if (done < 4) progress.setText(labels[done]);
                            else title();
                        }
                    });
                }
            }
        }, "launch-preload").start();
    }

    void reset() {
        picker = onTitle = noticeOpen = false;
        image.animate().cancel();
        image.setAlpha(1f);
        image.setVisibility(View.VISIBLE);
        caption = captionLore = null;
        previewArt = null;
        scroll.setVisibility(View.VISIBLE);
        super.reset();
    }

    boolean canJoin() {
        return !ModPrologue.waiting() && !ModPrologue.active && !ModTestMode.profileUncertain
            && ModV35.currentShip() != null && !ModUpdate.installed();
    }

    void pair(TextView left, TextView right) {
        body.removeView(left); body.removeView(right);
        android.widget.LinearLayout row = new android.widget.LinearLayout(a);
        body.addView(row, -1, -2);
        for (TextView v : new TextView[]{left,right}) {
            android.widget.LinearLayout.LayoutParams p = new android.widget.LinearLayout.LayoutParams(0,-2,1);
            p.setMargins(dp(2),dp(4),dp(2),0);
            row.addView(v,p);
        }
    }

    void title() {
        ModScene scene = current == null ? ModScene.ALL[1] : current.scene;
        backdrop(scene);
        onTitle = true;
        picture(cover, panoramic);
        line("SPACE CORSAIR", 30, WHITE);
        if (current != null) {
            line(scene.label(), 15, scene.tint());
            line(tr(scene.en,scene.es), 14, 0xffb5c5db);
        }
        if (ModPrologue.restoreFailed) line(tr("Your save could not be restored and nothing is being saved. Free some storage and restart the game.",
            "No se pudo restaurar tu partida y no se está guardando nada. Libera espacio y reinicia el juego."), 14, GOLD);
        if (ModContent.notice != null) line(ModLang.tr(ModContent.notice), 14, GOLD);   // a failed pack was turned off
        String route = ModPrologue.waiting() ? tr("New game","Nueva partida") : tr("Continue","Continuar");
        if (!ModPrologue.waiting()) try {
            fr.testudo.spacecorsair.engine.ObjectRegistry reg = fr.testudo.spacecorsair.engine.ObjectRegistry.INSTANCE;
            ModShips.Hull h = ModShips.hull(ModV35.currentShip());
            String sector = ModSector.sectorName(reg.game.currentLevel.id);
            line(sector + tr("  ·  Level ","  ·  Nivel ") + reg.game.playerInfo.level
                + (h == null ? "" : "  ·  " + h.name), 14, BLUE);
        } catch (RuntimeException loading) { /* a missing summary never offers a reset */ }
        action("start", tr("START","INICIAR") + "   /   " + route, true);
        TextView lobby = action("coop", tr("Co-op","Cooperativo"), false);
        lobby.setEnabled(canJoin());
        if (!lobby.isEnabled()) { lobby.setAlpha(.65f); lobby.setText(tr("Co-op after prologue","Cooperativo tras el prólogo")); }
        pair(lobby,action("covers", tr("Change cover","Cambiar portada"), false));
        pair(action("settings", tr("Settings","Ajustes"),false), action("updates",tr("Updates","Actualizaciones"),false));
        pair(action("notices",tr("Notices","Avisos"),false), action("credits",tr("Credits","Créditos"),false));
    }

    Bitmap render(ModCovers.Item item) {
        Context app = a.getApplicationContext();
        return item.file == null ? ModLaunchArt.model(app,item.scene.art)
            : ModLaunchArt.slot(app,item.file,item.wide ? 2400 : 1536);
    }

    void browse(int target) {
        int count = catalog.items.size();
        if (count == 0) {
            reset();
            picker = true;
            art("emblem_spartan");
            line(tr("No covers installed for your ships yet.","Aún no hay portadas instaladas para tus naves."),17,WHITE);
            action("title",tr("Back","Volver"),true);
            return;
        }
        preview = (target + count) % count;
        final ModCovers.Item item = catalog.items.get(preview);
        ModScene scene = item.scene;
        backdrop(scene);
        picker = true;
        final int id = page;
        line(scene.label(),18,scene.tint());
        line(tr(scene.en,scene.es),15,WHITE);
        line((preview+1)+" / "+count+"   ·   "+ (item.wide ? "3D" : item.file == null ? "2D" : "2.5D"),15,BLUE);
        pair(action("prev",tr("Previous","Anterior"),false),action("next",tr("Next","Siguiente"),false));
        final TextView use = action("use", item == current ? tr("In use","En uso") : tr("Use cover","Usar portada"),true);
        use.setEnabled(false);
        action("title",tr("Back","Volver"),false);
        root.postDelayed(new Runnable() {
            public void run() {
                if (!live(id)) return;
                new Thread(new Runnable() {
                    public void run() {
                        final Bitmap b = render(item);
                        a.runOnUiThread(new Runnable() {
                            public void run() {
                                if (!live(id)) return;
                                previewArt = b; previewWide = item.wide;
                                if (b == null) { use.setText(tr("Unavailable","No disponible")); return; }
                                picture(b,item.wide);
                                image.setAlpha(0f);
                                image.animate().alpha(1f).setDuration(200);
                                use.setEnabled(item != current);
                            }
                        });
                    }
                }, "launch-preview").start();
            }
        }, 90);
    }

    public void onBackPressed() {
        if (picker || noticeOpen) { coop = false; title(); }
        else if (onTitle) a.moveTaskToBack(true);
        else if (ModUpdate.transferring) ModUpdate.pauseTransfer();
    }
}
