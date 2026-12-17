package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.graphics.*;
import android.media.MediaPlayer;
import android.view.*;
import android.widget.*;
import java.io.*;

/** Cinematic handoff. Map instructions are radio dialogue only. */
final class ModBriefing extends ModLaunchPanel {
    static final String MESSAGE = "This is an emergency mission. If you can deal with the crimson reaver ship, you'll be set for life, you'll receive millions of credits and be known everywhere in space....it should be a piece of cake.";
    static final String INSTRUCTION = "Go to the sector on your ship's Map and finish the mission quickly then get back";
    static final String PRE = "video/prologue_prelude.mp4", LOSS = "video/genesis_recovery.mp4";
    // Last entry is the exclusive end, shared by video, slideshow and captions.
    private static final int[] PRELUDE_MS = {0,4500,9000,13500};
    private static final int[] RECOVERY_MS = {0,2500,5500,8000,11500,14500,18000,22000};
    final Runnable done;
    final boolean recovery, replay, timeout;
    int shot = -1;
    VideoView video;
    TextView caption;
    File cache;
    boolean playing;
    int elapsed;

    ModBriefing(Activity a, int reason, Runnable done) {
        super(a);
        this.done = done;
        recovery = reason != 0;
        replay = reason == 3;
        timeout = reason == 2;
    }

    void begin() {
        show();
        if (recovery) { movie(); return; }
        reset();
        art("cap_reaver");
        line(tr("EMERGENCY  /  LEVEL ???", "EMERGENCIA  /  NIVEL ???"), 21, GOLD);
        line(tr(MESSAGE, "Esta es una misión de emergencia. Si puedes encargarte de la nave de los Crimson Reavers, tendrás la vida resuelta, recibirás millones de créditos y te conocerán en todo el espacio....debería ser pan comido."), 17, WHITE);
        line(tr(INSTRUCTION, "Ve al sector en el mapa de tu nave, termina la misión rápido y regresa"), 16, BLUE);
        action("begin", tr("Begin", "Comenzar"), true);
    }

    void go(String key) {
        if ("begin".equals(key)) { movie(); return; }
        if ("end".equals(key)) {
            stop();
            if (recovery) { leave(); done.run(); return; }
            warp("fly");
        } else if ("fly".equals(key)) { leave(); done.run(); }
    }

    static int duration(boolean recovery) {
        int[] times = recovery ? RECOVERY_MS : PRELUDE_MS;
        return times[times.length - 1];
    }

    static int scene(boolean recovery, int ms) {
        int[] times = recovery ? RECOVERY_MS : PRELUDE_MS;
        int i = 0;
        while (i + 2 < times.length && ms >= times[i+1]) i++;
        return i;
    }

