# Brief for Astra: what can Space Corsair take from Battle Pirates?

Owner (Dec 18 2026): "work through the references and think what can be useful or helpful to our game" - for balancing, ship design and general game skills, the way many games take ideas from bigger games and give them their own take. Ideas and real-world weapon types are free to reuse; BP's specific designs, names and art are not.

## Inputs
- This folder (branch claude/project-thread-fs26pn, bp-refs/): bp_hulls_73.csv + bp_hull_rows_73.csv (73 current BP hulls, full stats + specials), bp_calc2021_*.csv (2021 calculator: 70 hulls, 136 weapons, 47 armour, 93 specials, 21 tacticals with numbers), bp_components_*.csv (names + descriptions: 628 hulls, 1115 weapons, specials, armour, CIC modules, rockets), CLAUDE-PATTERNS.md (Claude's first-pass patterns).
- Our game: branch sc-mod-workspace (CLAUDE.md, HANDOFF.md, docs/RELEASES.md, src/java/fr/testudo/spacecorsair/mod/*.java, codex/data/hulls.tsv + enemy-stats.md). You reviewed it on Dec 15 (your 6.8/10 report).

## Owner rules already decided (respect them)
- NEVER: BP mega modules, tactical modules. PARKED: skins/paints, officers. Feature freeze is lifted only by the owner; this is a proposal, no code.
- Our game keeps one turret type per ship; hulls unlock EVE-style. Fancy effects only on battleship/titan/capital.
- Already liked as ideas: armour slot with functional modifiers (speed, resistance to a damage type or faction weapon, weapon bonuses, faster shield recharge with a penalty) rather than big armour boosts; warp slot accepting other specials after a player level; BP-style loading slides (being built).

## What to produce (write to bp-refs/ASTRA-REVIEW.md on this branch, commit it)
For every useful BP idea (hull mechanics, auras, conditional abilities, built-in weapons, upgrade tracks, damage types, balancing curves, fleet/flagship synergy, ship-layout/design language), put it in ONE of three lists, each item with: the BP idea in one line, what our game has now (name the Mod*.java class or file), and why it matters:
A. Already exists in our game (and whether ours is weaker/stronger).
B. Can be implemented fairly directly (fits our systems; rough size S/M/L).
C. Worth adding with our own take (describe the twist that makes it ours and fits a 2D real-time space shooter, not a turn-based base raider).
Then:
D. Balancing lessons from the numbers (tier curves, trade-offs, damage-type counters) compared with our hulls.tsv / enemy-stats; flag where BP's approach would fix a known issue (e.g. economy pacing, kill-time) and where it would hurt (power creep).
E. Ship design patterns useful for our art briefs (layout, silhouette by role/tier, family + hero variant).
F. Top 10 picks ranked by value for effort.
Be concrete and short. No code changes.
