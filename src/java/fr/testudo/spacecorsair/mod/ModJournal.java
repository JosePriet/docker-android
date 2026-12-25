package fr.testudo.spacecorsair.mod;

import android.content.SharedPreferences;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import fr.testudo.spacecorsair.business.player.Inventory;
import fr.testudo.spacecorsair.engine.ObjectRegistry;
import java.io.*;
import java.lang.reflect.Field;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.*;

/**
 * InventoryStorage uses Gson in files/inventory. Sync a complete after-image
 * beside it before committing the transaction ID with progression in modqol.
 * That commit decides the transaction. Rename consumes the image atomically.
 * Recovery never adds or subtracts a wallet delta a second time.
 */
final class ModJournal {
    static final String POINTER = "wallet_image_v87", AWARD = "ccef_award_v87";
    private static final String PRIOR = "wallet_prior_v90";
    final SharedPreferences prefs;
    final Inventory live;
    final Gson gson;
    final File stock;
    final Field credit, alien;

    ModJournal(SharedPreferences prefs, Inventory inventory, Gson codec, File file) throws Exception {
        this.prefs = prefs;
        live = inventory;
        gson = codec;
        stock = file;
        credit = Inventory.class.getDeclaredField("credit");
        alien = Inventory.class.getDeclaredField("inapCredit");
        credit.setAccessible(true);
        alien.setAccessible(true);
    }

    /** A committed wallet image still waits to be installed; its recovery compares the date of the inventory file. */
    static boolean open() { SharedPreferences p = ModQol.prefs(); return p == null || p.contains(POINTER); }

    static ModJournal current() throws Exception {
        ObjectRegistry r = ObjectRegistry.INSTANCE;
        return new ModJournal(ModQol.prefs(), r.game.playerCurrentShipInventory,
                r.gson, r.game.context.getFileStreamPath("inventory"));
    }

    private File image(String id) throws IOException {
        if (!id.matches("[a-f0-9-]{36}")) throw new IOException("invalid wallet transaction");
        return new File(stock.getParentFile(), "inventory.v87." + id);
    }

