package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.loot.SpaceObject;
import fr.testudo.spacecorsair.business.loot.SpaceObjectType;
import fr.testudo.spacecorsair.business.player.Inventory;
import fr.testudo.spacecorsair.mod.ModActivation.Handoff;
import fr.testudo.spacecorsair.mod.ModActivation.Handoff.Action;

/** Desktop checks for the launch gates and pack contract. */
public final class VLaunch {
    static void check(boolean b, String label) { if (!b) throw new AssertionError(label); }
    static class TestInventory extends Inventory {
        int failure;
        TestInventory() { super(10000); }
        public void removeObject(SpaceObject item) {
            if (failure == 1) throw new IllegalStateException();
            if (failure == 2 || failure == 7) return;
            super.removeObject(item);
            if (failure == 3) throw new IllegalStateException();
        }
        public boolean addObject(SpaceObject item) {
            if (failure == 4) return false;
            boolean added = super.addObject(item);
            if (failure == 5 || failure == 7) throw new IllegalStateException();
            return added;
        }
        public void removeCreditInApp(int price) {
            super.removeCreditInApp(price);
            if (failure == 6) throw new IllegalStateException();
        }
    }
    static void settlement() {
        SpaceObjectType gear = SpaceObjectType.extraBooster;
        for (int fault = 0; fault <= 6; fault++) {
            TestInventory stock = new TestInventory(), bag = new TestInventory();
            stock.forceAddObject(new SpaceObject(gear,5));
            bag.addCreditInApp(20);
            stock.failure = fault <= 3 ? fault : 0;
            bag.failure = fault > 3 ? fault : 0;
            boolean ok = ModOffer.settle(stock,bag,new SpaceObject(gear,5),19,true);
            check(ok == (fault == 0) && stock.getQuantityOf(gear) == (ok ? 0 : 5)
                && bag.getQuantityOf(gear) == (ok ? 5 : 0) && bag.getCredit() == 0
                && bag.getCreditInApp() == (ok ? 1 : 20), "market settlement fault " + fault);
        }
        TestInventory stock = new TestInventory(), bag = new TestInventory();
        stock.forceAddObject(new SpaceObject(gear,5));
        bag.addCreditInApp(20);
        bag.failure = 7; // add throws after insertion, rollback removal silently does nothing
        check(!ModOffer.settle(stock,bag,new SpaceObject(gear,5),19,true)
            && stock.getQuantityOf(gear) == 0 && bag.getQuantityOf(gear) == 5
            && bag.getCreditInApp() == 20, "failed rollback never duplicates the lot");
        check(!ModFault.logAt("market.rollback.incomplete",new IllegalStateException(),System.nanoTime()),
            "incomplete rollback already logged");
    }
    static void weeklyStock() {
        Inventory full = new Inventory(10000);
        for (SpaceObjectType t : SpaceObjectType.ALL_INAPP) full.forceAddObject(SpaceObject.ofInfinite(t));
        java.util.Set<SpaceObjectType> picks = new java.util.HashSet<SpaceObjectType>();
        for (int week = 0; week < SpaceObjectType.ALL_INAPP.size(); week++) {
            SpaceObjectType t = ModOffer.weeklyPick(full,week);
            check(t != null && t.isInappMoney() && t.isEquipable() && !t.isConsommable()
                && ModMarket.distance(t.getObjectPrice().getBuyPrice()) == 0, "real weekly gear");
            picks.add(t);
        }
        check(picks.size() == 8, "eight preferred items in stock game");
        Inventory limited = new Inventory(10000);
        limited.forceAddObject(new SpaceObject(SpaceObjectType.infiniteMobileSeller,30));
        limited.forceAddObject(new SpaceObject(SpaceObjectType.extraBooster,4));
        check(ModOffer.weeklyPick(limited,0) == null, "exclude unlocks and short lots");
        limited.forceAddObject(new SpaceObject(SpaceObjectType.fermiumLaserLevel15,20)); // 7
        limited.forceAddObject(new SpaceObject(SpaceObjectType.diamondShieldLevel15,10)); // 6
        check(ModOffer.weeklyPick(limited,0) == SpaceObjectType.diamondShieldLevel15
            && ModMarket.quantity(6,true) == 10 && ModMarket.due(6,true) == 57, "nearest stocked fallback");
        limited.forceAddObject(new SpaceObject(SpaceObjectType.alienBeamLaser,20)); // 3
        check(ModOffer.weeklyPick(limited,0) == SpaceObjectType.alienBeamLaser
            && ModOffer.weeklyPick(limited,1) == SpaceObjectType.diamondShieldLevel15
            && ModOffer.weeklyPick(limited,2) == SpaceObjectType.alienBeamLaser, "stable tie rotation");
        for (int unit = 1; unit <= 100; unit++) {
            int n = ModMarket.quantity(unit,true);
            check(n > 0 && n <= 20 && ModMarket.due(unit,true)*20 == n*unit*19, "exact weekly rate");
            for (int smaller = 1; smaller < n; smaller++)
                check(smaller*unit % 20 != 0, "smallest exact lot");
        }
    }
    static void activationHandoff() {
        // Run the real queue. Detach the first panel before its posted completion is delivered.
        final java.util.List<Runnable> ui = new java.util.ArrayList<Runnable>();
        final int[] saves = {0};
        Handoff handoff = new Handoff();
        check(handoff.advance(true,false) == Action.SAVE, "start one save");
        ModGameQueue.enqueue(new java.util.concurrent.Callable<String>() {
            public String call() { saves[0]++; return "saved"; }
        }, handoff, new ModGameQueue.Dispatch() {
            public void post(Runnable r, long delay) { if (delay == 0) ui.add(r); }
        });
        ModGameQueue.drain();
        check(saves[0] == 1 && ui.size() == 1 && handoff.canDeliver(), "activity-independent completion");
        check(handoff.advance(true,false) == Action.WAIT, "replacement joins pending save");
        ui.remove(0).run(); // no window exists when done runs
        for (int i = 0; i < 10; i++)
            check(handoff.advance(false,false) == Action.WAIT, "unfocused waits without another save");
        check(handoff.advance(true,false) == Action.RESTART && handoff.advance(true,false) == Action.WAIT
            && saves[0] == 1, "focused replacement consumes completion once");
        handoff.restartFailed();
        check(handoff.advance(true,false) == Action.RESTART, "restart retry reuses completed save");
        Handoff failed = new Handoff();
        check(failed.advance(true,false) == Action.SAVE, "attempt save");
        failed.notice(true);
        check(failed.advance(true,false) == Action.WAIT, "claimed job still running");
        failed.notice(false);
        check(failed.advance(true,false) == Action.FAILED && failed.advance(true,false) == Action.SAVE,
            "unclaimed timeout allows retry");
        check(new Handoff().advance(true,true) == Action.RESTART, "held launch needs no gameplay save");
    }

