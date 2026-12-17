package fr.testudo.spacecorsair.mod;

/** Desktop checks for the launch gates and pack contract. */
public final class VLaunch {
    static void check(boolean b, String label) { if (!b) throw new AssertionError(label); }
    public static void main(String[] args) {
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
        check(ModBriefing.scene(false, 4499) == 0 && ModBriefing.scene(false, 4500) == 1
                && ModBriefing.scene(false, 13499) == 2, "prelude");
        check(ModBriefing.scene(true, 17999) == 5 && ModBriefing.scene(true, 21999) == 6, "recovery");
        check(ModContent.safeName(ModBriefing.PRE) && ModContent.safeName(ModBriefing.LOSS)
                && !ModContent.safeName("video/other.mp4") && !ModContent.safeName("modart/foo.mp4"), "video slots");
        ModEntry.hold = true;
        check(ModIntro.dt(40) == 0 && ModIntro.touch(null), "launch inputs");
        ModEntry.finish();
        check(!ModIntro.touch(null), "released");
        System.out.println("VLAUNCH VALUES-OK");
    }
}
