# Brief: X-0 free form swap anywhere, form I doomsday check, leveling gap (owner 2026-12-17)

Repo JosePriet/docker-android. Base branch `sc-mod-workspace` (c2ca372e, = v49 release source + record).
Work and push ONLY on branch `claude/project-thread-vc8jch` (this brief is on it). Claude reviews, runs check.sh with the real key, opens the PR.
Read CLAUDE.md, HANDOFF.md, AGENTS.md first. Feature freeze applies to everything except these owner asks. No unrequested changes.
Write audits/v94-x0-anywhere-changes.md listing every change.

## Owner report (DEV build, X-0 "DEV Prototype X-0", pilot level 16, at Omicron Prime HQ / Highway missions)
1. "Retrofitting the dev ship still costs resources... it's not a free swap system that allows me to change forms anywhere in space."
2. "The doomsday weapon on the base form is still the same."
3. "The level formula... wasn't corrected? I'm still level 16, way underleveled for Highway missions / Omicron HQ."
Claude's note: the screenshot shows the pre-v49 paid bay (REFIT 20M, "no new form art yet"), so the phone is probably on v48. Still do all three tasks below.

## Task A: X-0 form switching free AND anywhere (in flight too)
- Today: ModX0.chooseNow refuses unless `ps.isDocked`; form cards live only in ModRefitScreen / ModRefitPanel (reached from fitting/station UI).
- Wanted: any form -> any form, no credits/parts/cores/cooldown, docked or in flight, X-0 only. Every other hull keeps the paid docked refit.
- Add an in-flight entry point the owner can reach with one tap while flying the X-0 (e.g. a small FORM button on the flight HUD near the DOOMSDAY/skill buttons, or an entry in the flight menu bar next to Multiplayer; pick what fits the existing ModUi/ModCaps layout, phone landscape 2340x1080). Tap opens the 5 form cards (reuse ModRefitPanel.forms list dialog or the ModRefitScreen form cards) and switches on the game thread.
- Safety in flight: block the switch while the doomsday is charging/firing (ModTitan heat/charge state) and during the prologue; keep hull/shield fill fraction (already done); turrets re-sync via applyGear must be safe mid-combat (check ModV38.syncTurrets, missiles, drones/carrier bays don't duplicate or leak). Short cooldown only if needed to avoid crashes; owner wants it free, so no resource cost.
- Co-op: switching in internet/LAN co-op must not desync (X-0 doomsday never goes over the network; check the host/guest ship profile sync in ModLan*). If unsafe, allow it in co-op only while docked and say why in the changes file.
- Message text EN + ES (ModLang / i18n files, same as the existing "Form set:" strings). Remove the now-wrong "Dock at a station to refit." path for X-0.
- Update JVM test VX0 (and check.sh marker) for: in-flight switch allowed, blocked while doomsday hot.

## Task B: form I (Genesis) doomsday
- v90 (PR #89) cone: 4% of span at muzzle -> 90% at 520 units, lethal to ordinary ships. v91 moved the muzzle per form (ModX0.muzzle, NOSE[]).
- Verify form I really uses the v90 cone (hit-box AND drawing) and not the old fixed-width lance, for the X-0 at every form. Check any path where form I (stage 0 / refit level 0) falls back to the stock Leviathan-style band or the pre-v90 width. If it is correct, say so with the evidence (code path + VDoom test); if not, fix it.

## Task C: leveling gap
- v57 leveling (merged a9cb91fe, 2026-11-19): ModV34.XP_V57 (total L16 = 60,300 XP, L34 = 463,500), relevel on load (ModSave -> ModV34.relevel), XP window ModV34.mitigedXp (+15%/level above pilot, -10%/level below, 0 at 10+ below), mission levels lvl(), spawn clamp. Sector bands: Omicron Prime 34, Highway 37, Eternity/Orion 28, Delta Node 31.
- Owner is L16 while doing Omicron HQ / Highway content. Find out where XP is lost. Suspects to check with code evidence:
  1. Doomsday / Phase Pulse / lethal kills (ModTitan.doomHit/lethal/doomBreak, ModDev pulse) may not credit kill XP to the player (sender, applyDamage vs projectile path, removed-before-credit).
  2. Base kill XP read from stock tables indexed by STOCK level (0-16) or capped, so L30+ enemies give little XP; or the +15%/level bonus capped.
  3. Mission reward XP still on the stock scale (stock missions, faction missions in ModFactionData, Highway missions).
  4. DEV ship / test-mode / gift-code profile skipping XP, or relevel flag set on a profile before XP existed.
- Deliver: numbers (XP per kill of an L34 ordinary/elite/boss at pilot L16, XP per Highway mission, kills needed per level now) and a minimal fix so a player doing L30+ content levels up at a sensible pace (target: reach the sector band within a few hours of play there; aim for kills at +10..+18 levels to give roughly 1 level per 10-20 kills at L16-L25). Do NOT change enemy stats. Implement the fix, keep saves safe (level never goes down), add a JVM test.

## Output
- Commits on `claude/project-thread-vc8jch`, small and named per task (A, B, C).
- audits/v94-x0-anywhere-changes.md: what changed, evidence, numbers for C, open risks.
- Run the repo's local checks you can (check.sh needs the signing key; Claude runs that).
