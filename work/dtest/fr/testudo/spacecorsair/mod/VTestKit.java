package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.projectiles.LaserBeam;

/**
 * Dev test kit JVM checks: off on a normal save, no overkill, immortal dummy, doomsday share per shot, game-time DPS,
 * speed step cap, JSON shape. Ends with VTESTKIT VALUES-OK.
 */
public class VTestKit {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VTestKit " : "FAIL VTestKit ") + n); }
    static boolean near(double a, double b) { return Math.abs(a - b) < 0.01 * Math.max(1, Math.abs(b)); }

    static ModWreck ship(float hull) {
        ModWreck w = new ModWreck();
        w.invincible = false;
        w.removed = false;
        w.maxLife = w.life = hull;
        return w;
    }

    /** What Element.applyDamage does with the hooks. */
    static void hit(ModWreck e, float f, ModWreck from) {
        ModTestKit.damage(e, f, from, null);
        ModTestKit.guard(e, f);
        e.life = Math.max(0, e.life - f);
    }

    static void fresh() { ModTestKit.running = false; ModTestKit.target = null; ModTestKit.dummy = false; ModTestKit.clock += 100000; ModTestKit.reset(); }

    public static void main(String[] a) throws Exception {
        ModWreck me = ship(1000), foe = ship(1000), npc = ship(1000);
        me.isPlayer = true;
        ModTestMode.on = false;
        fresh();
        ModTestSpeed.speed = 4;
        hit(foe, 100, me);
        ModTestKit.taken(50);
        is("normal save: nothing counted", ModTestKit.dealt == 0 && ModTestKit.taken == 0 && ModTestKit.hits == 0);
        is("normal save: speed ignored", ModTestSpeed.scale(16) == 16);
        ModTestKit.target = foe; ModTestKit.dummy = true;
        foe.life = 10;
        ModTestKit.guard(foe, 100);
        is("normal save: nothing is kept alive", foe.life == 10);

        ModTestMode.on = true;
        fresh();
        is("speed 4", ModTestSpeed.scale(16) == 64);
        is("speed capped at the game's longest step", ModTestSpeed.scale(60) == 100 && ModTestSpeed.scale(100) == 100);
        is("frozen frame stays frozen", ModTestSpeed.scale(0) == 0);
        ModLan.connected = true;
        is("co-op: speed ignored", ModTestSpeed.scale(16) == 16);
        ModLan.connected = false;
        ModTestSpeed.speed = 1;

        foe = ship(1000);
        hit(foe, 100, me);
        hit(foe, 100, npc);
        is("only the player's hits count", near(ModTestKit.dealt, 100) && ModTestKit.hits == 1);
        hit(foe, 1e6f, me);
        is("no overkill", near(ModTestKit.dealt, 900) && foe.life == 0);
        hit(foe, 100, me);
        is("dead target ignored", near(ModTestKit.dealt, 900));

        fresh();
        ModWreck d = ship(1000);
        ModTestKit.target = d; ModTestKit.dummy = true;
        for (int i = 0; i < 50; i++) { hit(d, 90, me); if (d.life <= 0) break; }
        is("dummy outlives 4.5x its hull", d.life > 0 && near(ModTestKit.dealt, 4500));
        hit(d, 1e5f, me);
        is("dummy survives a lethal hit", d.life > 0 && d.life <= d.maxLife * 1.01f && ModTestKit.wouldKill == 1);
        is("lethal hit counts one hull", near(ModTestKit.dealt, 5500));

        boolean again = false;
        for (int i = 1; i < 2000; i++) { d.life = d.maxLife = 100003f * i / 7f; float was = d.life; hit(d, was * (2 + i % 98), me); again |= d.life < was; }
        is("a lethal hit never leaves the dummy below its old hull (rounding)", !again);
        fresh();
        ModTestKit.target = d;
        hit(foe = ship(1000), 100, me);
        ModTestKit.slice(me, foe, 70);
        is("with a target up nothing else counts", ModTestKit.dealt == 0 && ModTestKit.maxHitPct == 0 && ModTestKit.maxDoomPct == 0);

        fresh();
        ModTestKit.target = foe = ship(1000);
        hit(foe, 2000, me);
        is("killing the battle target is seen", ModTestKit.targetDown);
        ModTestKit.targetDown = false;

        fresh();
        foe = ship(1000);
        for (int i = 0; i < 22; i++) { ModTestKit.clock += 100; ModTestKit.slice(me, foe, 1000 * 0.07f / 22); }
        is("one doomsday shot = 7%", near(ModTestKit.maxDoomPct, 7));
        ModTestKit.clock += 10000;
        for (int i = 0; i < 22; i++) { ModTestKit.clock += 100; ModTestKit.slice(me, foe, 1000 * 0.07f / 22); }
        is("a second shot is not added to the first", near(ModTestKit.maxDoomPct, 7) && near(ModTestKit.doomPct, 7));

        fresh();
        foe = ship(1e7f);
        for (int i = 0; i < 100; i++) { hit(foe, 50, me); ModTestKit.clock += 100; }
        is("10 s of 500 DPS", near(ModTestKit.avg(), 500) && near(ModTestKit.secs(), 10));
        is("rolling DPS", Math.abs(ModTestKit.dps() - 500) <= 11);
        ModTestKit.clock += 6000;
        is("rolling DPS drops to 0", ModTestKit.dps() == 0);

        fresh();
        LaserBeam p = new LaserBeam();
        p.sender = me;
        ModTestKit.shield(foe, p, 300);
        p.sender = npc;
        ModTestKit.shield(foe, p, 300);
        is("shield absorption of the player's hits", near(ModTestKit.shield, 300));

        String q = ModTestKit.quote("a\"b\\c\nd");
        is("json text escaped", q.equals("\"a'b/c d\""));
        is("faction by key and index", ModTestKit.fi("helion") == 5 && ModTestKit.fi("0") == 0);
        boolean threw = false;
        try { ModTestKit.fi("9"); } catch (IllegalArgumentException e) { threw = true; }
        is("unknown faction refused", threw);
        is("a family name for every slot", ModTestKit.FAM.length == ModTestKit.byFam.length);
        System.out.println(bad == 0 ? "VTESTKIT VALUES-OK" : "VTESTKIT FAILED " + bad);
        if (bad > 0) System.exit(1);
    }
}
