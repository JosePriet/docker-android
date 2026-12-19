# Task for Astra: research + design spec draft (owner 2026-12-19)

Read bp-refs/OWNER-DECISIONS-2026-12-19.md and bp-refs/ASTRA-REVIEW.md first.

1. Research from PUBLIC web sources only (wikis, guides, forum posts, videos; nothing decoded, no game data extraction):
   - Vega Conflict: how the shipyard showed hull resistances as percentages (screenshots/descriptions), and its damage/resistance formula.
   - Battle Pirates: special-slot equipment stats and categories, point-defence/CIWS behaviour, field effects and damage-over-time/applied-effect icons and how they show in battle, and the damage formula (damage types, survival/defence, armour, penetration, deflection, evade).
   Cite URLs. Ideas only; never copy names, art or exact designs.
2. Draft a design spec for Space Corsair (2D real-time shooter, our code on sc-mod-workspace) covering, each with numbers to start from, the Mod*.java classes it touches, UI, EN/ES text needs, co-op impact and a test plan:
   a. Armour + penetration by class gap (simplified War Thunder/WoT Blitz), visible % resistances in shipyard/refit, class-based (not tier) growth, combined resistance cap, armour plates with small hull.
   b. Flagships: hero variants at tier 4 (1-2 per class), single-stack self+drones aura, co-op same-faction timed bonus, built-in signature weapon at T3 expanded at T4.
   c. Faction-specific conditional abilities (move/stop/damage-taken/kill-stack) per faction.
   d. Aim assist (shot correction, rails 100%), speed-vs-accuracy, enemy range display + shorter range = more damage, hidden extended range with reduced damage.
   e. Warp slot rework and BP-style special slot list (incl. faction-neutral point defence).
   f. Mission/boss zones (red box, 10 s out = fail, boss arena warp-back, wider zoom).
   g. Death explosions (player and enemy), effect indicators for DoT/fields.
   h. Slot standardisation per tier and class for future hulls.
   Order the build in small safe steps.
Write to bp-refs/SPEC-DRAFT.md on branch claude/project-thread-fs26pn, commit, reply with the SHA and a short summary.
