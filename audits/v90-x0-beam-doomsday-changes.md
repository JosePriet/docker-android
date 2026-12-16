# v90 X-0 expanding lance + doomsdays destroy everything in the beam (2026-12-16)

Owner request 2026-12-16 17:38 UTC: the X-0 beam starts thin at the muzzle and grows (visual and hit-box) to cover almost the whole
span of the ship; doomsday weapons must actually destroy enemies and non-NPC things (wrecks, rocks, meteorites). Base sc-mod-workspace
4fc71707 (v48). Explicit owner request, so outside the feature freeze.

## Changes
- `ModTitan`: X-0 (DEV kind) lance is a cone. Half-width = span x lerp(4%, 90%, distance / 520) / 2, then 90% of the span out to the
  2,600 reach (`CONE_MUZZLE`, `CONE_SPAN`, `CONE_GROW = 0.2`). Span = wingtip-to-wingtip width from the nav box (`span()`).
  Hit test `inLance()` and the drawn beam `drawCone()` (14 widening slices + one full-width slice; halo, band, scrolling
  `vfx_lance_core`, muzzle flare) use the same `beamHalfAt()`. Leviathan and Crimson Throne keep their straight band / nova ring.
- `ModTitan.doomHit`: ships without a % cap (everything but titans, capitals, flagships, mission bosses) take a lethal hit through the
  normal kill path (kill credit, wrecks, loot). If the game's damage chain still leaves one alive after a hit that landed, `finish()`
  applies its whole hull. Never for the player, co-op stand-ins/allies or invincible ships; a hit the game refused is not forced.
  Was: a fixed 100,000/s, mitigated by level (down to 4% at 6+ levels under), faction, police, CCEF cuts and shields.
  % caps unchanged (Spartan 10/15, other titans 7/10; CCEF half).
- `Mod.breakablesInto` + `ModTitan.breakable/doomBreak`: lance and Furnace Nova also destroy asteroids of every kind (Big, Gold, Ruby,
  Malachite, the Albatros wreck), mines (incl. reprogramable) and solid wreck pieces (derelicts and kept flagship wrecks too), through
  the normal destroy path (asteroid loot, mine blast, `ModSector.pieceShot`). Not ships, stations, portals, visual-only debris or
  invincible props.
- Co-op PvP stand-ins (and the player / allies) keep the old fixed 100,000/s doomsday damage (Astra review).
- Leviathan skill text EN/ES: "any other ship, asteroid, mine or wreck it touches is destroyed" replaces "{6} damage per second to any
  other ship" (`i18n/gpt/v90_doomsday_es.json`).
- Test-only switch `corsair_doomtest` (file in /data/local/tmp, ModCaps once a second): places targets in and beside the lance, fires,
  logs `ModTest v90doom result`.
- JVM test `work/dtest/.../VDoom.java` (build.sh + check.sh marker `VDOOM VALUES-OK`): cone widths, hit test, breakable classes,
  lethal vs worst mitigation.

## Not changed
- Co-op: the X-0 doomsday stays local (never sent over LAN/internet); the Leviathan/Throne guest relay is the off-by-default BH04
  prototype and still only hits enemies on the host.
- X-0 s1-s5 retrofit art (other thread).

## Verification
- `MODVER_NAME=v48 bash scripts/check.sh 55`: PASS; VDoom 35/35.
- Emulator (GitHub Actions x0doom-emu, run 49872932317, cone 1300): normal shot 7/7 PASS (enemy 12 levels above, far wide enemy,
  big asteroid, asteroid, mine, wreck piece destroyed; enemy beside the thin muzzle end alive 13301/13350). A first round with the beam
  frozen 49 s (`corsair_doomhold`) also killed the side enemy; the logged half-widths put it outside the cone, so the long hold (X-0
  Phase Pulse / other sources) is the likely cause, not confirmed.
- Emulator re-run with the 520 cone (run 49874715017, 8250e486 logic): normal shot 7/7 PASS again (side enemy 13350/13350);
  frozen-beam round same as above.
- Two-agent check: `audits/v90-x0-beam-doomsday-two-agent-check.md`.
- Astra 6.3 High (ChatGPT, new chat 6b22dcfb), independent: round 1 on 8250e486 = FAIL with 3 findings: (high) a PvP co-op
  stand-in could be killed by the lethal hit, skipping the host's hull forwarding; (medium) circle-vs-cone used the half-width at
  the target's centre distance (missed a rock touching the sloped edge, hit one past the far corner); (low) drawn band wobbled
  81-99% and the first slice was 7% wide. Fixed in 74e9f409: player/stand-in/ally targets keep the old fixed damage, exact circle
  vs polygon test (`segD2`; Astra's two cases added to VDoom, 39/39), 28 slices with band/core = hit-box width (only the halo
  wobbles; first slice ~5.5%, cosmetic). Round 2 on 74e9f409 = PASS: VDoom 39/39, Python model 119/119 + 20,000 random cases
  matching Java, damage-path tests 8/8, EN/ES placeholders OK (Astra compiled extracted logic against game_v168.jar with stubs,
  Java 8, -Xverify:all; no APK build or emulator on its side).
- Final `check.sh 55` on 74e9f409: PASS.