    /** v50 loading slides: row validation, unlock rules and order. */
    static void slides() {
        java.util.HashSet<String> files = new java.util.HashSet<String>(java.util.Arrays.asList(
            "covers/cover_bloodforge.webp", "covers/mantis_angle1.webp", "loading/bg_spartan.webp"));
        String t = "\"title\":{\"en\":\"T\",\"es\":\"T\"},\"lore\":{\"en\":\"L\",\"es\":\"L\"}";
        String json = "{\"slides\":["
            + "{\"id\":\"a\",\"type\":\"scene\",\"bg\":\"covers/cover_bloodforge.webp\",\"faction\":\"reaver\",\"first\":true," + t + "},"
            + "{\"id\":\"b\",\"type\":\"ship\",\"fg\":\"covers/mantis_angle1.webp\",\"bg\":\"loading/bg_spartan.webp\",\"faction\":\"spartan\",\"unlock\":\"owned\",\"ship\":\"mantis\"," + t + "},"
            + "{\"id\":\"c\",\"type\":\"tip\",\"seconds\":7," + t + "},"
            + "{\"id\":\"d\",\"type\":\"ship\",\"fg\":\"covers/missing.webp\",\"faction\":\"spartan\"," + t + "},"          // file not in a pack
            + "{\"id\":\"e\",\"type\":\"scene\",\"bg\":\"modart/x.webp\",\"faction\":\"reaver\"," + t + "},"                // outside loading/ and covers/
            + "{\"id\":\"f\",\"type\":\"scene\",\"bg\":\"covers/cover_bloodforge.webp\",\"faction\":\"pirates\"," + t + "}," // unknown faction
            + "{\"id\":\"g\",\"type\":\"tip\",\"title\":{\"en\":\"T\"},\"lore\":{\"en\":\"L\",\"es\":\"L\"}},"               // no Spanish title
            + "{\"id\":\"Bad\",\"type\":\"tip\"," + t + "},"                                                                  // bad id
            + "{\"id\":\"h\",\"type\":\"video\"," + t + "},"                                                                  // unknown type
            + "{\"id\":\"i\",\"type\":\"tip\",\"seconds\":99," + t + "},"                                                     // seconds out of range
            + "{\"id\":\"j\",\"type\":\"tip\",\"unlock\":\"stage5\"," + t + "},"                                              // stage5 without a ship
            + "{\"id\":\"a\",\"type\":\"tip\"," + t + "},"                                                                    // duplicate id
            + "7]}";
        java.util.List<ModSlides.Slide> all = ModSlides.parse(json, files);
        check(all.size() == 3 && all.get(0).id.equals("a") && all.get(1).id.equals("b") && all.get(2).id.equals("c")
            && all.get(2).seconds == 7 && all.get(0).seconds == 6, "slides: only valid rows, file order " + all.size());
        check(ModSlides.parse("not json", files).isEmpty() && ModSlides.parse(null, files).isEmpty()
            && ModSlides.parse("{\"slides\":{}}", files).isEmpty(), "slides: damaged file = none");
        check(ModContent.safeName(ModSlides.SEQUENCE) && ModContent.safeName("loading/bg_reaver.webp")
            && !ModContent.safeName("loading/a/b.webp") && !ModContent.safeName("loading/x.png"), "slides: pack paths");
        // unlocks: no save hides owned/stage5, never unlocks them
        check(ModSlides.visible(all, null).size() == 2, "slides: no pilot hides owned");
        ModSlides.Pilot mantis3 = new ModSlides.Pilot() { public int stage(String art) { return "mantis".equals(art) ? 3 : -1; } };
        check(ModSlides.visible(all, mantis3).size() == 3, "slides: owned hull shows");
        // order: first boot shows "first" rows first, then each once before any repeats
        java.util.HashSet<String> seen = new java.util.HashSet<String>();
        java.util.Random rng = new java.util.Random(5);
        ModSlides.Slide s = ModSlides.next(all, true, seen, null, rng);
        check(s.id.equals("a"), "slides: first boot starts with first");
        java.util.HashSet<String> round = new java.util.HashSet<String>();
        round.add(s.id);
        for (int i = 0; i < 2; i++) { s = ModSlides.next(all, true, seen, s, rng); round.add(s.id); }
        check(round.size() == 3, "slides: no repeat until all seen");
        ModSlides.Slide again = ModSlides.next(all, false, seen, s, rng);
        check(again != s && seen.size() == 1, "slides: new round, never the slide just shown");
        check(ModSlides.join(ModSlides.split("b,a,,c")).equals("a,b,c"), "slides: seen list round trip");
    }

