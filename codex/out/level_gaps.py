"""Run from a checkout containing PR #1. Output CSV to stdout, counts to stderr."""
import argparse
import csv
from multiprocessing import Pool
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools" / "balance_sim"))
from sc_sim import data, enemy, player
from sc_sim.fight import duel
from sc_sim.cli import time_text


def rows(hull):
    # Anchor on actual EnemyCalc rows. Vary the player, never interpolate enemies.
    for level in (10, 20, 30, 40):
        targets = enemy.all_enemies(level)
        for gap in (-10, -5, -2, 0, 2, 5, 10):
            pl = level - gap
            if not 1 <= pl <= 40:
                continue
            for refit in (0, 10):
                ship = player.best_fit(hull, pl, refit)
                for target in targets:
                    r = duel(ship, target, max_time=180)
                    yield (ship.level, target.level, gap, hull.name, hull.cls, refit,
                           target.name, target.cls, r.outcome, r.duel_time,
                           time_text(r.time_to_kill, 180), time_text(r.time_to_die, 180),
                           round(r.player_hull_at_end, 2), round(r.enemy_hull_at_end, 2))


def batch(hull):
    return list(rows(hull))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=1)
    args = parser.parse_args()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow("player_level enemy_level enemy_minus_player hull hull_class refit enemy enemy_class outcome duel_s kill_exposure_s survival_exposure_s player_hull_end enemy_hull_end".split())
    count = 0
    with Pool(args.jobs) as pool:
        for results in pool.imap(batch, data.hulls()):
            writer.writerows(results)
            count += len(results)
    print(count, "duels", file=sys.stderr)
