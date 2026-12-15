package fr.testudo.spacecorsair.mod;

import android.content.SharedPreferences;
import com.google.gson.Gson;
import fr.testudo.spacecorsair.business.player.Inventory;
import java.io.*;
import java.lang.reflect.*;
import java.nio.file.Files;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

/** Stock Inventory/Gson, actual files and Android's memory-first commit semantics. */
public final class VJournal {
    static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError(what);
    }
    static class Death extends Error {}
    static class Store implements InvocationHandler {
        final Map<String,Object> disk = new HashMap<>(), ram = new HashMap<>(), delta = new HashMap<>();
        SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[] {SharedPreferences.class, SharedPreferences.Editor.class}, this);
        String fault = "";
        void restart() { ram.clear(); ram.putAll(disk); delta.clear(); }
        public Object invoke(Object proxy, Method method, Object[] args) {
            String name = method.getName();
            if (name.equals("getAll")) return new HashMap<>(ram);
            if (name.startsWith("get")) return ram.getOrDefault(args[0], args[1]);
            if (name.equals("edit")) { delta.clear(); return proxy; }
            if (name.startsWith("put") || name.equals("remove")) {
                delta.put((String)args[0], args.length == 1 ? null : args[1]);
                return proxy;
            }
            if (!name.equals("commit")) throw new AssertionError(name);
            for (String k : delta.keySet()) {
                if (delta.get(k) == null) ram.remove(k); else ram.put(k, delta.get(k));
            }
            String fail = fault;
            fault = "";
            if (fail.equals("false")) return false;
            if (fail.equals("throw")) throw new IllegalStateException("commit");
            if (fail.equals("memory")) throw new Death();
            disk.clear(); disk.putAll(ram);
            if (fail.equals("disk")) throw new Death();
            return true;
        }
    }

    static final String[] FACTIONS = {"spartan", "helion", "warden", "varn", "ironclad", "kretari", "reaver"};
    static final String TICKET = "2,1234567,10,2,20";
    static void exercise(File dir, final String fault, boolean award) throws Exception {
        Store s = new Store();
        s.disk.put("v35_refit_test", 9);
        s.disk.put("v35_parts", 40);
        s.disk.put("v35_core_spartan", 3);
        s.disk.put("ccef_clears", 2);
        s.disk.put("ccef_pending", "hunt");
        s.restart();
        File stock = new File(dir, "inventory");
        Gson gson = new Gson();
        Inventory live = new Inventory(101);
        ModJournal j = new ModJournal(s.prefs, live, gson, stock);
        j.credit.setLong(live, 7000);
        j.alien.setLong(live, 11);
        Files.write(stock.toPath(), gson.toJson(live).getBytes("UTF-8"));
        if (award) {
            s.fault = "false";
            check(!j.victory(TICKET) && s.ram.equals(s.disk), "failed victory commit");
            check(j.victory(TICKET), "remember victory");
            check(!s.disk.containsKey("ccef_pending"), "no respawn after victory");
        }
        s.fault = fault;
        j.checkpoint = step -> { if (fault.equals(step)) throw new Death(); };
        try {
            boolean ok = award ? j.grant(TICKET, FACTIONS, false) : j.refit("test", 9, 1200, 5, "spartan");
            check(ok == fault.isEmpty(), "decision " + fault);
            if (!ok) check(s.ram.equals(s.disk) && live.getCredit() == 7000 && live.getCreditInApp() == 11, "undo");
        } catch (Death killed) { check(!fault.isEmpty(), "unexpected death"); }
        boolean committed = Arrays.asList("", "disk", "committed", "credits", "aliens", "installed").contains(fault);
        for (int boot = 0; boot < 2; ++boot) {
            s.restart();
            j = new ModJournal(s.prefs, j.load(stock), gson, stock);
            Inventory recovered = j.recover();
            j = new ModJournal(s.prefs, recovered, gson, stock);
            if (award) {
                if (!committed) {
                    check(TICKET.equals(s.disk.get(ModJournal.AWARD)), "reward still due");
                    check(j.grant(TICKET, FACTIONS, false), "retry");
                    committed = true;
                }
                check(!j.grant(TICKET, FACTIONS, false) && !j.victory(TICKET), "duplicate victory refused");
                check(recovered.getCredit() == 1241567 && recovered.getCreditInApp() == 31, "wallet");
                check(s.prefs.getInt("ccef_clears", 0) == 3 && s.prefs.getInt("v35_core_neutral", 0) == 10, "clear and neutral");
                for (String f : FACTIONS)
                    check(s.prefs.getInt("v35_core_" + f, 0) == (f.equals("spartan") ? 5 : 2), f);
                String receipt = s.prefs.getString("inbox", "");
                check(receipt.equals(ModJournal.receipt(TICKET, false) + "\n") && receipt.contains("1,234,567")
                        && ModJournal.receipt(TICKET, true).contains("1,234,567"), "single tuned receipt");
            } else {
                check(recovered.getCredit() == (committed ? 5800 : 7000), "debit " + fault);
                check(s.prefs.getInt("v35_refit_test", 0) == (committed ? 10 : 9), "level");
                check(s.prefs.getInt("v35_parts", 0) == (committed ? 35 : 40), "parts");
                check(s.prefs.getInt("v35_core_spartan", 0) == (committed ? 2 : 3), "core");
                if (committed) check(!j.refit("test", 9, 1200, 5, "spartan"), "stale purchase");
            }
        }
        System.out.println("ok " + (award ? "grant " : "refit ") + fault);
    }

    static void queue() throws Exception {
        final BlockingQueue<Runnable> timers = new LinkedBlockingQueue<>(), replies = new LinkedBlockingQueue<>();
        ModGameQueue.Dispatch ui = (r, ms) -> { check(ms == 0 || ms == 2000, "deadline"); (ms == 0 ? replies : timers).add(r); };
        AtomicInteger calls = new AtomicInteger(), done = new AtomicInteger(), notices = new AtomicInteger();
        ModGameQueue.Reply reply = new ModGameQueue.Reply(null) {
            void notice(boolean active) { notices.addAndGet(active ? 10 : 1); }
            void done(String m) { check("ok".equals(m), "result"); done.incrementAndGet(); }
        };
        CountDownLatch claimed = new CountDownLatch(1), finish = new CountDownLatch(1);
        Thread caller = Thread.currentThread();
        Callable<String> work = () -> {
            calls.incrementAndGet();
            check(Thread.currentThread() != caller, "UI takeover");
            claimed.countDown();
            check(finish.await(5, TimeUnit.SECONDS), "release stalled action");
            return "ok";
        };
        ModGameQueue.enqueue(work, reply, ui);
        timers.remove().run();
        ModGameQueue.drain();
        check(calls.get() == 0 && notices.get() == 1, "unclaimed cancellation");
        ModGameQueue.enqueue(work, reply, ui);
        Thread game = new Thread(() -> ModGameQueue.drain());
        game.start();
        check(claimed.await(5, TimeUnit.SECONDS), "claim");
        timers.remove().run();
        check(notices.get() == 11 && done.get() == 0, "bounded pending response");
        check(ModGameQueue.enqueue(work, reply, ui) == null, "busy while stalled");
        replies.remove().run();
        ModGameQueue.drain();
        finish.countDown();
        game.join(5000);
        check(!game.isAlive(), "finish");
        Runnable result = replies.remove();
        result.run(); result.run();
        check(calls.get() == 1 && done.get() == 1, "one action, one completion");
        System.out.println("ok queue deadline, busy, late completion");
    }

    public static void main(String[] args) throws Exception {
        File tmp = Files.createTempDirectory("journal").toFile();
        try {
            for (String f : new String[]{"", "false","throw","memory","disk","synced","committed","credits","aliens","installed"})
                for (boolean reward : new boolean[]{false,true}) exercise(tmp, f, reward);
            queue();
            System.out.println("JOURNAL OK");
        } finally {
            for (File f : tmp.listFiles()) f.delete();
            tmp.delete();
        }
    }
}