    void movie() {
        reset();
        root.removeAllViews();
        root.addView(image, new FrameLayout.LayoutParams(-1, -1));
        caption = new TextView(a);
        caption.setTextSize(19); caption.setGravity(Gravity.CENTER);
        caption.setTextColor(WHITE); caption.setBackgroundColor(0xe6050b16);
        caption.setPadding(dp(14), dp(10), dp(14), dp(10));
        root.addView(caption, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
        TextView skip = new TextView(a);
        skip.setGravity(Gravity.CENTER); skip.setTextColor(GOLD); skip.setTextSize(16);
        skip.setBackgroundColor(0xdd050b16); skip.setText(tr("Skip", "Omitir"));
        bind(skip, "end");
        root.addView(skip, new FrameLayout.LayoutParams(dp(108), dp(48), Gravity.TOP | Gravity.RIGHT));
        animate(duration(recovery), "end");
        final int id = page;
        new Thread(new Runnable() {
            public void run() {
                final File f = extract();
                if (f == null) return;
                a.runOnUiThread(new Runnable() {
                    public void run() {
                        if (!live(id) || elapsed > 1500) { f.delete(); return; }
                        cache = f;
                        try { play(f); } catch (RuntimeException e) { stop(); }
                    }
                });
            }
        }, "prologue-media").start();
    }

    File extract() {
        File f = null;
        try {
            InputStream in = ModContent.open(a, recovery ? LOSS : PRE);
            if (in == null) return null;
            try {
                f = File.createTempFile("mission-", ".mp4", a.getCacheDir());
                FileOutputStream out = new FileOutputStream(f);
                try {
                    byte[] buf = new byte[32768];
                    int total = 0;
                    for (int n; (n = in.read(buf)) > 0;) {
                        if ((total += n) > 9000000) throw new IOException();
                        out.write(buf, 0, n);
                    }
                } finally { out.close(); }
            } finally { in.close(); }
            return f;
        } catch (Exception e) { if (f != null) f.delete(); return null; }
    }

    void play(File f) {
        final VideoView v = new VideoView(a);
        video = v;
        root.addView(v, 1, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
        v.setOnErrorListener(new MediaPlayer.OnErrorListener() {
            public boolean onError(MediaPlayer p, int what, int extra) { if (v == video) stop(); return true; }
        });
        v.setOnPreparedListener(new MediaPlayer.OnPreparedListener() {
            public void onPrepared(MediaPlayer p) {
                if (v != video) return;
                v.seekTo(elapsed);
                if (root.hasWindowFocus()) v.start();
                playing = true;
            }
        });
        v.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
            public void onCompletion(MediaPlayer p) { if (v == video) stop(); }
        });
        v.setVideoPath(f.getAbsolutePath());
    }

    public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        if (playing && video != null) {
            if (focus) video.start(); else video.pause();
        }
    }

    void stop() {
        playing = false;
        VideoView v = video; video = null;
        if (v != null) { v.stopPlayback(); root.removeView(v); }
        if (cache != null) { cache.delete(); cache = null; }
    }
    void closePage() { ModPrologue.dismissed(this); stop(); super.closePage(); }

    void frame(int ms, int duration) {
        if (duration == 650) return;
        elapsed = ms;
        if (video != null && !playing && ms >= 1500) stop();
        int i = scene(recovery, ms);
        if (i == shot) return;
        shot = i;
        String[] art = recovery ? new String[]{"cap_reaver","debris_sheet","poi_mining_1","poi_outpost_1","emblem_warden","poi_outpost_3","poi_outpost_2"}
            : new String[]{"poi_outpost_2","emblem_reaver","cap_reaver"};
        if (!recovery && i == 1) {
            caption.setTextColor(0xffff7969);
            ModSound.play("hull_alarm", .7f, 1f, 500);
        } else caption.setTextColor(WHITE);
        art(art[i]);
        String[] lines = recovery ? new String[]{
            timeout ? tr("Reaver reinforcements","Refuerzos Reaver") : tr("Hull breach","Brecha en el casco"),
            tr("The Corsair is lost. Mission failed.","Se perdió la Corsair. Misión fallida."),
            tr("Escape pod · One survivor","Cápsula de escape · Un sobreviviente"),
            tr("Genesis Salvage recovered your pod.","El equipo de rescate de Génesis recuperó tu cápsula."),
            tr("Demoted · Pilot licence revoked","Rango reducido · Licencia de piloto revocada"),
            tr("Savings seized · Bounty unpaid","Ahorros confiscados · Recompensa sin cobrar"),
            replay ? tr("Returning to your save","Volviendo a tu partida") : tr("Genesis · Back to your first ship","Génesis · De vuelta a tu primera nave")
        } : new String[]{tr("SHIP AI  /  Log 07  ·  Distress call detected", "IA DE LA NAVE  /  Registro 07  ·  Señal de auxilio detectada"),
            tr("AMBUSH  /  Radar jammed  ·  Target lock  ·  Incoming fire", "EMBOSCADA  /  Radar bloqueado  ·  Objetivo fijado  ·  Fuego enemigo"),
            tr("Corvette exiting warp  ·  Bloodforge ahead", "Corvette saliendo del salto  ·  Bloodforge al frente")};
        caption.setText(lines[i]);
    }
}
