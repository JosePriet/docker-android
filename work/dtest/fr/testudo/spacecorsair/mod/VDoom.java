package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.Element;
import fr.testudo.spacecorsair.business.player.PlayerShip;

/**
 * v90 doomsday JVM checks (owner 2026-12-16): the X-0 cone (thin at the muzzle, ~90% of the span at full width), the lance
 * hit test that the drawn beam shares, which world objects a doomsday breaks, and that the lethal hit outlasts the worst
 * level mitigation. Ends with VDOOM VALUES-OK.
 */
public class VDoom {
    static int bad = 0;
    static void is(String n, boolean ok) { if (!ok) bad++; System.out.println((ok ? "ok VDoom " : "FAIL VDoom ") + n); }
    static boolean near(float a, float b) { return Math.abs(a - b) < 1e-3f; }

    public static void main(String[] a) throws Exception {
        checkForms();
        float span = 1000f, grow = ModTitan.growLen(ModTitan.DEV), reach = grow / ModTitan.CONE_GROW;
        is("X-0 reaches full width 520 units out (20% of 2600)", near(grow, 520f));
        is("other lances keep a straight band", ModTitan.growLen(ModTitan.LEVIATHAN) == 0 && ModTitan.growLen(ModTitan.THRONE) == 0);
        is("muzzle 4% of span", near(2 * ModTitan.coneHalf(span, 0, grow), 40f));
        is("half way up the growth ~47%", near(2 * ModTitan.coneHalf(span, grow / 2, grow), 470f));
        is("full width 90% of span", near(2 * ModTitan.coneHalf(span, grow, grow), 900f));
        is("holds full width to the end", near(2 * ModTitan.coneHalf(span, reach, grow), 900f));
        is("never wider than the span", 2 * ModTitan.coneHalf(span, 1e9f, grow) < span);
        is("behind the muzzle stays thin", near(2 * ModTitan.coneHalf(span, -50, grow), 40f));

        float h0 = ModTitan.coneHalf(span, 0, grow), h1 = ModTitan.coneHalf(span, grow, grow);
        // beam points up the screen: (0, -1)
        is("on axis near the muzzle", ModTitan.inLance(0, -10, 0, -1, 5, reach, h0, h1, grow));
        is("off axis near the muzzle misses (thin start)", !ModTitan.inLance(200, -50, 0, -1, 10, reach, h0, h1, grow));
        is("same offset far out hits (wide end)", ModTitan.inLance(200, -grow, 0, -1, 10, reach, h0, h1, grow));
        is("edge of the full width hits", ModTitan.inLance(449, -reach * 0.9f, 0, -1, 0, reach, h0, h1, grow));
        is("outside the full width misses", !ModTitan.inLance(470, -reach * 0.9f, 0, -1, 10, reach, h0, h1, grow));
        is("radius counts", ModTitan.inLance(470, -reach * 0.9f, 0, -1, 30, reach, h0, h1, grow));
        is("past the reach misses", !ModTitan.inLance(0, -(reach + 100), 0, -1, 10, reach, h0, h1, grow));
        is("behind the ship misses", !ModTitan.inLance(0, 200, 0, -1, 10, reach, h0, h1, grow));
        is("straight band (Leviathan) same width everywhere",
            ModTitan.inLance(299, -10, 0, -1, 0, 2800, 300, 300, 0) && ModTitan.inLance(299, -2700, 0, -1, 0, 2800, 300, 300, 0)
            && !ModTitan.inLance(320, -2700, 0, -1, 10, 2800, 300, 300, 0));
        // v50 (Astra v49 #6): the band keeps the pre-v90 end caps: centre past the reach misses even if its radius overlaps,
        // square corners count (edge padded by radius at the far end and just behind the muzzle)
        is("straight band: centre past reach misses", !ModTitan.inLance(0, -2810, 0, -1, 40, 2800, 300, 300, 0));
        is("straight band: far corner hits", ModTitan.inLance(330, -2800, 0, -1, 40, 2800, 300, 300, 0));
        is("straight band: corner behind muzzle hits", ModTitan.inLance(330, 30, 0, -1, 40, 2800, 300, 300, 0));
        is("straight band: behind radius misses", !ModTitan.inLance(0, 50, 0, -1, 40, 2800, 300, 300, 0));
        // Astra review boundary cases (X-0 span 949.2, asteroid radius 26.5): exact circle vs cone polygon
        float xs = 949.2f, xh0 = ModTitan.coneHalf(xs, 0, grow), xh1 = ModTitan.coneHalf(xs, grow, grow);
        is("circle overlapping the sloped edge hits", ModTitan.inLance(254, -260, 0, -1, 26.5f, reach, xh0, xh1, grow));
        is("circle past the far corner misses", !ModTitan.inLance(447, -2620, 0, -1, 26.5f, reach, xh0, xh1, grow));
        is("circle touching the far end cap hits", ModTitan.inLance(0, -(reach + 20), 0, -1, 26.5f, reach, xh0, xh1, grow));
        is("circle behind the muzzle touching it hits", ModTitan.inLance(0, 20, 0, -1, 26.5f, reach, xh0, xh1, grow));
        float s = (float) Math.sqrt(0.5);
        is("rotated beam (45 deg)", ModTitan.inLance(grow * s, -grow * s, s, -s, 5, reach, h0, h1, grow)
            && !ModTitan.inLance(-grow * s, -grow * s, s, -s, 5, reach, h0, h1, grow));

        // what a doomsday breaks: built without the engine where the class allows it
        is("null is not breakable", !ModTitan.breakable(null));
        check("asteroid", "fr.testudo.spacecorsair.business.world.Asteroid", true);
        check("big asteroid", "fr.testudo.spacecorsair.business.world.BigAsteroid", true);
        check("gold asteroid", "fr.testudo.spacecorsair.business.world.GoldAsteroid", true);
        check("ruby asteroid", "fr.testudo.spacecorsair.business.world.RubyAsteroid", true);
        check("malachite asteroid", "fr.testudo.spacecorsair.business.world.MalachiteAsteroid", true);
        check("Albatros wreck", "fr.testudo.spacecorsair.business.world.EpaveAlbatros", true);
        check("mine", "fr.testudo.spacecorsair.business.world.Mine", true);
        check("reprogramable mine", "fr.testudo.spacecorsair.business.world.ReprogramableMine", true);
        check("portal", "fr.testudo.spacecorsair.business.world.Portal", false);
        ModWreck w = new ModWreck();
        is("wreck piece breakable", ModTitan.breakable(w));
        w.visualOnly = true;
        is("visual-only debris skipped", !ModTitan.breakable(w));
        w.visualOnly = false;
        w.invincible = true;
        is("invincible prop skipped", !ModTitan.breakable(w));
        w.invincible = false;
        w.removed = true;
        is("removed skipped", !ModTitan.breakable(w));

        // lethal: worst level mitigation is 4% (6+ levels under), then up to ~70% more in cuts; still more than hull + shields
        w.removed = false;
        w.life = 2e6f; w.maxLife = 2e6f;
        float worst = ModTitan.lethal(w) * 0.04f * 0.3f;
        is("lethal outlasts mitigation", worst > w.maxLife * 2);
        w.life = 0; w.maxLife = 0;
        is("lethal floor", ModTitan.lethal(w) >= 1e5f);
        float mit = fr.testudo.spacecorsair.business.player.XpBuilder.getMitigedDamage(1, 40, ModTitan.lethal(enemyHp(500000f)));
        is("game mitigation at 39 levels under still kills 500k", mit > 1e6f);

        // the % cap is split over the ticks each doomsday really fires (was 22 for all: the nova stopped at 14/22 of its cap)
        is("shot ticks: Leviathan 22, other lances 20, nova 14, X-0 15", ModTitan.shotTicks(ModTitan.LEVIATHAN, true) == 22
            && ModTitan.shotTicks(ModTitan.LEVIATHAN, false) == 20 && ModTitan.shotTicks(ModTitan.THRONE, false) == 14
            && ModTitan.shotTicks(ModTitan.DEV, false) == 15);
        checkFlagships();
        System.out.println(bad == 0 ? "VDOOM VALUES-OK" : "VDOOM FAILED " + bad);
        if (bad != 0) System.exit(1);
    }

