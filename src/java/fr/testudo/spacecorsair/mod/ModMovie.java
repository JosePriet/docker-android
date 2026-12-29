package fr.testudo.spacecorsair.mod;

import android.content.Context;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import java.io.File;

/** Plays one story movie. Every MediaPlayer call runs on the movie's own thread: with a media service that stopped
 *  answering, reset and release block for seconds, and VideoView makes those calls on the UI thread. */
final class ModMovie extends SurfaceView implements SurfaceHolder.Callback {
    /** Called on the UI thread, never after close(). */
    interface Events {
        void ready();   // opened, also again after the app was in the background; waits for play()
        void ended();
        void failed();
    }

    private final File file;
    private final Events events;
    private final Handler ui = new Handler(Looper.getMainLooper()), work;
    private volatile boolean closed, surface, wanted;
    private volatile int position;
    private int videoWidth, videoHeight;     // UI thread
    private MediaPlayer player;              // movie thread, like everything below
    private boolean prepared;
    private boolean focus;                  // guarded by this
    // Other apps get the sound back when the movie stops. Losing it to them does not stop the movie.
    private final AudioManager.OnAudioFocusChangeListener focusListener = new AudioManager.OnAudioFocusChangeListener() {
        public void onAudioFocusChange(int change) { }
    };

    /** Owns the file: it is deleted once the player has let go of it. */
    ModMovie(Context c, File file, Events events) {
        super(c);
        this.file = file;
        this.events = events;
        HandlerThread thread = new HandlerThread("story-movie");
        thread.start();
        work = new Handler(thread.getLooper());
        setKeepScreenOn(true);
        getHolder().addCallback(this);
    }

    /** Last known position in ms. It stands still while the media service does not answer. */
    int position() { return position; }

    void play(final boolean on) {
        wanted = on;
        if (!on) focus(false);
        work.post(new Runnable() {
            public void run() {
                if (!prepared) return;
                focus(on);
                try { if (on) player.start(); else if (player.isPlaying()) player.pause(); } catch (RuntimeException e) { fail(player); }
            }
        });
    }

    /** Music from other apps pauses while the movie plays and resumes after it. The movie plays even if Android refuses.
     *  Given back on the caller's thread: the movie's own thread can be stuck in a media service that stopped answering. */
    private synchronized void focus(boolean on) {
        if (focus == on || on && (closed || !surface || !wanted)) return;
        try {
            AudioManager am = (AudioManager) getContext().getSystemService(Context.AUDIO_SERVICE);
            if (on) focus = am.requestAudioFocus(focusListener, AudioManager.STREAM_MUSIC, AudioManager.AUDIOFOCUS_GAIN_TRANSIENT)
                == AudioManager.AUDIOFOCUS_REQUEST_GRANTED;
            else { focus = false; am.abandonAudioFocus(focusListener); }
        } catch (RuntimeException e) { ModFault.log("ModMovie.focus", e); }
    }

    /** Returns at once. The player, the thread and the file go when the media service lets them. */
    void close() {
        if (closed) return;
        closed = true;
        focus(false);
        work.post(new Runnable() {
            public void run() {
                release();
                file.delete();
                Looper.myLooper().quit();
            }
        });
    }

    public void surfaceCreated(final SurfaceHolder holder) {
        surface = true;
        work.post(new Runnable() { public void run() { open(holder); } });
    }
    public void surfaceChanged(SurfaceHolder holder, int format, int w, int h) { }
    public void surfaceDestroyed(SurfaceHolder holder) {
        surface = false;
        focus(false);
        work.post(new Runnable() { public void run() { release(); } });
    }

    private void open(SurfaceHolder holder) {
        release();
        if (closed || !surface) return;
        final MediaPlayer p = new MediaPlayer();
        player = p;
        // This thread has a looper, so the callbacks arrive here.
        p.setOnPreparedListener(new MediaPlayer.OnPreparedListener() {
            public void onPrepared(MediaPlayer x) { if (p == player) prepared(p); }
        });
        p.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
            public void onCompletion(MediaPlayer x) {
                if (p == player) tell(new Runnable() { public void run() { events.ended(); } });
            }
        });
        p.setOnErrorListener(new MediaPlayer.OnErrorListener() {
            public boolean onError(MediaPlayer x, int what, int extra) { fail(p); return true; }
        });
        try {
            p.setDataSource(file.getAbsolutePath());
            p.setDisplay(holder);
            p.setAudioStreamType(AudioManager.STREAM_MUSIC);
            p.prepareAsync();
        } catch (Exception e) { fail(p); }
    }

    private void prepared(MediaPlayer p) {
        try {
            final int w = p.getVideoWidth(), h = p.getVideoHeight();
            if (position > 0) p.seekTo(position);
            prepared = true;
            tell(new Runnable() {
                public void run() {
                    videoWidth = w; videoHeight = h;
                    requestLayout();
                    events.ready();
                }
            });
            work.post(poll);
        } catch (RuntimeException e) { fail(p); }
    }

    private final Runnable poll = new Runnable() {
        public void run() {
            if (!prepared) return;
            try { position = player.getCurrentPosition(); } catch (RuntimeException e) { fail(player); return; }
            work.postDelayed(this, 40);
        }
    };

    /** A player that lost its surface is no failure: it opens again with the next one. */
    private void fail(MediaPlayer p) {
        if (p != player || !surface) return;
        prepared = false;
        tell(new Runnable() { public void run() { events.failed(); } });
    }

    private void release() {
        work.removeCallbacks(poll);
        prepared = false;
        MediaPlayer p = player;
        player = null;
        if (p != null) try { p.release(); } catch (RuntimeException e) { /* already gone */ }
    }

    private void tell(final Runnable event) {
        ui.post(new Runnable() { public void run() { if (!closed) event.run(); } });
    }

    /** The largest size with the movie's proportions; the parent centres it. */
    protected void onMeasure(int widthSpec, int heightSpec) {
        int w = MeasureSpec.getSize(widthSpec), h = MeasureSpec.getSize(heightSpec);
        if (videoWidth > 0 && videoHeight > 0) {
            if (videoWidth * h < w * videoHeight) w = h * videoWidth / videoHeight;
            else h = w * videoHeight / videoWidth;
        }
        setMeasuredDimension(w, h);
    }
}
