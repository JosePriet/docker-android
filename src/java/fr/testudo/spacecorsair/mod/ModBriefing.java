package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.graphics.*;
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
    static final int HANDOVER_MS = 10000;   // longest wait for the fight's first frames after the warp
    final Runnable done;
    final Follow follow = new Follow();
    final boolean recovery, replay, timeout;
    int shot = -1;
    ModMovie video;
    TextView caption;
    boolean playing, away;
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
            // The sector swap and its first frames take a second or two: they run under the warp and the dark page after
            // it. The fight itself stands still until this page is gone (ModPrologue.holding).
            done.run();
            drawGame();
            warp("fly");
        } else if ("fly".equals(key)) {
            if (ModPrologue.entering()) animate(HANDOVER_MS, "fight"); else leave();
        } else if ("fight".equals(key)) leave();
    }

    /** The GL thread draws only while the game's view was told it has window focus, and this dialog holds that focus.
     *  Tell the view alone: touches, keys and Back still end here. */
    private void drawGame() {
        try {
            ViewGroup main = (ViewGroup) a.findViewById(0x7f0a008a);   // Main.layMain
            for (int i = 0; i < main.getChildCount(); i++)
                if (main.getChildAt(i) instanceof fr.testudo.spacecorsair.engine.GLSurfaceView)
                    main.getChildAt(i).onWindowFocusChanged(true);
        } catch (RuntimeException e) { ModFault.log("ModBriefing.drawGame", e); }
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

    /** Page time while a video plays: captions follow its position, and only its completion ends the page.
     *  No Android calls, so VLaunch drives it. */
    static final class Follow {
        static final int STALL_MS = 4000;
        private int top = -1, still;
        /** A video that opens again starts below the last position. */
        void restart() { top = -1; still = 0; }
        /** The page time after dt ms on screen, or -1 once the position has stood still for STALL_MS. */
        int step(int ms, int dt, int position, int end) {
            if (position > top) { top = position; still = 0; }
            else if ((still += dt) >= STALL_MS) return -1;
            return Math.max(ms, Math.min(position, end - 1));
        }
    }

    int step(int ms, int dt) {
        if (!playing) return ms + dt;
        int at = follow.step(ms, dt, video.position(), duration(recovery));
        if (at >= 0) return at;
        stop();   // frozen decoder: the timed slides finish the story from here
        return ms;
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
                        try { play(f); } catch (RuntimeException e) { stop(); f.delete(); }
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
                File[] old = a.getCacheDir().listFiles();   // left by a process that was killed during a movie
                if (old != null) for (File x : old) if (x.getName().startsWith("mission-")) x.delete();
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
        final int id = page;
        video = new ModMovie(a, f, new ModMovie.Events() {
            public void ready() {
                follow.restart();
                playing = true;
                video.play(root.hasWindowFocus());
            }
            public void ended() { if (live(id)) go("end"); }
            public void failed() { stop(); }
        });
        root.addView(video, 1, new FrameLayout.LayoutParams(-1, -1, Gravity.CENTER));
    }

    public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        if (playing) video.play(focus);
        // The game lost its GL surface in the background. Load it again behind the movie, not after it.
        if (focus && away && !recovery) drawGame();
        away = !focus;
    }

    /** Never waits for the media service: the movie lets go of the player and the file on its own thread. */
    void stop() {
        playing = false;
        ModMovie v = video; video = null;
        if (v != null) { v.close(); root.removeView(v); }
    }
    void closePage() { ModPrologue.dismissed(this); stop(); super.closePage(); }

    void frame(int ms, int duration) {
        if (duration == HANDOVER_MS && ModPrologue.onScreen()) { go("fight"); return; }
        if (duration != duration(recovery)) return;   // warp and handover have no captions
        elapsed = ms;
        if (video != null && !playing && ms >= 1500) stop();
        int i = scene(recovery, ms);
        if (i == shot) return;
        shot = i;
        String[] art = recovery ? new String[]{"cap_reaver","corvette_lost","poi_mining_1","poi_outpost_1","emblem_warden","poi_outpost_3","poi_outpost_2"}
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