    static fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip flagship(boolean police, Element chased) throws Exception {
        java.lang.reflect.Field u = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip g = (fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip)
            ((sun.misc.Unsafe) u.get(null)).allocateInstance(fr.testudo.spacecorsair.business.world.civil.GuardianCivilShip.class);
        ModCapitals.Cap c = new ModCapitals.Cap();
        c.f = ModCapitals.FACTIONS[0];
        c.police = police;
        ModCapitals.caps.put(g, c);
        g.chasseTarget = chased;
        g.maxLife = g.life = 1000000f;
        return g;
    }

    @SuppressWarnings("unchecked")
    static <T> T raw(Class<T> c) throws Exception {
        java.lang.reflect.Field u = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        return (T) ((sun.misc.Unsafe) u.get(null)).allocateInstance(c);
    }

    static fr.testudo.spacecorsair.business.world.civil.PoliceShip patrol(Element chased, fr.testudo.spacecorsair.business.world.civil.CivilState st) throws Exception {
        fr.testudo.spacecorsair.business.world.civil.PoliceShip p = raw(fr.testudo.spacecorsair.business.world.civil.PoliceShip.class);
        p.chasseTarget = chased;
        p.curState = st;
        p.maxLife = p.life = 10000f;
        return p;
    }

    /** Owner 2026-12-28: enemies and ships fighting the player take the full doomsday, everything else 85% less, allies nothing. */
    static void checkFlagships() throws Exception {
        final int NONE = ModDoom.NONE, FOE = ModDoom.FOE, SPARED = ModDoom.SPARED;
        fr.testudo.spacecorsair.business.world.civil.CivilState hunt = fr.testudo.spacecorsair.business.world.civil.CivilState.ATTACK_TARGET,
            flee = fr.testudo.spacecorsair.business.world.civil.CivilState.ESCAPE;
        Element foe = new ModWreck(), pirate = new ModWreck();
        foe.isPlayer = true;
        Element hostile = flagship(false, foe), police = flagship(true, null), gone = flagship(true, null), calm = flagship(false, null);
        Element busy = flagship(false, pirate);
        gone.removed = true;
        is("hostile flagship and police titan: full", ModDoom.kind(hostile) == FOE && ModDoom.kind(police) == FOE);
        is("neutral flagship and one fighting pirates: 85% less", ModDoom.kind(calm) == SPARED && ModDoom.kind(busy) == SPARED);
        is("player, removed ships and wrecks are not ship targets", ModDoom.kind(foe) == NONE && ModDoom.kind(gone) == NONE && ModDoom.kind(pirate) == NONE);
        fr.testudo.spacecorsair.business.world.civil.PoliceShip idle = patrol(null, null);
        is("neutral patrol: 85% less", ModDoom.kind(idle) == SPARED);
        is("patrol fighting the player: full", ModDoom.kind(patrol(foe, hunt)) == FOE);
        is("patrol fighting pirates or fleeing: 85% less", ModDoom.kind(patrol(pirate, hunt)) == SPARED && ModDoom.kind(patrol(foe, flee)) == SPARED);
        fr.testudo.spacecorsair.business.ennemis.TaupeShip mole = raw(fr.testudo.spacecorsair.business.ennemis.TaupeShip.class);
        is("surfaced mole: full", ModDoom.kind(mole) == FOE);
        mole.isHiddenMode = true;
        is("burrowed mole: 85% less", ModDoom.kind(mole) == SPARED);
        fr.testudo.spacecorsair.business.ennemis.RocketTourelle turret = raw(fr.testudo.spacecorsair.business.ennemis.RocketTourelle.class);
        turret.hidden = true;
        is("retracted rocket turret: full", ModDoom.kind(turret) == FOE);
        fr.testudo.spacecorsair.business.world.station.DestroyablePirateStation pir = raw(fr.testudo.spacecorsair.business.world.station.DestroyablePirateStation.class);
        pir.life = pir.maxLife = 5000;
        is("mission pirate station: 85% less", ModDoom.kind(pir) == SPARED);
        Element shop = raw(fr.testudo.spacecorsair.business.world.station.BasicTradeStation.class);
        java.lang.reflect.Field heat = ModPolice.class.getDeclaredField("heat");
        heat.setAccessible(true);
        ModDoom.Shot w = new ModDoom.Shot();
        java.util.List<Element> hitList = new java.util.ArrayList<Element>();
        w.start(1);
        w.targets(java.util.Arrays.asList(shop), hitList);
        is("normal station, player not wanted: immune", ModDoom.kind(shop) == NONE && hitList.isEmpty());
        heat.setInt(null, 5);
        w.targets(java.util.Arrays.asList(shop), hitList);
        is("wanted mid-shot: station still immune", hitList.isEmpty() && w.kindOf(shop) == NONE);
        w.start(2);
        w.targets(java.util.Arrays.asList(shop), hitList);
        is("wanted: next shot hits the station's own hull", hitList.size() == 1 && w.kindOf(shop) == ModDoom.STATION);
        is("wanted: pirate station still 85% less", ModDoom.kind(pir) == SPARED);
        heat.setInt(null, 0);

        // the status is fixed when the shot starts
        ModDoom.Shot s = new ModDoom.Shot();
        java.util.List<Element> out = new java.util.ArrayList<Element>();
        s.start(1);
        s.targets(java.util.Arrays.asList(foe, hostile, gone, calm, idle), out);
        is("target list: hostile, neutral and patrol", out.size() == 3 && out.contains(hostile) && out.contains(calm) && out.contains(idle));
        idle.chasseTarget = foe; idle.curState = hunt;
        s.targets(java.util.Arrays.asList(foe, hostile, gone, calm, idle), out);
        is("angered mid-shot: still 85% less", s.kindOf(idle) == SPARED);
        is("the whole first shot is an accident", s.accident(idle) && s.accident(idle));
        s.start(2);
        s.targets(java.util.Arrays.asList(foe, hostile, gone, calm, idle), out);
        is("next shot: full, and no longer an accident", s.kindOf(idle) == FOE && !s.accident(idle));

        // shares of one whole shot, first (accidental) shot: straight off the hull, not remembered as an attack
        idle.chasseTarget = null; idle.curState = null;
        is("patrol loses 15%", near(shot(idle, ModTitan.LEVIATHAN, true), 0.15f) && idle.damageRecievedByPlayer == 0);
        is("neutral flagship loses 1.5% (nova), 2.25% (Leviathan)", near(shot(calm, ModTitan.THRONE, false), 0.015f) && near(shot(calm, ModTitan.LEVIATHAN, true), 0.0225f));

        ModStationGuns.Hull h = new ModStationGuns.Hull();
        h.hit(ModStationGuns.DOOM_SHARE);
        is("station loses 15% and still fires", near(h.left, 0.85f) && !h.disabled);
        for (int i = 0; i < 9; i++) h.hit(ModStationGuns.DOOM_SHARE);
        is("station stops at 10%, disabled", near(h.left, 0.10f) && h.disabled);
        h.repair(ModStationGuns.REPAIR_DELAY_MS - 1000);
        is("no repair in the first 3 minutes", near(h.left, 0.10f));
        h.hit(0.01f);
        h.repair(ModStationGuns.REPAIR_DELAY_MS);
        is("another hit starts the 3 minutes again", near(h.left, 0.10f));
        h.repair(ModStationGuns.REPAIR_MS / 2);
        is("half repaired: still disabled", near(h.left, 0.60f) && h.disabled);
        h.repair(ModStationGuns.REPAIR_MS / 2);
        is("whole again after 5 minutes at most: fires", h.left == 1f && !h.disabled);

        // sector danger: level cap 3 -> 40
        is("turrets x1 at 2 and 3, x2 at 40", ModStationGuns.turretMult(2) == 1f && ModStationGuns.turretMult(3) == 1f && near(ModStationGuns.turretMult(40), 2f));
        is("full shot: 15% at 3, 7.5% at 40", near(ModStationGuns.doomShare(3), 0.15f) && near(ModStationGuns.doomShare(40), 0.075f));

        // players' ships resist turrets by class; enemies do not
        float last = 101;
        for (int c = ModShips.FRIGATE; c <= ModShips.TITAN; c++) {
            float d = ModStationGuns.resist(c, 100);
            is("class " + c + " takes less than the one below: " + d, d > 0 && d < last);
            last = d;
        }
        fr.testudo.spacecorsair.business.projectiles.EnergyBullet b = raw(fr.testudo.spacecorsair.business.projectiles.EnergyBullet.class);
        b.sender = shop;
        PlayerShip me = raw(PlayerShip.class);
        for (ModShips.Hull x : ModShips.HULLS) if (x != null && x.cls == ModShips.TITAN) me.shipSpec = x.spec;
        is("player titan takes 1/7 of a turret shot", near(ModStationGuns.damageIn(me, 700, b) / 1000, 0.1f));
        is("enemy takes all of it", ModStationGuns.damageIn(mole, 700, b) == 700);
        b.sender = hostile;
        is("other guns are not resisted", ModStationGuns.damageIn(me, 700, b) == 700);
    }