    /** v99: the page time follows the video, whatever the wall clock says. */
    static void follow() {
        int end = ModBriefing.duration(true), stall = ModBriefing.Follow.STALL_MS;
        check(ModBriefing.HANDOVER_MS != end && ModBriefing.HANDOVER_MS != ModBriefing.duration(false)
            && ModBriefing.HANDOVER_MS >= 3000 && ModBriefing.HANDOVER_MS <= 10000, "handover timeout");
        // A slow device plays at 0.4x: 55 s of wall time, never cut, captions in step with the picture.
        ModBriefing.Follow f = new ModBriefing.Follow();
        int ms = 0, wall = 0;
        for (int at = 0; at < end; at += 40, wall += 100) {
            ms = f.step(ms, 100, at, end);
            check(ms == at && ModBriefing.scene(true, ms) == ModBriefing.scene(true, at), "slow video " + at);
        }
        check(wall > 2 * end && ms < end, "only completion ends the page");
        check(f.step(ms, 32, end + 500, end) == end - 1, "position past the end");
        // Slides ran for 1.4 s before the video opened at 0: the page time never goes back.
        f = new ModBriefing.Follow();
        check(f.step(1400, 32, 0, end) == 1400 && f.step(1400, 32, 900, end) == 1400
            && f.step(1400, 32, 1450, end) == 1450, "late start");
        // Frozen decoder: given up after STALL_MS on screen, short hiccups are fine.
        f = new ModBriefing.Follow();
        check(f.step(0, 100, 5000, end) == 5000, "running");
        for (int t = 100; t < stall; t += 100) check(f.step(5000, 100, 5000, end) == 5000, "hiccup " + t);
        check(f.step(5000, 100, 5001, end) == 5001, "recovers");
        int waited = 0;
        while (f.step(5001, 100, 5001, end) >= 0) waited += 100;
        check(waited == stall - 100, "stall guard " + waited);
        // Back from the background the video opens again at the key frame before the last position.
        f = new ModBriefing.Follow();
        ms = f.step(0, 32, 9000, end);
        for (int t = 0; t < 2000; t += 100) ms = f.step(ms, 100, 0, end); // surface still opening
        f.restart();
        for (int at = 8000; at <= 12000; at += 100) {
            ms = f.step(ms, 100, at, end);
            check(ms == Math.max(9000, at), "resume " + at);
        }
    }

