package fr.testudo.spacecorsair.mod;

import android.app.Activity;
import android.content.Context;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.SoundPool;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * Capital-ship sounds from assets/modsfx (Kenney CC0 sounds layered with synthesized low end, see src/gensfx.py).
 * Same rules as the game's SoundManager: muted when sound effects are off, scaled by the media volume.
 * v36: every sound effect (stock SoundManager and these) is also scaled by the settings' sound-effects bar (sfx).
 */
public final class ModSound {
    private ModSound() {}

    public static final String[] NAMES = {"wpn_rail", "wpn_auto", "wpn_arty", "wpn_blast", "wpn_disint", "wpn_arc", "gun_medium", "gun_heavy", "titan_leviathan", "titan_throne", "titan_dev", "doom_charge", "doom_lance", "doom_nova", "warp_in", "titan_missile",
        "titan_blast", "bay_launch", "repair", "hull_breach", "engine_rumble",
        "combat_start", "all_clear", "disengage", "hull_alarm", "shield_down", "flagship_horn", "mission_ok", "mission_fail", "rank_up", "comms_click",
        "lev_doom_charge", "lev_doom_fire", "lev_doom_over",
        "elite_siren"};   // v62: ELITE PURSUIT two-tone siren sting (src/gensfx5.py)   // v38: Spartan Leviathan doomsday (synth plan C, split at 5.4 s and 10.0 s)

    private static volatile SoundPool pool;   // published only after ids are filled (init runs on the GL thread)
    private static boolean initDone;
    private static Context ctx;
    private static final Map<String, Integer> ids = new HashMap<String, Integer>();
    // last play time per sound, one slot each (no Long boxing per shot)
    private static final Map<String, long[]> last = new HashMap<String, long[]>();
    private static AudioManager audio;
    private static float volCache;
    private static long volAt;
    private static final String PREFS = "corsair_audio";
    static final float SFX_DEFAULT = 0.7f, MUSIC_DEFAULT = 1.0f;
    private static float sfx = SFX_DEFAULT;          // sound-effects bar, 0..1 (default 1 = stock loudness)
    private static boolean sfxLoaded;

    /** From ModArt.load (game start / GL context creation). Loads once. */
    public static synchronized void init(Context c) {
        if (pool != null || initDone || c == null) return;
        SoundPool sp = null;
        try {
            Context app = c.getApplicationContext();
            ctx = app != null ? app : c;
            loadSfx(ctx);
            sp = new SoundPool(8, AudioManager.STREAM_MUSIC, 0);
            File dir = new File(ctx.getCacheDir(), "modsfx");
            dir.mkdirs();
            for (String n : NAMES) {
              // review P2 (audio): one missing or broken cue is skipped on its own; the other sounds still load
              try {
                File f = new File(dir, n + ".ogg");
                File pf = new File(dir, n + "_pack.ogg");
                InputStream pk = ModContent.open(ctx, "modsfx/" + n + ".ogg");   // v45 updates: a pack's sound wins
                int id = 0;
                if (pk != null) {
                    try { copyStream(pk, pf); f = pf; }
                    catch (Throwable t) { pf.delete(); pk = null; ModDev.ev("content", "pack sound " + n + " not copied: " + t); }   // built-in sound below
                }
                if (pk == null) {
                    pf.delete();   // phase 2: no pack copy left behind once its pack is gone
                    // phase 2 storage: the APK stores .ogg uncompressed, so SoundPool reads it in place (no cache copy)
                    try { android.content.res.AssetFileDescriptor fd = ctx.getAssets().openFd("modsfx/" + n + ".ogg"); try { id = sp.load(fd, 1); } finally { fd.close(); } } catch (Throwable t) { id = 0; }
                    if (id > 0) f.delete(); else copy(ctx, "modsfx/" + n + ".ogg", f);
                }
                if (id <= 0) id = sp.load(f.getAbsolutePath(), 1);
                if (id > 0) {
                    ids.put(n, id);
                    last.put(n, new long[1]);
                } else ModDev.ev("sfx", "sound " + n + " not loaded");
              } catch (Throwable t) {
                ModDev.ev("sfx", "sound " + n + " skipped: " + t);
              }
            }
            initDone = true;
            pool = sp;
        } catch (Throwable t) {
            // no mod sounds; a partly loaded pool is released (it would otherwise be re-created on every GL context)
            ids.clear();
            last.clear();
            try { if (sp != null) sp.release(); } catch (Throwable e) { /* ignore */ }
            pool = null;
        }
    }

