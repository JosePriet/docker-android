package fr.testudo.spacecorsair.mod;

import fr.testudo.spacecorsair.business.ennemis.EnnemisSpec;
import fr.testudo.spacecorsair.business.ennemis.EnnemisSpecByLevel;
import fr.testudo.spacecorsair.business.loot.stuff.laser.LaserSpec;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumSet;
import java.util.List;
import java.util.Locale;

/** Paired B2-03 weapon tests. One full-health target, no wings, skills, regen or reinforcements.
 * Represent mounts by separate projectiles. Record one-shot and one-trigger kills independently. */
public final class PaceDuels extends Arena {
    enum Kind { BASIC, COUNTER, ELITE, POLICE, AEGIS, BASTION, MATRIARCH, GUARDIAN }
    static final int N = 256;
    final boolean moving, limitOpening, flagship, boss;
    final Ship foe;
    int barrels, mounts = 1, dealt, taken, triggers, inRange, exposed;
    float spread;

    PaceDuels(int pilot, int lv, Kind kind, int seed, boolean moving, boolean limitOpening) {
        super(Scene.PATROL, EnumSet.noneOf(Rule.class), seed, pilot);
        this.moving = moving;
        this.limitOpening = limitOpening;
        hostiles.clear();
        ally.hp = 0;
        player.hp = player.max;
        int family = pilot == 10 ? ModWeapons.ARTY : ModWeapons.RAIL;
        LaserSpec weapon = ModWeapons.SPECS[family][pilot == 10 ? 1 : 2];
        barrels = Math.max(1, hull.spec.canonCount);
        player.damage = weapon.damage * hull.dmg;
        player.speed = Math.abs(weapon.bulletSpeed);
        player.reload = Math.round(weapon.reload * hull.reload);
        if (pilot == 10) player.range = 1600;

        fighter(0, false); // keep the B2-03 spawn, aim RNG and initial heading
        foe = hostiles.get(0);
        flagship = kind == Kind.AEGIS || kind == Kind.BASTION;
        boolean police = kind == Kind.POLICE, elite = kind == Kind.ELITE || police;
        boolean guardian = kind == Kind.GUARDIAN;
        boss = guardian || kind == Kind.MATRIARCH;
        int stat = ModV34.statBase(pilot);
        int other = ModV34.statBase(lv) + (boss ? 300 : elite ? 150 : 0);
        player.damage *= ModV34.pilot(stat, other);
        int cls = guardian ? ModShips.BATTLESHIP : boss ? ModShips.CRUISER : ModShips.FRIGATE;
        EnnemisSpec[] rows = guardian || flagship ? EnnemisSpecByLevel.albatrosSpec :
                boss ? EnnemisSpecByLevel.UfoSpec : EnnemisSpecByLevel.BasciEnnemisSpec;
        int stock = Math.min(lv, rows.length - 1);
        EnnemisSpec spec = rows[stock];
        float curve = ModV34.curve(lv);
        if (flagship) {
            int f = kind == Kind.AEGIS ? 0 : 4;
            ModCapitals.Gun gun = ModCapitals.GUNS[f][0];
            foe.health((500000 + 30000 * lv) * ModCapitals.HULL_MULT[f]
                    + ModV34.shieldStats(lv, lv, ModShips.TITAN)[0] * ModCapitals.SHIELD_MULT[f]);
            foe.range = gun.range;
            foe.speed = gun.speed;
            foe.reload = gun.reload;
            foe.ready = 1500;
            foe.radius = ModCapitals.SIZE * .275f;
            foe.pos.set(1400 + layout.nextInt(800), 0);
            mounts = ModCapitalData.mounts(ModFactionData.KEYS[f]).length / 2;
            foe.damage = Math.max(40, spec.shootDamage * 3) * curve * ModCapitals.DMG_MULT * gun.dmg;
            spread = gun.spread;
        } else {
            foe.cls = cls;
            int size = kind == Kind.ELITE ? cls + 1 : cls;
            float hp = ModV34.baseHull(stock) * ModV34.classFactor(size) * curve;
            if (elite) hp *= 2.5f;
            if (police) hp *= ModPolice.HULL_BONUS;
            if (boss) hp *= guardian ? 15 : 25;
            if (guardian) hp += ModV34.shieldStats(stock, lv, cls)[0];
            foe.health(hp);
            foe.radius = guardian ? 105 : boss ? 70 : 25;
            int tier = Math.max(1, Math.min(4, lv / 12 + layout.nextInt(3)));
            float t = ModV34.TIER_F[boss ? 4 : Math.min(4, tier + (elite ? 1 : 0))];
            foe.damage = spec.shootDamage * curve * ModV34.dmgClass(cls) * t;
            if (elite) foe.damage *= 1.5f;
            if (police) foe.damage *= ModPolice.DMG_BONUS;
            foe.reload = Math.round(spec.shootReload / t);
            foe.turn = spec.maxTurnFactor;
            if (boss) {
                foe.damage *= 2.2f;
                foe.turn *= .7f;
                // B2-02 beam sample (2/s), or 3 turrets x 3 shots averaged over the burst cycle.
                mounts = guardian ? 3 : 1;
                foe.reload = guardian ? Math.round((spec.shootReload + 600) * 1.6f / 3) : 500;
            }
        }
        foe.damage *= ModV34.pilot(other, stat);
        // Controlled sensitivity: just the two outgoing wheel factors, family neutral.
        if (kind == Kind.COUNTER) player.damage *= ModV34.counter("spartan", "reaver", -1)
                * ModV35.ttkFactor(-ModV35.wheel("reaver", "spartan"));
    }