    /** Hull share lost to one whole shot by a non-hostile ship that was never hit before. */
    static float shot(Element e, int k, boolean seq) throws Exception {
        e.life = e.maxLife;
        ModDoom.Shot s = new ModDoom.Shot();
        s.start(7);
        java.util.Map<Element, Float> dealt = new java.util.HashMap<Element, Float>();
        fr.testudo.spacecorsair.business.projectiles.LaserBeam b = raw(fr.testudo.spacecorsair.business.projectiles.LaserBeam.class);
        for (int i = 0; i < ModTitan.shotTicks(k, seq) + 3; i++) ModTitan.sparedHit(e, k, b, dealt, seq, s);
        return 1 - e.life / e.maxLife;
    }

    /** Use the flown hull and real form lookup, including Genesis (level and stage zero). */
    static void checkForms() throws Exception {
        java.lang.reflect.Field u = sun.misc.Unsafe.class.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        PlayerShip ps = (PlayerShip) ((sun.misc.Unsafe) u.get(null)).allocateInstance(PlayerShip.class);
        ps.shipSpec = ModShips.HULLS[39].spec;
        java.lang.reflect.Field prefs = ModQol.class.getDeclaredField("prefs");
        prefs.setAccessible(true);
        Object saved = prefs.get(null);
        try {
            for (int form = 1; form <= ModX0.FORMS; form++) {
                final int f = form;
                prefs.set(null, java.lang.reflect.Proxy.newProxyInstance(VDoom.class.getClassLoader(),
                    new Class<?>[]{android.content.SharedPreferences.class},
                    (proxy, method, args) -> ModX0.PREF.equals(args[0]) ? f : args[1]));
                ModV38.setStage(ModShips.HULLS[39], ModX0.stageOf(f));
                int k = ModTitan.kind(ps);
                float span = ModTitan.span(ps);
                is("form " + f + " uses the DEV cone", ModX0.form() == f && k == ModTitan.DEV
                    && near(2 * ModTitan.beamHalfAt(ps, k, 0), span * 0.04f)
                    && near(2 * ModTitan.beamHalfAt(ps, k, 520), span * 0.90f));
                if (f == 1) is("Genesis fires from the base nose", ModX0.stageOf(f) == 0
                    && near(ModTitan.noseY(k, ps.shipSpec.drawableSize), -0.146f * ps.shipSpec.drawableSize));
            }
        } finally {
            prefs.set(null, saved);
            ModV38.setStage(ModShips.HULLS[39], 0);
        }
    }

    static Element enemyHp(float hp) {
        ModWreck e = new ModWreck();
        e.life = hp; e.maxLife = hp;
        return e;
    }

    static void check(String n, String cls, boolean want) {
        try {
            Element e = (Element) Class.forName(cls).getConstructor().newInstance();
            is(n + (want ? " breakable" : " not breakable"), ModTitan.breakable(e) == want);
        } catch (Throwable t) {
            // the class needs the engine to construct: check the type rule instead
            try {
                Class<?> c = Class.forName(cls);
                boolean typed = fr.testudo.spacecorsair.business.world.Asteroid.class.isAssignableFrom(c)
                    || fr.testudo.spacecorsair.business.world.Mine.class.isAssignableFrom(c);
                is(n + " type rule (no engine: " + t.getClass().getSimpleName() + ")", typed == want);
            } catch (Throwable t2) {
                is(n + " class missing " + t2, false);
            }
        }
    }
}
