# Task for Astra: simulations + economy/XP fix (owner 2026-12-19)

Read bp-refs/OWNER-DECISIONS-2026-12-19.md first (owner's answers to your review).

1. Leveling pace simulation. Model a new player's run through the main story and sectors with the checked-in code/data (tools/sim/econ_sim.py, ModV34 XP table, sector bands in codex/data/enemy-stats.md, mission levels, XP window rules). Report per hour of play: player level, sector reached, sector recommended band. Owner targets: no L10 within the first 15 minutes; at least the recommended level on arrival at Omicron Prime (owner arrived at Omicron HQ at L16, underlevelled). Show where the curve falls behind.
2. Economy re-test. Re-run the purchase-time sim (first cruiser, battleship, titan). If the first cruiser is still ~10 h, design and implement the correction (XP curve, level gates, early refit milestone, prices, whatever the sim shows works; keep hull licences). Branch: claude/project-thread-fs26pn-econ off sc-mod-workspace. Run what checks you can (check.sh / JVM tests / econ pace check). Show before/after tables. Claude verifies with the release key and opens the PR.
3. Kill-time and survival tests: stationary vs moving pilot at equal fit, vs normal enemies within -5..+5 levels, elites, flagships, police, bosses. Use the existing JVM harnesses/sims; record range uptime, landed hits, median kill time, deaths, one-hit kills. Owner wants fewer one-hit kills on enemies within -5..+5 levels.
4. Feature sweep: run every existing sim/test that exercises game features and list anything broken, unreachable or badly tuned.

Write findings to bp-refs/SIM-REPORT.md on branch claude/project-thread-fs26pn, commit, reply with SHAs and a short summary.
