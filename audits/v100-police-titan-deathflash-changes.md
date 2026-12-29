# v100: police titan pressure, small-ship death flash (2026-12-29)

Owner answers to the unrequested-changes list (items 13, 10, 22), message 2026-12-29 01:32 UTC. Branch claude/project-thread-tzxgtr.

| # | Change | Tag |
|---|---|---|
| 1 | 13a: police titans hold 40-65% of their gun range measured from the hull edge (+750) instead of the centre; near edge at least 500 inside the far edge (was near <= 60% of far). Far edge still capped at 85% of the on-screen distance. ModBal.policeLo/policeHi. | asked |
| 2 | 13 (replaces 13b): at least 3 s between any two police titan skills: lockdown, shield breaker, faction kit skills, enrage. A ready skill waits for the gap. ModPoliceTitan.SKILL_GAP_MS, ModTitanAI.run/kit. Reaver ram and Helion dash stay. | asked |
| 3 | 13c: police titan Warden tractor and Reaver harpoon pull at 300/s per s (0.003 x frame ms; were 0.005 / 0.006), cooldown 15 s (was 10 s), pull stops at the hold zone's near edge. Faction flagships unchanged. | asked |
| 4 | 13d: lockdown 6 s -> 5 s. Cooldown 25 s unchanged, pending the owner's card (25 vs 30 s). | asked |
| 5 | 10: death flash brightness 0.25/0.35/0.5/0.5, size 1.0/1.2/1.5/1.6 x hull, ring 0.15/0.25/0.4/0.5, High sparks 2/3/5/8, fireball 1.1/1.3 x hull for frigate/destroyer. Battleship+ unchanged. ModVfx. | asked |
| 6 | 22: turret recoil and staggered first salvo kept, no code change. | asked |
| 7 | ModTitanAI.run split: the faction kit moved into kit() so the gap can wrap it (same logic). | not asked (needed for 2) |
| 8 | Enrage of a police titan is deferred while the gap runs (reading of "between skills"). | not asked (reading of 2) |

Checks: `MODVER_NAME=v100-test bash scripts/check.sh 58` PASS. Not tested in game or emulator.
Overlap: PR 108 also changes ModTitanAI.java (helper near line 135) and its smali; whichever merges second rebuilds that smali.

## Correction before the v51 release (owner card 2026-12-29 02:52 UTC, "Fix first, then publish")
Row 2 was only partly met: the gap started after the faction kit had run, so every skill that was ready in the same frame fired
together (found by the v51 release check and the directive audit, build 58). Now each kit skill and the enrage take the gap when
they fire (`ModPoliceTitan.take`), so only one fires and the others wait their own 3 s. Order when several are ready: lockdown,
shield breaker, enrage, then the faction kit in its listed order. Row 7's hold-and-restore code in `run` is gone. Faction
flagships are unchanged. This also covers CCEF titans, which use the same class (as in rows 1-4).

Same card: the Leviathan's doomsday text (EN and ES) said any other ship it touches is destroyed. It now says any other hostile
ship; ships that are not hostile lose 15% of their hull (flagships less) and allies are not hurt (rule of PR #108).
