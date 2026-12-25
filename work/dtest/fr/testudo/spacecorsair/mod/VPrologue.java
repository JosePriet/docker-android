package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.engine.Vector2;

/** v95 scripted fight. Deterministic movement and worst-case damage envelope, no Android UI. */
public final class VPrologue {
    static void check(boolean ok, String name) {
        if (!ok) throw new AssertionError(name);
    }

    public static void main(String[] args) {
        check(ModPrologue.FIGHT_MS == 120000 && ModPrologue.BOSS_FLOOR == .12f
            && ModPrologue.DEATH_HULL == .10f, "owner thresholds");
        check(ModTitanAI.RAM_GAP == 20000 && ModTitanAI.WINDUP == 1500, "warning and cooldown");
        for (int dt : new int[] {10, 16, 33, 100}) {
            Vector2 pos = new Vector2(), target = new Vector2(3000, 0), velocity = new Vector2();
            ModTitanAI.T s = new ModTitanAI.T();
            for (int t = 0; t < 20000; t += dt) {
                velocity.set(9, 9); // simulate pursuit trying to override the scripted velocity
                ModTitanAI.approach(pos, target, velocity, s, dt);
                check(velocity.x <= 1.101f && velocity.y == 0, "cruise cap");
                pos.add(velocity.x * dt / 10f, 0);
            }
            check(Math.abs(target.x - pos.x - 1750) < 30, "brakes at standoff");
            s.p2.set(1, 0);
            target.set(0, 3000); // dodge sideways after the lane lights
            float travel = 0;
            for (s.act2 = ModTitanAI.WINDUP + ModTitanAI.DASH; s.act2 > 0; s.act2 -= dt) {
                ModTitanAI.approach(pos, target, velocity, s, dt);
                check(velocity.y == 0 && (s.act2 <= ModTitanAI.DASH || velocity.x == 0), "locked lane");
                travel += velocity.x * dt / 10f;
            }
            check(Math.abs(travel - 1224) <= dt * .34f + .01f, "ram travel");
            float radius = ModCapitals.SIZE * .45f;
            check(1750 - travel + dt * .34f < radius, "stationary pilot inside contact before dash ends");
            check(Math.hypot(1750 - travel, 750) > radius, "lateral dodge clears the contact radius");
            float budget = ModPrologue.BURST, hull = 1f;
            int elapsed = 0;
            while (hull > ModPrologue.DEATH_HULL && elapsed < ModPrologue.FIGHT_MS) {
                hull -= budget; // enough post-shield damage every frame to exhaust the entire allowance
                budget = ModPrologue.refill(0, dt);
                elapsed += dt;
            }
            check(elapsed >= 89000 && elapsed < 90000, "continuous fire can still end the fight");
            System.out.println("dt=" + dt + " ram=" + travel + " saturated hull loss ms=" + elapsed);
        }
        check(ModPrologue.refill(.04f, 5000) == ModPrologue.BURST, "no stored damage after kiting");
        check(ModPrologue.refill(.01f, 0) == .01f, "paused");
        check(!ModIntro.holdDialog(null, 0, 0, 0, 0, false, null), "Genesis normally free");
        ModPrologue.replay();
        check(ModIntro.holdDialog(null, 0, 0, 0, 0, false, null) && !ModIntro.touch(null)
            && !ModPrologue.blockSave(), "menu remains usable until briefing is visible");
        check(!ModPrologue.expired(2999, false) && ModPrologue.expired(3000, false)
            && !ModPrologue.expired(5999, true) && ModPrologue.expired(6000, true), "retry and fallback");
        // Handover: the launch panel stays up until the bay itself has been drawn.
        check(ModPrologue.entering() && !ModPrologue.onScreen(), "accepted (no UI here), fight still loading");
        ModPrologue.active = true;
        for (int i = 0; i < 5; i++) ModPrologue.draw(null);
        check(!ModPrologue.onScreen(), "old sector frames do not count");
        check(ModPrologue.holding() && ModIntro.dt(40) == 0 && ModIntro.touch(null), "fight stands still while loading");
        ModPrologue.bayFrames = 0; // enter() after the level swap
        ModPrologue.draw(null);
        ModPrologue.draw(null);
        check(!ModPrologue.onScreen() && ModIntro.dt(40) == 0, "second bay frame not shown yet");
        ModPrologue.draw(null);
        check(ModPrologue.onScreen() && !ModPrologue.holding() && !ModIntro.touch(null), "bay on screen, controls live");
        for (int i = 0; i < 5; i++) ModPrologue.draw(null);
        check(ModPrologue.onScreen() && ModPrologue.bayFrames == 3, "count stops");
        ModPrologue.active = false;
        check(!ModPrologue.onScreen() && !ModPrologue.holding(), "no fight, no handover");
        System.out.println("VPROLOGUE VALUES-OK");
    }
}
