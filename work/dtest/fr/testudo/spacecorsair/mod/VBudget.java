package fr.testudo.spacecorsair.mod;

/**
 * FX batch 0 (owner pick 13 B, 2026-12-14) JVM checks: on-screen additive area, the cap rule (cosmetic layers only, soft
 * glows first) and the frame-rate load ladder. Ends with VBUD VALUES-OK.
 */
public class VBudget {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VBudget " : "FAIL VBudget ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-2f; }

    public static void main(String[] a) {
        // view 2000 x 1000 world units centred on (100, 50)
        ModFx.viewCx = 100; ModFx.viewCy = 50; ModFx.viewHw = 1000; ModFx.viewHh = 500; ModFx.viewArea = 4 * 1000 * 500;
        is("inside sprite = its area", near(ModFx.visibleArea(100, 50, 200, 100, false), 20000));
        is("off-screen sprite costs nothing", ModFx.visibleArea(5000, 50, 200, 200, false) == 0);
        is("half off the right edge", near(ModFx.visibleArea(1100, 50, 200, 200, false), 100 * 200));
        is("huge sprite clipped to the screen", near(ModFx.visibleArea(100, 50, 1e6f, 1e6f, false), 2000 * 1000));
        is("relative coords centre on 0,0", near(ModFx.visibleArea(0, 0, 200, 200, true), 40000));
        ModFx.viewArea = 0;
        is("unknown view: no meter", ModFx.visibleArea(0, 0, 200, 200, false) == 0);
        ModFx.viewArea = 4 * 1000 * 500;

        float scr = 4 * 1000 * 500, cap = scr * ModVfx.CAP_SCREENS, soft = scr * ModVfx.SOFT_SCREENS;
        is("cap about 3 screens, soft below it", near(ModVfx.CAP_SCREENS, 3f) && ModVfx.SOFT_SCREENS < ModVfx.CAP_SCREENS);
        is("loaded cap tighter", ModVfx.CAP_LOADED < ModVfx.CAP_SCREENS && ModVfx.SOFT_LOADED < ModVfx.CAP_LOADED);
        is("essential layer never dropped", ModFx.capVerdict(cap * 2, scr, cap, soft, false, true) == ModFx.DRAW);
        is("cosmetic under soft drawn", ModFx.capVerdict(0, scr, cap, soft, true, true) == ModFx.DRAW);
        is("soft glow dropped past soft", ModFx.capVerdict(soft, 10, cap, soft, true, true) == ModFx.SOFT_DROP);
        is("non-glow cosmetic kept past soft", ModFx.capVerdict(soft, 10, cap, soft, true, false) == ModFx.DRAW);
        is("cosmetic dropped past cap", ModFx.capVerdict(cap, 10, cap, soft, true, false) == ModFx.CAP_DROP);
        is("off-screen cosmetic drawn (no cost)", ModFx.capVerdict(cap * 5, 0, cap, soft, true, true) == ModFx.DRAW);

        // load ladder: 2 slow windows to step up, 3 good windows to step down one
        is("starts at no load", ModVfx.pressure() == 0);
        ModVfx.loadStep(40);
        is("one slow window is not enough", ModVfx.pressure() == 0);
        ModVfx.loadStep(40);
        is("two windows under 45 fps: Large-only layers off", ModVfx.pressure() == 1);
        ModVfx.loadStep(25); ModVfx.loadStep(25);
        is("two windows under 30 fps: tighter cap", ModVfx.pressure() == 2);
        ModVfx.loadStep(47);
        is("between lines holds", ModVfx.pressure() == 2);
        ModVfx.loadStep(58); ModVfx.loadStep(58);
        is("two good windows not enough", ModVfx.pressure() == 2);
        ModVfx.loadStep(58);
        is("three good windows: one step back", ModVfx.pressure() == 1);
        ModVfx.loadStep(58); ModVfx.loadStep(40); ModVfx.loadStep(58); ModVfx.loadStep(58);
        is("a slow window resets the good count", ModVfx.pressure() == 1);
        ModVfx.loadStep(58);
        is("back to no load", ModVfx.pressure() == 0);

        // a frame whose additive layers passed the soft line drops the Large-only layers on the next frame
        ModFx.addArea = soft * 1.1f;
        ModFx.viewArea = scr;
        is("meter reads screens", near(ModFx.addScreens(), ModVfx.SOFT_SCREENS * 1.1f));

        System.out.println(bad == 0 ? "VBUD VALUES-OK" : "VBUD FAILED " + bad);
        if (bad != 0) System.exit(1);
    }
}