    // A failed rename leaves a dirty live inventory. The stock saver can
    // subsequently write newer progress to the same path, even in the same
    // timestamp tick. Bind replay to the stock file at the decision.
    private String version() throws IOException {
        if (!stock.isFile()) return "absent";
        MessageDigest digest;
        try { digest = MessageDigest.getInstance("SHA-256"); }
        catch (NoSuchAlgorithmException e) { throw new IOException(e); }
        FileInputStream in = new FileInputStream(stock);
        try {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) digest.update(buf, 0, n);
        } finally { in.close(); }
        return stock.lastModified() + ":" + Arrays.toString(digest.digest());
    }

    private void retire(File f) {
        // Removal is housekeeping. The consumed image is already absent.
        if (f.exists() && !f.delete()) return;
        try { prefs.edit().remove(POINTER).remove(PRIOR).apply(); }
        catch (RuntimeException ignored) { /* absent image cannot replay */ }
    }

    private File pending() throws IOException {
        String id = prefs.getString(POINTER, null);
        if (id == null) return null;
        File f = image(id);
        if (!f.exists()) { retire(f); return null; }
        String prior = prefs.getString(PRIOR, null);
        if (stock.isFile() && prior != null && !prior.equals(version())) {
            // A torn stock write still needs the committed image.
            try {
                Inventory newer = load(stock);
                newer.validate();
                retire(f);
                return null;
            } catch (RuntimeException incomplete) { /* replay below */ }
        }
        return f;
    }

    private void install(File f, Inventory inventory) {
        if (f.renameTo(stock)) {
            at("renamed");
            retire(f);
        } else {
            inventory.setDirty(true);
            // A pre-v90 image may be encountering its first failed install.
            if (prefs.getString(PRIOR, null) == null) {
                try { prefs.edit().putString(PRIOR, version()).apply(); }
                catch (IOException ignored) { /* keep the selected image */ }
            }
        }
    }

    Inventory load(File file) throws IOException {
        Reader in = new InputStreamReader(new FileInputStream(file), "UTF-8");
        try { return gson.fromJson(in, Inventory.class); }
        finally { in.close(); }
    }

    // StorageManager.restore calls ModSave.sanitize before refunds and the first tick.
    Inventory recover() throws IOException {
        File f = pending();
        File[] files = stock.getParentFile().listFiles();
        if (files != null) for (File old : files) {
            if (old.getName().matches("inventory[.]v87[.][a-f0-9-]{36}") && !old.equals(f)) old.delete();
        }
        if (f == null) return live;
        Inventory restored = load(f);
        restored.validate();
        restored.setAsPlayerInventory();
        install(f, restored);
        return restored;
    }

    private static void put(SharedPreferences.Editor ed, String key, Object value) {
        if (value == null) ed.remove(key);
        else if (value instanceof Integer) ed.putInt(key, (Integer) value);
        else ed.putString(key, (String) value);
    }

    // Android can change its RAM map before returning false. Revert only
    // touched keys. Preserve the image until the decision is unambiguous.
    private boolean commit(Map<String,Object> patch) {
        Map<String,?> before = prefs.getAll();
        SharedPreferences.Editor ed = prefs.edit();
        for (String key : patch.keySet()) put(ed, key, patch.get(key));
        try { if (ed.commit()) return true; }
        catch (RuntimeException failed) { ModFault.log("ModJournal.commit", failed); /* compensate below */ }
        SharedPreferences.Editor undo = prefs.edit();
        for (String key : patch.keySet()) put(undo, key, before.get(key));
        if (!undo.commit()) ModDev.ev("wallet", "rollback pending, retain image for restore");
        return false;
    }

    interface Checkpoint { void at(String step); }
    Checkpoint checkpoint;
    private void at(String step) { if (checkpoint != null) checkpoint.at(step); }

    private boolean transact(long credits, long aliens, Map<String,Object> patch) throws Exception {
        if (credits < 0 || aliens < 0) return false;
        File previous = pending();
        if (previous != null && !previous.renameTo(stock)) return false;
        String id = UUID.randomUUID().toString();
        File f = image(id);
        JsonObject snapshot = gson.toJsonTree(live).getAsJsonObject();
        snapshot.addProperty("credit", credits);
        snapshot.addProperty("inapCredit", aliens);
        FileOutputStream out = new FileOutputStream(f);
        try {
            out.write(gson.toJson(snapshot).getBytes("UTF-8"));
            out.getFD().sync();
        } finally { out.close(); }
        Inventory check = load(f);
        if (check.getCredit() != credits || check.getCreditInApp() != aliens)
            throw new IOException("wallet round trip failed");
        at("synced");
        patch.put(POINTER, id);
        patch.put(PRIOR, version());
        if (!commit(patch)) return false;
        at("committed");
        // Preserve references to the live Inventory. Avoid addCredit's achievement
        // callbacks halfway through the two balance updates.
        credit.setLong(live, credits);
        at("credits");
        alien.setLong(live, aliens);
        at("aliens");
        install(f, live);
        at("installed");
        return true;
    }

    boolean repair(String key, int price) throws Exception {
        if (key == null || price <= 0 || live.getCredit() < price) return false;
        Map<String,Object> patch = new HashMap<String,Object>();
        patch.put(key, 1000);
        return transact(live.getCredit() - price, live.getCreditInApp(), patch);
    }

    boolean refit(String hull, int prior, int price, int need, String core) throws Exception {
        String level = "v35_refit_" + hull;
        int parts = prefs.getInt("v35_parts", 0);
        if (prior < 0 || prior >= ModV35.REFIT_MAX || prefs.getInt(level, 0) != prior ||
                price < 0 || need < 0 || live.getCredit() < price || parts < need) return false;
        Map<String,Object> patch = new HashMap<String,Object>();
        patch.put(level, prior + 1);
        patch.put("v35_parts", parts - need);
        if (core != null) {
            String key = "v35_core_" + core;
            int count = prefs.getInt(key, 0);
            if (count < 1) return false;
            patch.put(key, count - 1);
        }
        return transact(live.getCredit() - price, live.getCreditInApp(), patch);
    }

    static String award(SharedPreferences p) {
        try { return p.getString(AWARD, null); }
        catch (ClassCastException corrupt) {
            p.edit().remove(AWARD).apply();
            return null;
        }
    }

    // Freeze a completed hunt and its amounts. Losing power during the grant
    // leaves this ticket payable instead of spawning a second squad.
    boolean victory(String ticket) {
        String saved = award(prefs);
        if (saved != null) return ticket.equals(saved);
        if (!ticket.startsWith(prefs.getInt("ccef_clears", 0) + ",")) return false;
        Map<String,Object> patch = new HashMap<String,Object>();
        patch.put(AWARD, ticket);
        patch.put("ccef_pending", null);
        return commit(patch);
    }

    static String receipt(String ticket, boolean spanish) {
        String[] t = ticket.split(",");
        String credits = String.format(Locale.US, "%,d", Integer.parseInt(t[1]));
        return spanish ? "Consejo Intergaláctico Humano: " + credits + " créditos, " + t[2]
                + " núcleos neutrales, " + t[3] + " núcleos por facción y " + t[4]
                + " créditos alienígenas. La próxima vez no escaparás."
                : "Human Intergalactic Council: " + credits + " credits, " + t[2]
                + " neutral cores, " + t[3] + " cores per faction and " + t[4]
                + " alien credits. You will not escape next time.";
    }

    // Preserve the rejected value for diagnosis. Failed writes keep the
    // original ticket active, just like a transient failure during payout.
    private boolean reject(String ticket) {
        Map<String,Object> patch = new HashMap<String,Object>();
        patch.put("ccef_rejected_v90", ticket);
        patch.put(AWARD, null);
        commit(patch);
        return false;
    }

    boolean grant(String ticket, String[] factions, boolean spanish) throws Exception {
        if (ticket == null || !ticket.equals(award(prefs))) return false;
        try { return payTicket(ticket, factions, spanish); }
        catch (ClassCastException corruptCounter) { return reject(ticket); }
    }

    private boolean payTicket(String ticket, String[] factions, boolean spanish) throws Exception {
        String[] t = ticket.split(",", -1);
        if (t.length != 5) return reject(ticket);
        int clears, amount, neutral, each, bonus;
        try {
            clears = Integer.parseInt(t[0]);
            amount = Integer.parseInt(t[1]);
            neutral = Integer.parseInt(t[2]);
            each = Integer.parseInt(t[3]);
            bonus = Integer.parseInt(t[4]);
        } catch (NumberFormatException malformed) { return reject(ticket); }
        if (clears != prefs.getInt("ccef_clears", 0) || clears < 0 || clears == Integer.MAX_VALUE
                || amount < 0 || amount > 100000000 || neutral < 0 || each < 0 || bonus < 0
                || live.getCredit() < 0 || live.getCredit() > Long.MAX_VALUE - amount
                || live.getCreditInApp() < 0 || live.getCreditInApp() > Long.MAX_VALUE - bonus)
            return reject(ticket);
        Map<String,Object> patch = new HashMap<String,Object>();
        patch.put(AWARD, null);
        patch.put("ccef_clears", clears + 1);
        String[] old = prefs.getString("inbox", "").split("\n");
        int from = Math.max(0, old.length - 39);
        StringBuilder inbox = new StringBuilder();
        for (int i = from; i < old.length; i++) if (!old[i].isEmpty()) inbox.append(old[i]).append('\n');
        patch.put("inbox", inbox.append(receipt(ticket, spanish)).append('\n').toString());
        patch.put("inboxRead", Math.max(0, prefs.getInt("inboxRead", 0) - from));
        if (!gain(patch, "neutral", neutral)) return reject(ticket);
        for (String faction : factions) if (!gain(patch, faction, each)) return reject(ticket);
        return transact(live.getCredit() + amount, live.getCreditInApp() + bonus, patch);
    }

    private boolean gain(Map<String,Object> patch, String key, int change) {
        String k = "v35_core_" + key;
        int value = prefs.getInt(k, 0);
        if (value < 0 || value > Integer.MAX_VALUE - change) return false;
        patch.put(k, value + change);
        return true;
    }
}
