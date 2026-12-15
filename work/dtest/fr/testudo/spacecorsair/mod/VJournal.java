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
            if (!name.equals("commit") && !name.equals("apply")) throw new AssertionError(name);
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

    static void ticketDeath(File dir, String fault) throws Exception {
        Store s = new Store();
        s.disk.put("ccef_pending", "hunt");
        s.disk.put("ccef_clears", 2);
        s.restart();
        ModJournal j = new ModJournal(s.prefs, new Inventory(101), new Gson(), new File(dir, "inventory"));
        s.fault = fault;
        try { j.victory(TICKET); throw new AssertionError("missed ticket death"); }
        catch (Death expected) {}
        s.restart();
        boolean persisted = fault.equals("disk");
        check(s.disk.containsKey("ccef_pending") != persisted && TICKET.equals(ModJournal.award(s.prefs)) == persisted,
                "exactly one of hunt and ticket");
        check(j.victory(TICKET) && j.grant(TICKET, FACTIONS, false) && !j.victory(TICKET), "one payment");
        System.out.println("ok ticket death " + fault);
    }

    static void installDeath(File dir, boolean torn) throws Exception {
        Store s = new Store();
        File stock = new File(dir, "inventory");
        Gson g = new Gson();
        ModJournal j = new ModJournal(s.prefs, new Inventory(101), g, stock);
        j.credit.setLong(j.live, 7000);
        Files.write(stock.toPath(), g.toJson(j.live).getBytes("UTF-8"));
        j.checkpoint = step -> { if (step.equals(torn ? "committed" : "renamed")) throw new Death(); };
        try { j.refit("test", 0, 1200, 0, null); throw new AssertionError("missed install death"); }
        catch (Death expected) {}
        s.restart();
        check(s.disk.containsKey(ModJournal.POINTER), "pointer still set");
        Inventory saved;
        if (torn) {
            Files.write(stock.toPath(), "{".getBytes("UTF-8"));
            saved = new Inventory(101); // stock loader's default after a torn write
        } else {
            saved = j.load(stock);
            check(saved.getCredit() == 5800, "already installed");
            j.credit.setLong(saved, 6200);
            Files.write(stock.toPath(), g.toJson(saved).getBytes("UTF-8"));
        }
        Inventory recovered = new ModJournal(s.prefs, saved, g, stock).recover();
        check(recovered.getCredit() == (torn ? 5800 : 6200) && !s.disk.containsKey(ModJournal.POINTER),
                "retire pointer without losing progress");
        System.out.println("ok pending pointer torn=" + torn);
    }

    static void race() throws Exception {
        Method execute = ModGameQueue.class.getDeclaredMethod("execute", ModGameQueue.Job.class);
        execute.setAccessible(true);
        BlockingQueue<Runnable> results = new LinkedBlockingQueue<>();
        ModGameQueue.Dispatch ui = (r, ms) -> { if (ms == 0) results.add(r); };
        AtomicInteger calls = new AtomicInteger(), replies = new AtomicInteger();
        ModGameQueue.Reply reply = new ModGameQueue.Reply(null) {
            void done(String m) { replies.incrementAndGet(); }
        };
        // Enter at the station worker's claim site. Android pause detection is
        // outside this JVM harness. Also retry that claim after slot reuse.
        for (int i = 0; i < 32; i++) {
            ModGameQueue.Job job = ModGameQueue.enqueue(() -> { calls.incrementAndGet(); return "ok"; }, reply, ui);
            CyclicBarrier start = new CyclicBarrier(2);
            FutureTask<Void> station = new FutureTask<>(() -> {
                start.await(5, TimeUnit.SECONDS);
                execute.invoke(null, job);
                return null;
            });
            new Thread(station).start();
            start.await(5, TimeUnit.SECONDS);
            ModGameQueue.drain();
            station.get(5, TimeUnit.SECONDS);
            results.remove().run();
            ModGameQueue.enqueue(() -> "next", reply, ui);
            execute.invoke(null, job);
            check(results.isEmpty(), "old worker claimed new slot");
            ModGameQueue.drain();
            results.remove().run();
            check(calls.get() == i + 1 && replies.get() == 2 * (i + 1), "single winner");
        }
        System.out.println("ok station claim vs drain and stale worker");
    }

    static void invalid(File dir) throws Exception {
        Field gate = ModCcef.class.getDeclaredField("victory");
        gate.setAccessible(true);
        Store wrongType = new Store();
        wrongType.disk.put(ModJournal.AWARD, 17);
        wrongType.restart();
        check(ModJournal.award(wrongType.prefs) == null && !wrongType.disk.containsKey(ModJournal.AWARD), "bad type");
        for (String bad : new String[]{"", "2,3", "2,no,10,2,20", "2,1,10,2,20,", "1,1,10,2,20",
                "2,-1,10,2,20", "2,100000001,10,2,20", "core", "wallet", "counter"}) {
            Store s = new Store();
            String ticket = bad.equals("core") || bad.equals("wallet") || bad.equals("counter") ? TICKET : bad;
            s.disk.put("ccef_clears", 2);
            s.disk.put(ModJournal.AWARD, ticket);
            if (bad.equals("counter")) s.disk.put("v35_core_spartan", "bad");
            if (bad.equals("core")) s.disk.put("v35_core_spartan", Integer.MAX_VALUE);
            s.restart();
            ModJournal j = new ModJournal(s.prefs, new Inventory(101), new Gson(), new File(dir, "inventory"));
            if (bad.equals("wallet")) j.alien.setLong(j.live, Long.MAX_VALUE);
            long balance = j.live.getCredit();
            gate.set(null, ModJournal.award(s.prefs));
            check(j.victory(ticket), "loaded frozen victory");
            s.fault = "false";
            check(!ModCcef.pay(j, FACTIONS, false) && ticket.equals(gate.get(null)), "failed quarantine retries");
            check(!ModCcef.pay(j, FACTIONS, false) && gate.get(null) == null, "tick gate released " + bad);
            s.restart();
            check(ticket.equals(s.disk.get("ccef_rejected_v90")) && ModJournal.award(s.prefs) == null,
                    "durably quarantined");
            check(j.live.getCredit() == balance && s.prefs.getInt("ccef_clears", 0) == 2
                    && !s.disk.containsKey("inbox") && !s.disk.containsKey("v35_core_neutral"), "no partial payout");
            check(j.victory(TICKET), "next victory can be recorded");
        }
        Store s = new Store();
        s.disk.put("ccef_clears", 2);
        s.restart();
        ModJournal j = new ModJournal(s.prefs, new Inventory(101), new Gson(), new File(dir, "inventory"));
        check(j.victory(TICKET), "payable");
        gate.set(null, TICKET);
        s.fault = "false";
        check(!ModCcef.pay(j, FACTIONS, false) && TICKET.equals(gate.get(null)), "keep payable ticket");
        check(ModCcef.pay(j, FACTIONS, false) && gate.get(null) == null, "paid on retry");
        System.out.println("ok CCEF invalid tickets, overflow, failed quarantine, payable retry");
    }

    static void repair(File dir, String fault) throws Exception {
        String key = "v68_armour_test";
        Store s = new Store();
        s.disk.put(key, 430);
        s.restart();
        File stock = new File(dir, "inventory");
        Gson g = new Gson();
        ModJournal j = new ModJournal(s.prefs, new Inventory(101), g, stock);
        j.credit.setLong(j.live, 7000);
        Files.write(stock.toPath(), g.toJson(j.live).getBytes("UTF-8"));
        check(!j.repair(key, 7001), "cannot afford");
        s.fault = fault;
        j.checkpoint = step -> { if (step.equals(fault)) throw new Death(); };
        try { check(j.repair(key, 1200) == fault.isEmpty(), "repair result"); }
        catch (Death killed) { check(!fault.isEmpty(), "unexpected death"); }
        boolean paid = Arrays.asList("", "disk", "committed", "credits", "aliens", "installed").contains(fault);
        for (int i = 0; i < 2; i++) {
            s.restart();
            Inventory saved = new ModJournal(s.prefs, j.load(stock), g, stock).recover();
            check(saved.getCredit() == (paid ? 5800 : 7000) && s.prefs.getInt(key, 0) == (paid ? 1000 : 430),
                    "repair atomic " + fault);
        }
        System.out.println("ok repair " + fault);
    }

    static void stale(File dir, boolean duringRecovery, boolean nextPurchase) throws Exception {
        Store s = new Store();
        Gson g = new Gson();
        File stock = new File(dir, "inventory");
        Inventory live = new Inventory(101);
        ModJournal j = new ModJournal(s.prefs, live, g, stock);
        j.credit.setLong(live, 7000);
        Files.write(stock.toPath(), g.toJson(live).getBytes("UTF-8"));
        // Make renameTo fail with a real directory at the destination. Restore
        // the unchanged pre-purchase stock before letting the game save again.
        long stamp = stock.lastModified();
        File old = new File(dir, "original");
        j.checkpoint = step -> {
            if (step.equals("aliens")) {
                if (duringRecovery) throw new Death();
                check(stock.renameTo(old) && stock.mkdir(), "block install");
            }
        };
        try { check(j.refit("test", 0, 1200, 0, null), "purchase"); }
        catch (Death expected) {
            s.restart();
            j = new ModJournal(s.prefs, j.load(stock), g, stock);
            check(stock.renameTo(old) && stock.mkdir(), "block recovery");
            live = j.recover();
        }
        check(live.getCredit() == 5800 && live.isDirty(), "pending install");
        check(stock.delete() && old.renameTo(stock), "unblock");
        j = new ModJournal(s.prefs, live, g, stock);
        j.credit.setLong(live, 6200);
        j.alien.setLong(live, 42);
        Files.write(stock.toPath(), g.toJson(live).getBytes("UTF-8"));
        check(stock.setLastModified(stamp), "same timestamp");
        if (nextPurchase) {
            j.checkpoint = step -> { if (step.equals("synced")) throw new Death(); };
            try { j.refit("test", 1, 100, 0, null); throw new AssertionError("no death"); }
            catch (Death expected) {}
        }
        for (int i = 0; i < 2; i++) {
            s.restart();
            Inventory saved = new ModJournal(s.prefs, j.load(stock), g, stock).recover();
            check(saved.getCredit() == 6200 && saved.getCreditInApp() == 42, "replayed over newer stock");
            check(s.prefs.getInt("v35_refit_test", 0) == 1, "only first refit paid");
        }
        System.out.println("ok newer stock after failed rename recovery=" + duringRecovery + " next=" + nextPurchase);
    }

    public static class Screen extends android.app.Activity {
        boolean gone, rotating;
        public boolean isFinishing() { return false; }
        public boolean isChangingConfigurations() { return rotating; }
        public boolean isDestroyed() { return gone; }
    }

    static void gone() throws Exception {
        // Bypass the Android stub constructor, just as V34 does.
        Field field = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        field.setAccessible(true);
        Screen screen = (Screen)((sun.misc.Unsafe)field.get(null)).allocateInstance(Screen.class);
        Queue<Runnable> timers = new ArrayDeque<>(), replies = new ArrayDeque<>();
        ModGameQueue.Dispatch ui = (r, ms) -> (ms == 0 ? replies : timers).add(r);
        AtomicInteger count = new AtomicInteger();
        ModGameQueue.Reply reply = new ModGameQueue.Reply(screen) {
            void notice(boolean running) { count.incrementAndGet(); }
            void done(String m) { count.incrementAndGet(); }
        };
        for (int i = 0; i < 3; ++i) {
            screen.gone = screen.rotating = false;
            check(ModGameQueue.enqueue(() -> "ok", reply, ui) != null, "free slot");
            check(ModGameQueue.enqueue(() -> "busy", reply, ui) == null, "busy");
            ModGameQueue.drain();
            screen.gone = i == 0;
            screen.rotating = i == 1;
            replies.remove().run();
            timers.remove().run();
            replies.remove().run();
            check(count.get() == (i == 2 ? 3 : 0), "late callback to dead screen");
        }
        System.out.println("ok UI lifecycle and slot release");
    }

    public static void main(String[] args) throws Exception {
        File tmp = Files.createTempDirectory("journal").toFile();
        try {
            for (String f : new String[]{"", "false","throw","memory","disk","synced","committed","credits","aliens","installed"}) {
                repair(tmp, f);
                for (boolean reward : new boolean[]{false,true}) exercise(tmp, f, reward);
            }
            ticketDeath(tmp, "memory");
            ticketDeath(tmp, "disk");
            invalid(tmp);
            installDeath(tmp, false);
            installDeath(tmp, true);
            queue();
            race();
            for (boolean recovery : new boolean[]{false,true})
                for (boolean next : new boolean[]{false,true}) stale(tmp, recovery, next);
            gone();
            System.out.println("JOURNAL OK");
        } finally {
            for (File f : tmp.listFiles()) f.delete();
            tmp.delete();
        }
    }
}
