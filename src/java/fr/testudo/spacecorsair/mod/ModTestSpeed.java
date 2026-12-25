package fr.testudo.spacecorsair.mod;

/**
 * Dev test kit: game time acceleration for the fast battle test ({@code speed <x>}, 1-4x). Test profile only
 * ({@link ModTestMode#on}); otherwise every call is a no-op. Scales the frame delta GameThread.run() passes through
 * {@link ModIntro#dt} (capped at 100 ms by the game, and here again after scaling, so a slow device reaches less than x), so physics, AI, weapons and the 100 ms / 1 s timers all
 * run faster. Wall-clock (uptimeMillis) timers, such as the test kit timeout and time-to-kill, are not scaled.
 */
final class ModTestSpeed {
    private ModTestSpeed() {}

    /** The game's own longest step (GameThread.run): longer ones would let shots skip through hulls. */
    static final long MAX_STEP_MS = 100;
    static float speed = 1f;

    /** ModTestKit.run: {@code speed <x>}, x clamped to 1..4. */
    static void cmd(String[] a) {
        float x = a.length < 2 ? 1f : Float.parseFloat(a[1]);
        if (Float.isNaN(x)) x = 1f;
        speed = Math.max(1f, Math.min(4f, x));
        android.util.Log.i(ModTestKit.TAG, "speed " + speed);
    }

    /** ModIntro.dt, last: the scaled frame delta in ms. */
    static long scale(long dt) {
        if (speed <= 1f || dt <= 0 || !ModTestKit.active()) return dt;
        return Math.max(dt, Math.min(MAX_STEP_MS, (long) (dt * speed + 0.5f)));
    }
}
