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

    /** Owner caps (2026-11-03): one shot takes 7 / 10% of a titan, 10 / 15% of a flagship. They were never reached: not in the target list. */
    static void checkFlagships() throws Exception {
        Element foe = new ModWreck(), pirate = new ModWreck();
        foe.isPlayer = true;
        Element hostile = flagship(false, foe), police = flagship(true, null), gone = flagship(true, null), calm = flagship(false, null);
        Element busy = flagship(false, pirate);
        gone.removed = true;
        java.util.List<Element> out = new java.util.ArrayList<Element>();
        ModCapitals.hostilesInto(java.util.Arrays.asList(foe, hostile, police, gone, calm, busy), out);
        is("doomsday spares a flagship that fights pirates", !out.contains(busy));
        is("doomsday targets: hostile flagship and police titan", out.contains(hostile) && out.contains(police));
        is("doomsday spares neutral and removed flagships, and wrecks", out.size() == 2);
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
