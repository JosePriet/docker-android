package fr.testudo.spacecorsair.mod;

import java.util.HashMap;

/** Only fixed call-site names are keys. Never log peer data, save data or exception messages. */
final class ModFault {
    private ModFault() {}

    private static final HashMap<String, Long> last = new HashMap<String, Long>();

    static void log(String site, Throwable failure) {
        logAt(site, failure, System.nanoTime());
    }

    // Serialize the decision and emission across network workers and the game thread.
    static synchronized boolean logAt(String site, Throwable failure, long now) {
        Long previous = last.get(site);
        if (previous != null && now - previous < 10000000000L) return false;
        last.put(site, now);
        ModDev.ev("fault", site + " " + failure.getClass().getName());
        return true;
    }
}
