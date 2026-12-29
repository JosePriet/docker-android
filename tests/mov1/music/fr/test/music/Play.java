package fr.test.music;
import android.app.*; import android.content.*; import android.media.*; import android.os.IBinder; import android.util.Log;
/** A music app that follows Android's sound rules: pauses on a short loss, resumes when it gets the sound back. */
public class Play extends Service implements AudioManager.OnAudioFocusChangeListener {
    AudioTrack t;
    public IBinder onBind(Intent i) { return null; }
    public int onStartCommand(Intent i, int f, int id) {
        ((NotificationManager) getSystemService(NOTIFICATION_SERVICE)).createNotificationChannel(new NotificationChannel("m", "m", 2));
        startForeground(1, new Notification.Builder(this, "m").setSmallIcon(android.R.drawable.ic_media_play).build());
        int r = ((AudioManager) getSystemService(AUDIO_SERVICE)).requestAudioFocus(this, 3, 1);
        if (t == null) {
            t = new AudioTrack(3, 8000, 4, 2, 16000, 0);
            t.write(new short[8000], 0, 8000); t.setLoopPoints(0, 8000, -1);
        }
        t.play(); Log.i("TESTMUSIC", "PLAYING granted=" + r);
        return START_NOT_STICKY;
    }
    public void onAudioFocusChange(int c) {
        if (c == 1) { t.play(); Log.i("TESTMUSIC", "RESUMED"); }
        else { t.pause(); Log.i("TESTMUSIC", (c == -1 ? "STOPPED " : "PAUSED ") + c); }
    }
}