    /** v45 updates: pack sounds are always rewritten (a same-size replacement must not keep the old file). */
    private static void copyStream(InputStream in, File to) throws Exception {
        try {
            OutputStream out = new FileOutputStream(to);
            try {
                byte[] b = new byte[16384];
                for (int n; (n = in.read(b)) > 0; ) out.write(b, 0, n);
            } finally { out.close(); }
        } finally { in.close(); }
    }

    private static void copy(Context c, String asset, File to) throws Exception {
        InputStream in = c.getAssets().open(asset);
        try {
            long size = in.available();
            if (to.exists() && to.length() == size && size > 0) return;
            OutputStream out = new FileOutputStream(to);
            try {
                byte[] b = new byte[16384];
                int n;
                while ((n = in.read(b)) > 0) out.write(b, 0, n);
            } finally {
                out.close();
            }
        } finally {
            in.close();
        }
    }

    private static float volume() {
        try {
            if (!ObjectRegistry.INSTANCE.config.soundFxEnabled) return 0;
            // two binder calls per shot before: the media volume is re-read at most every 300 ms
            long now = System.currentTimeMillis();
            if (volAt != 0 && now - volAt < 300 && now >= volAt) return volCache;
            AudioManager am = audio;
            if (am == null) audio = am = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
            float v = am.getStreamVolume(AudioManager.STREAM_MUSIC) / (float) am.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
            volCache = v;
            volAt = now;
            return v;
        } catch (Throwable t) {
            return 0;
        }
    }

    /**
     * SoundPool priority (review P2 audio). With all 8 streams busy, SoundPool stops the lowest-priority stream for a
     * new sound, and drops the new sound if every playing stream outranks it. Danger cues outrank weapons; the engine
     * rumble loop plays at 0, so it always goes first.
     */
    static int priority(String name) {
        if ("hull_alarm".equals(name) || "elite_siren".equals(name)) return 3;
        if ("shield_down".equals(name) || "hull_breach".equals(name) || "warp_in".equals(name) || "flagship_horn".equals(name)
            || "doom_charge".equals(name) || "lev_doom_charge".equals(name) || "mission_fail".equals(name)) return 2;
        return 1;
    }