    public static void main(String[] args) throws Exception {
        follow();
        slides();
        activationHandoff();
        settlement();
        weeklyStock();
        check(ModActivation.matches("x","x",false,false) && ModActivation.matches("","",false,false)
            && !ModActivation.matches("x","y",false,false) && !ModActivation.matches(null,"",false,false)
            && !ModActivation.matches("x","x",true,false) && !ModActivation.matches("x","x",false,true), "activation");
        java.util.HashSet<String> seen = new java.util.HashSet<String>();
        for (int d = 0; d < 28; d++) {
            String offer = ModMarket.sku(d);
            check(seen.add(offer) && ModMarket.matches(offer,false,false,d,30000,1)
                && !ModMarket.matches(offer,false,false,d+1,30000,1)
                && !ModMarket.matches("energyCell",false,false,d,30000,20), "daily stock");
        }
        check(ModMarket.period(4*86400000L-1,true) == 0 && ModMarket.period(4*86400000L,true) == 1
            && ModMarket.period(10*86400000L,true) == 1, "Monday UTC");
        check(ModMarket.due(30000,false) == 27000 && ModMarket.due(600000,false) == 540000
            && ModMarket.due(4,true) == 19 && ModMarket.due(5,true) == 19
            && !ModMarket.matches("gear",true,true,1,5,3) && !ModMarket.matches("gear",false,true,1,5,10)
            && ModMarket.quantity(0,true) == 0 && ModMarket.quantity(Integer.MAX_VALUE,true) == 0, "integer currency");
        check(ModContent.safeName(ModCovers.INDEX) && !ModCovers.slot(ModCovers.INDEX)
            && ModCovers.slot("covers/mantis_angle3.webp") && !ModCovers.slot("covers/foo/a.webp"), "cover slots");
        ModCovers catalog = new ModCovers();
        ModScene leviathan = ModScene.ALL[1], throne = ModScene.ALL[2];
        catalog.items.add(new ModCovers.Item(leviathan,"model_leviathan",null,false));
        catalog.items.add(new ModCovers.Item(throne,"cover_throne",throne.file(),true));
        check(catalog.loading(leviathan) == null, "locked preload falls back to model");
        ModCovers.Item wide = new ModCovers.Item(leviathan,"cover_leviathan",leviathan.file(),true);
        catalog.items.add(wide);
        check(catalog.loading(leviathan) == wide, "preload matches ship and scene");
        check(!ModCovers.allowed(false,false,false,5,"2d","owned")
            && !ModCovers.allowed(true,true,false,5,"2d","owned")
            && !ModCovers.allowed(true,false,true,4,"3d","owned")
            && ModCovers.allowed(true,false,true,5,"3d","owned_s5")
            && ModCovers.allowed(true,false,true,1,"2d","owned")
            && !ModCovers.allowed(true,false,false,5,"3d","boot"), "cover gates");
        java.util.Calendar date = new java.util.GregorianCalendar(2026, 11, 31, 23, 59);
        int day = ModNotice.day(date);
        date.add(java.util.Calendar.MINUTE, 1);
        check(day != ModNotice.day(date), "notice reset at local midnight");
        check(ModLaunch.OFFLINE_MS == 6000 && ModScene.ALL.length >= 10, "boot");
        for (ModScene scene : ModScene.ALL)
            check(ModContent.safeName(scene.file()) && scene.tint() != 0 && !scene.en.equals(scene.es), scene.art);
        check(ModCapitalData.mounts("reaver").length == 16 && !ModContent.safeName("covers/../a.webp"), "mounts");
        check(ModLaunch.SPLASH == 2000 && !ModLaunch.skippable(999) && ModLaunch.skippable(1000), "splash");
        check(ModLaunchArt.red(0xffc02018) && !ModLaunchArt.red(0xff707070)
            && !ModLaunchArt.red(0x00ff0000) && ModContent.safeName("ui/splash_emblem.webp"), "emblem");
        ModUpdate.transferring = true;
        ModUpdate.pauseTransfer();
        check(ModUpdate.pauseDownload, "can pause before commit");
        ModUpdate.transferring = ModUpdate.pauseDownload = false;
        ModUpdate.pauseTransfer();
        check(!ModUpdate.pauseDownload, "cannot pause chain write");
        check(ModLaunch.insufficient(99,100) && !ModLaunch.insufficient(100,100)
            && !ModLaunch.insufficient(-1,100), "low storage only");
        check(ModLaunch.percent(70,128) == 54 && ModLaunch.percent(0,0) == 0, "progress");
        int prelude = ModBriefing.duration(false);
        check(prelude >= 12000 && prelude <= 15000 && prelude == 13500, "prelude runtime");
        check(ModBriefing.scene(false, 4499) == 0 && ModBriefing.scene(false, 4500) == 1
                && ModBriefing.scene(false, 8999) == 1 && ModBriefing.scene(false, 9000) == 2
                && ModBriefing.scene(false, prelude - 1) == 2, "prelude");
        check(ModBriefing.duration(true) == 22000 && ModBriefing.scene(true, 17999) == 5
                && ModBriefing.scene(true, 18000) == 6 && ModBriefing.scene(true, 21999) == 6, "recovery");
        check(ModContent.safeName(ModBriefing.PRE) && ModContent.safeName(ModBriefing.LOSS)
                && !ModContent.safeName("video/other.mp4") && !ModContent.safeName("modart/foo.mp4"), "video slots");
        ModEntry.hold = true;
        check(ModIntro.dt(40) == 0 && ModIntro.touch(null), "launch inputs");
        ModEntry.finish();
        check(!ModIntro.touch(null), "released");
        java.io.File save = java.io.File.createTempFile("inventory", null);
        String json = "{\"content\":{\"a\":{\"q\":3}},\"credit\":120}";
        String[] bodies = {json, json.substring(0, 20), ""};
        for (int i = 0; i < bodies.length; i++) {
            java.io.FileOutputStream out = new java.io.FileOutputStream(save);
            out.write(bodies[i].getBytes("UTF-8")); out.close();
            check(ModActivation.whole(save) == (i == 0), "save read-back " + i);
        }
        java.io.FileOutputStream full = new java.io.FileOutputStream(save);
        full.write(json.getBytes("UTF-8")); full.close();
        check(ModActivation.written(save), "new save accepted");
        check(ModActivation.age(save) && !ModActivation.written(save), "save that never opened the file refused");
        full = new java.io.FileOutputStream(save);
        full.write(json.getBytes("UTF-8")); full.close();
        check(ModActivation.written(save), "rewritten save accepted");
        save.delete();
        check(!ModActivation.whole(save), "missing save");
        check(ModActivation.age(save), "first save has no old file");
        System.out.println("VLAUNCH VALUES-OK");
    }
}