    @Override void aim(Ship s, Ship target, boolean friendly, boolean lead, float angle) {
        if (time < s.ready || distance(s.pos, target.pos) > s.range) return;
        int count = friendly ? barrels : mounts;
        if (friendly) triggers++;
        for (int i = 0; i < count; i++) {
            s.ready = time;
            super.aim(s, target, friendly, lead, angle);
            Shot shot = shots.get(shots.size() - 1);
            if (friendly && limitOpening && dealt == 0 && count * s.damage >= target.max)
                shot.damage = target.max * .65f / count;
        }
    }

    void duel() {
        while (running()) {
            float d = distance(player.pos, foe.pos);
            if (d <= player.range) inRange += DT;
            if (d <= foe.range) exposed += DT;
            if (moving) pilot(player, foe, false);
            else aim(player, foe, true, true, 3.5f);
            if (flagship) aim(foe, player, false, true, spread);
            else if (boss) {
                // Bosses never flee. Keep a 250-unit standoff and face the pilot.
                if (d > 250) ModTitanAI.steer(foe.pos, foe.vel, player.pos, DT);
                else foe.vel.set(0, 0);
                aim(foe, player, false, false, 2);
            } else enemy(foe, 0, 1);
            move(player);
            move(foe);
            // Same reverse order and swept collision as Arena.resolve, with per-projectile counters.
            for (int i = shots.size() - 1; i >= 0; i--) {
                Shot b = shots.get(i);
                Ship hit = b.friendly ? foe : player;
                if (contact(b, hit) <= 1) {
                    hit.hp -= b.damage;
                    if (b.friendly) dealt++; else taken++;
                    shots.remove(i);
                } else if ((b.ttl -= DT) <= 0) shots.remove(i);
                else { b.x += b.vx * DT / 10; b.y += b.vy * DT / 10; }
            }
            time += DT;
            if (!player.alive()) result = "loss";
            else if (escaped != 0) result = "escape";
            else if (!foe.alive()) result = "win";
        }
    }

    static String median(List<Integer> times) {
        Collections.sort(times);
        int n = times.size();
        return n == 0 ? "-" : String.format(Locale.ROOT, "%.3f", (times.get((n-1)/2) + times.get(n/2)) / 2000.);
    }

    static void sample(int p, int lv, Kind k, boolean guard) {
        for (boolean moving : new boolean[]{false,true}) {
            List<Integer> wins = new ArrayList<>(), deaths = new ArrayList<>();
            int total = 0, range = 0, incoming = 0, hit = 0, hurt = 0, one = 0, salvo = 0, fatal = 0, escapes = 0;
            for (int seed = 0; seed < N; seed++) {
                PaceDuels a = new PaceDuels(p, lv, k, seed, moving, guard);
                a.duel();
                total += a.time;
                range += a.inRange;
                incoming += a.exposed;
                hit += a.dealt;
                hurt += a.taken;
                if (a.result.equals("win")) {
                    wins.add(a.time);
                    if (a.dealt == 1) one++;
                    if (a.triggers == 1) salvo++;
                } else if (a.result.equals("loss")) {
                    deaths.add(a.time);
                    if (a.taken == 1) fatal++;
                } else if (a.result.equals("escape")) escapes++;
            }
            System.out.printf(Locale.ROOT, "%d,%d,%s,%b,%b,%.1f,%.1f,%.2f,%.2f,%s,%s,%d,%d,%d,%d,%d,%d,%d%n",
                p, lv, k, guard, moving, 100.*range/total, 100.*incoming/total, (double)hit/N, (double)hurt/N,
                median(wins), median(deaths), wins.size(), deaths.size(), N-wins.size()-deaths.size()-escapes,
                escapes, one, salvo, fatal);
        }
    }

    public static void main(String[] args) {
        System.out.println("pilot,lv,kind,guard,moving,range_pct,enemy_pct,hits_in_target,hits_in_pilot,kill_s,death_s,wins,deaths,timeout,escape,one,first_trigger,fatal_one");
        for (int p : new int[]{10,25}) {
            for (int lv = p-5; lv <= p+5; lv++) {
                sample(p, lv, Kind.BASIC, false);
                sample(p, lv, Kind.BASIC, true);
                sample(p, lv, Kind.COUNTER, false);
                sample(p, lv, Kind.COUNTER, true);
            }
            sample(p, p, Kind.ELITE, false);
            sample(p, p, Kind.POLICE, false);
            sample(p, Math.max(16, p+2), Kind.AEGIS, false);
            sample(p, p+2, Kind.BASTION, false);
            sample(p, 9, Kind.MATRIARCH, false);
            sample(p, 12, Kind.GUARDIAN, false);
        }
    }
}