    /** Plays a sound; minGapMs throttles repeats of the same sound. Returns the stream id, -1 if throttled, 0 if unavailable. */
    public static int play(String name, float gain, float rate, long minGapMs) {
        try {
            if (pool == null) return 0;
            Integer id = ids.get(name);
            if (id == null) return 0;
            long now = System.currentTimeMillis();
            long[] l = last.get(name);
            if (l != null) {
                if (l[0] != 0 && now - l[0] < minGapMs) return -1;   // throttled: the sound is still ringing
                l[0] = now;
            }
            float v = volume() * sfx * gain;
            if (v <= 0) { if (sfx <= 0 && !sfxLogged) { sfxLogged = true; ModDev.ev("sfx", "mod effect " + name + " silenced"); } return 0; }
            return pool.play(id, v, v, priority(name), 0, rate);
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int loopStream;
    private static float loopGain = -1;

    /** Engine rumble loop: gain 0 stops it. */
    public static void rumble(float gain) {
        try {
            if (pool == null) return;
            if (gain <= 0.01f) {
                if (loopStream != 0) pool.stop(loopStream);
                loopStream = 0;
                loopGain = -1;
                return;
            }
            float v = volume() * sfx * gain;
            if (loopStream == 0) {
                Integer id = ids.get("engine_rumble");
                if (id == null || v <= 0) return;
                loopStream = pool.play(id, v, v, 0, -1, 1.0f);
                loopGain = gain;
            } else if (Math.abs(gain - loopGain) > 0.03f) {
                pool.setVolume(loopStream, v, v);
                loopGain = gain;
            }
        } catch (Throwable t) {
            // sound is cosmetic
        }
    }

    public static void stopAll() {
        rumble(0);
    }

    private static void loadSfx(Context c) {
        if (sfxLoaded || c == null) return;
        try {
            android.content.SharedPreferences sp = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            sfx = clamp01(ModQol.saved(sp, "sfx", SFX_DEFAULT));
            // v42: music was still under the effects at default bars. One-time rebalance: a music bar left at the stock 0.4
            // goes to 1.0 (+8 dB); an effects bar never moved (1.0) goes to SFX_DEFAULT (-3 dB). Bars the player moved are kept.
            if (!sp.getBoolean("bal42", false)) {
                if (sfx >= 0.99f) sfx = SFX_DEFAULT;
                sp.edit().putFloat("sfx", sfx).putBoolean("bal42", true).commit();
                ModDev.ev("audio", "bal42 sfx=" + sfx);
            }
            migrateMusic(c);
            sfxLoaded = true;
        } catch (Throwable t) { /* keep 1 */ }
    }

    private static boolean musDone;

    /**
     * v43 (verify-2): the music half of the one-time rebalance, flag "mus42". Runs once the game config exists (from
     * loadSfx and again from every musicResume), so an install whose config was not loaded yet at mod init is not skipped.
     */
    private static void migrateMusic(Context c) {
        if (musDone || c == null) return;
        try {
            android.content.SharedPreferences sp = c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            if (sp.getBoolean("mus42", false)) { musDone = true; return; }
            fr.testudo.spacecorsair.game.Config cf = ObjectRegistry.INSTANCE == null ? null : ObjectRegistry.INSTANCE.config;
            if (cf == null) return;                               // not loaded yet: retried later
            if (Math.abs(cf.musicVolums - 0.4f) < 0.01f) {
                cf.musicVolums = MUSIC_DEFAULT;
                try { ObjectRegistry.INSTANCE.storageManager.saveConfig(); } catch (Throwable t) { }
            }
            sp.edit().putBoolean("mus42", true).commit();
            musDone = true;
            ModDev.ev("audio", "mus42 music=" + cf.musicVolums);
        } catch (Throwable t) { /* retried later */ }
    }

    private static float clamp01(float v) { return v < 0 ? 0 : v > 1 ? 1 : v; }

    /** Sound-effects bar for the stock SoundManager.playSound (hooks36). */
    public static float sfx() {
        if (sfx <= 0 && !sfxLogged) { sfxLogged = true; ModDev.ev("sfx", "stock effect played at volume x" + sfx); }
        return sfx;
    }

    private static boolean sfxLogged;

    /**
     * Phase 2 (hooks60_music): MusicManager.initMusic creates its players through here. A content pack's
     * music/<raw resource name>.ogg replaces that track (copied once to cache/music_pack/, rewritten on each start
     * so a same-size replacement never keeps the old file); otherwise, or on any failure, the stock MediaPlayer.create.
     */
    private static final java.util.Set<String> musicCopied = java.util.Collections.synchronizedSet(new java.util.HashSet<String>());

    public static MediaPlayer music(Context c, int resId) {
        try {
            Context a = c.getApplicationContext();
            if (a == null) a = c;
            File dir = new File(a.getCacheDir(), "music_pack");
            String name = a.getResources().getResourceEntryName(resId);
            InputStream pk = ModContent.open(a, "music/" + name + ".ogg");
            File f = new File(dir, name + ".ogg");
            if (pk == null) { f.delete(); return MediaPlayer.create(c, resId); }
            dir.mkdirs();
            // copied once per process, through a temp file: a player still reading the old copy keeps its file
            if (!musicCopied.contains(name)) {
                File t = new File(dir, name + ".ogg.tmp");
                copyStream(pk, t);
                if (!t.renameTo(f)) { f.delete(); if (!t.renameTo(f)) throw new java.io.IOException("rename " + f); }
                musicCopied.add(name);
            } else pk.close();
            MediaPlayer mp = new MediaPlayer();
            try {
                mp.setDataSource(f.getAbsolutePath());
                mp.prepare();
                ModDev.ev("content", "music " + name + " from pack");
                return mp;
            } catch (Throwable t) {
                mp.release();
                ModDev.ev("content", "music " + name + " pack copy not playable: " + t);
            }
        } catch (Throwable t) { /* stock track */ }
        return MediaPlayer.create(c, resId);
    }

    /** MusicManager.resumeMusic (hooks36): re-apply the music bar before start, so a change in settings is heard on return. */
    public static void musicResume(MediaPlayer mp) {
        try {
            migrateMusic(ctx);
            float v = ObjectRegistry.INSTANCE.config.musicVolums;
            mp.setVolume(v, v);
        } catch (Throwable t) { /* stock start follows */ }
    }

    /**
     * SettingsActivity.bindUI (hooks36): an EFFECTS bar under the sound-effects checkbox, built like the music one
     * (same layout params, 0-10 steps; v37 labels the music bar MUSIC) and shown only while sound effects are on. Saved on every move.
     */
    public static void settingsBar(final Activity a, CheckBox fx, View musicRow, SeekBar musicBar) {
        try {
            loadSfx(a);
            if (fx == null || musicRow == null || musicBar == null || !(fx.getParent() instanceof ViewGroup)) return;
            ViewGroup parent = (ViewGroup) fx.getParent();
            if (parent.findViewWithTag("v36_sfx") != null) return;
            LinearLayout row = new LinearLayout(a);
            row.setTag("v36_sfx");
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setLayoutParams(new LinearLayout.LayoutParams((LinearLayout.LayoutParams) musicRow.getLayoutParams()));
            View lbl0 = ((ViewGroup) musicRow).getChildAt(0);
            if (lbl0 instanceof TextView) {
                TextView m = (TextView) lbl0, t = new TextView(a);
                m.setText(ModLang.tr("MUSIC"));   // v37 (owner): the two bars read MUSIC / EFFECTS, not "Volume" twice
                t.setText(ModLang.tr("EFFECTS"));
                t.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, m.getTextSize());
                t.setTextColor(m.getTextColors());
                t.setTypeface(m.getTypeface());
                t.setLayoutParams(new LinearLayout.LayoutParams((LinearLayout.LayoutParams) m.getLayoutParams()));
                row.addView(t);
            }
            SeekBar bar = new SeekBar(a);
            bar.setLayoutParams(new LinearLayout.LayoutParams((LinearLayout.LayoutParams) musicBar.getLayoutParams()));
            bar.setMax(10);
            bar.setProgress(Math.round(sfx * 10));
            bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                public void onProgressChanged(SeekBar b, int p, boolean user) {
                    sfx = clamp01(p / 10.0f);
                    ModDev.ev("sfx", "EFFECTS bar=" + p + "/10");
                    try { a.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putFloat("sfx", sfx).commit(); } catch (Throwable t) { }
                }
                public void onStartTrackingTouch(SeekBar b) { }
                public void onStopTrackingTouch(SeekBar b) { }
            });
            row.addView(bar);
            parent.addView(row, parent.indexOfChild(fx) + 1);
            final View r = row;
            r.setVisibility(fx.isChecked() ? View.VISIBLE : View.GONE);
            fx.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(CompoundButton b, boolean on) { r.setVisibility(on ? View.VISIBLE : View.GONE); }
            });
        } catch (Throwable t) {
            // settings screen works without the bar
        }
    }
}
