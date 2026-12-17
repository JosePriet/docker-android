package fr.testudo.spacecorsair.mod;

/** Desktop checks for the launch gates and pack contract. */
public final class VLaunch {
    static void check(boolean b, String label) { if (!b) throw new AssertionError(label); }
    public static void main(String[] args) {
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
