# v94 · X-0 forms, Genesis lance and pilot progression

Reviewed on `sc-mod-workspace` at `c2ca372e` plus brief `2dbe43e2`. Preserved the unrelated onboarding brief at `bca9ba0c`. Changes are confined to `claude/project-thread-vc8jch`. No APK, PR, enemy stat, mission reward, save format or release change.

## A · Free forms in flight · f74a1938

- `ModTitan.attachUi` adds FORMS / FORMAS only while the X-0 flight HUD is visible. The 96 × 48 dp button sits at bottom center, 10 dp above the edge, with a 6 dp gap below DOOMSDAY. The skill button is 150 dp to the right. One tap opens the existing five choices in `ModRefitPanel.forms`.
- `ModRefitPanel`, `ModRefitScreen` and `i18n/gpt/v91_x0_forms_es.json` remove the docking instruction and supply English and Spanish guidance. `ModV35.buyNow` rejects X-0 before the paid docking prompt. All other hulls retain the paid, docked path.
- `ModX0.choose` still uses `ModGameQueue`. Flight work drains in `ModCaps.tick`. The existing station pause lock covers paused work. At execution, recheck the selected hull and live ship, reject stale or dead flight requests, and block prologue and `ModTitan.busy()` (CHARGE including zero initial heat, or FIRE). READY and COOL allow every transition. No spend, unlock prerequisite or swap timer.
- `chooseNow` writes only the existing form preference, sets the pads before `applyGear` to avoid a recursive rebuild in `ModV38.syncTurrets`, and restores hull and shield fractions. New cannons inherit reload and held-fire state by slot, wrapping for added slots. Failed writes or refreshes attempt to restore the previous form. The hull spec identity does not change, so the doomsday cycle stays intact.
- In `PlayerShip.applySoloGear` the cannon array is replaced. The unchanged launcher is re-read, inventory is capped to that same launcher's maximum and the count is refreshed. No projectile launch, ammo grant or drone creation runs here. Live missiles remain level objects. `Mod.launchDrones` and drone upkeep own the bay separately. All forms share one carrier hull and four missile exits.
- LAN and internet co-op remain enabled under existing DEV access rules. Host rendering and guest ship capture already send the current visuals. `ModLanCheck.mine` declares refit 0/4/6/8/10 and current maxima. `ModLan.formChanged` expires the guest's two-second poll delay for the next outgoing frame. The existing reliable declaration runs before the state send. Host `ModLanCheck.limits` uses the guest's declared turret plan even if the host flies a different form. No protocol change. DEV remains excluded from `sendDoom` and `declaredKind`.
- `VX0` checks flying, docked, charging, firing, cooldown, prologue and pad changes through V, II, IV, III, I. `scripts/check.sh` requires the additional `VX0 FLIGHT-OK` marker.

## B · Genesis already uses the cone · e04d3ef4

`ModShips` marks hullDev as a DEV titan. `ModCaps.profile` resolves that hull from the ship spec. `ModTitan.kind` checks the DEV flag before its Leviathan fallback. No form or refit-level test selects the band. Genesis has stage zero and fires 0.146 drawable sizes ahead of center via `noseY` and `ModX0.muzzle`. IV/V may move the origin to the jaw.

`damageTick` uses `beamHalfAt` and `growLen` for the circle-versus-polygon test in `inLance`. Ordinary hostile ships take the lethal projectile path. `drawOver` returns through `drawCone` before the straight-band code. Both use the same origin, heading and width function. Width grows from 4% of span to 90% at 520 units and holds to 2,600. Rendering samples 28 widening strips at their midpoints, so the first visible strip is about 5.54% plus glow. Only the halo wobbles.

Only `VDoom` changed for B. It exercises the real hull spec, form preference lookup, pad stages, DEV dispatch and both widths for I–V, plus the Genesis origin. All 45 checks passed. The reported paid bay is consistent with an older build. The installed version was unavailable.

## C · Why the pilot can lag · 8cdbe9eb

**The gap is in pacing.** The v57 curve needs 60,300 total XP at L16, 463,500 at L34 and 616,300 at L37. The remaining gaps from a fresh L16 are 403,200 and 556,000 XP. There is no L16 stop in the patched game. `PlayerInfo.smali` caps awards at 40 and carries surplus across levels. The compile jar predates that patch.

- `LevelId` gives Omicron Prime stock 10–14 and Highway 10–15. `ModV34.boot/lvl` maps these to **22–34 and 22–37**. The reported numbers are upper bounds. `ModStockSpawn` clamps sector spawns to the band. `ModMissionSpawn` generally caps mission spawns at mission level + 2. `Mission.levelAcceptable` rejects overleveled repeatables, with no corresponding minimum here. Reaching HQ does not imply earning its upper-band XP.
- `ModTitan.damageTick` and `ModDev.tick` set the player as projectile sender, including Phase Pulse. `doomHit` uses `applyProjectileHit` and the surviving-target fallback passes the same sender to `applyDamage`. `doomBreak` handles world objects. `Element.applyDamage` resolves `Mod.creditKiller` and checks player attribution on the first lethal transition. `Ennemis.onDestroyed(true)` awards XP before the visibility check. Albatros and AlienBlatte retain `wasPlayerLootable` through their death animation. No separate XP grant per beam tick is warranted.
- `EnnemisFactory` records the requested level before clamping to the last stock row. `ModV34.scale` restores it and rounds row XP times 1.07 raised to the levels above 15. At 34 the multiplier is 3.6165276. `XpBuilder.getMitigedXp` calls `ModV34.mitigedXp`. The uncapped +15% per level gives ×3.7 at +18, then the game truncates. As the pilot levels up the bonus shrinks while the XP cost rises.
- `OmicronPrimeMissions.smali` and `MissionReward.smali` show that the two Highway missions retain stock payouts. **Speed Control** (12 → 28) grants **1,000 XP** and **Defend Civilians** (14 → 34) grants **9,000 XP**, excluding kills. Together they cover only 2.48% of the L16→34 gap. `ModFactionData` supplies levels and credits. `ModFaction` pays 900 × mapped minimum level (30,600 at 34), or 4,000 for contracts.
- The DEV gift supplies gear without suppressing XP. `ModTestMode.afterRestore` sets its separate pilot to 40. Normal `ModSave.sanitize` calls `ModV34.relevel` once when ships are available. The flag is committed before conversion. A fresh profile can legitimately consume it at zero XP, and interruption before the converted pilot is saved could also leave it set. No phone save was available to distinguish these cases. Replaying conversion could inflate existing saves, so the migration and flag are unchanged.

### Credited kills against L34 at pilot L16

Rates vary by hull. These use the last rows of `EnnemisSpecByLevel` and the indicated elite methods. Mission turn-in XP is separate.

| Example | Stock XP | Scaled XP before pilot bonus | Before | After |
| --- | ---: | ---: | ---: | ---: |
| BasicEnnemyShip | 40 | 145 | 536 | 627 |
| Basic elite, setElite() ×4 | 40 | 580 | 2,146 | 2,146 |
| AlienRat | 80 | 289 | 1,069 | 1,069 |
| AlienRat elite, ×3 | 80 | 867 | 3,207 | 3,207 |
| Albatros boss hull | 2,000 | 7,233 | 26,762 | 26,762 |
| AlienBlatte boss hull | 3,500 | 12,658 | 46,834 | 46,834 |

Boss examples assume an L34 spawn without the optional no-argument elite multiplier. `ModV34.boss` changes combat stats without assigning a universal XP payout. The named Omicron Empress in `ModBoss.make/spawnBoss` uses raw level 14 + 2 and a separate 12,000 XP mission reward. Highway's wave-six Blatte requests stock 13, which maps to 31.

### Change and projected pace

`ModV34.catchUpXp` supplies only the shortfall to a minimum for pilots from 16 facing higher-level enemies from 26 (16 + 10). At +10 or more the minimum is the current level cost divided by 15, rounded up. Each step closer adds two kills to that divisor, reaching 33 at +1. This keeps larger awards and stops at parity. Early, lower-level, zero-XP and capped cases receive no supplement.

`ModQol.bounty` invokes it once after the original grant, excluding police and skill drones. The remainder identifies a base award that just crossed a level. Extra XP uses `PlayerInfo.addXp` and appears beside the credit amount. The original XP still drives credit and salvage calculations. Civilian and mission XP remain separate. No retroactive levels, save writes outside normal progress, or enemy changes. `work/dtest/V34.java` checks the +10…+18 sweep through cap, rollover, taper, totals, exclusions and larger payouts.

| Pilot | Next level cost | L34 basic XP before → after | Kills from empty | L37 basic kills before → after |
| ---: | ---: | ---: | ---: | ---: |
| 16 | 9,400 | 536 → 627 | 18 → 15 | 13 → 13 |
| 20 | 14,600 | 449 → 974 | 33 → 15 | 24 → 15 |
| 25 | 21,900 | 340 → 1,289 | 65 → 17 | 45 → 15 |
| 30 | 31,300 | 232 → 1,160 | 135 → 27 | 87 → 21 |
| 33 | 40,900 | 166 → 1,240 | 247 → 33 | 145 → 27 |

A JVM simulation from L16 with XP carried over, fixed basic enemies and no missions took 1,495 → 360 kills to L34 and 1,642 → 403 to L37. At an assumed two credited kills per minute that is about 3.0 and 3.4 hours. Real spawn mix, travel and kill rate will change those times.

## Checks and open risks

- Compiled the fetched Java sources with JDK 21 using Java 8 source and target, the repository game and Android jars and GL stubs. The runtime lacks the Java 8 release signature archive. JVM verification passed for VX0, VDoom, V34, V35, V42, V49, VJournal and VDrone.
- A temporary JVM harness ran 500 live-state form changes via `chooseNow` and `applyGear` with mock preferences. Hull and shield stayed at 33% and 58%, reload timers persisted, and both hot states refused swaps. Guest I/V declaration limits tracked the guest with the host on I or V. A scaled L34 basic kill through the award and bounty calls gave 536 + 91 = 627 XP.
- Spanish dictionary rebuilt successfully. Shell syntax, marker fixtures with and without the flight marker, and whitespace checks passed. No signing key, signed build or assembled-DEX verification here.
- Confirm landscape HUD fit, Spanish text, repeated swaps with live missiles and drones, and host/guest play on devices. DEV network restrictions, guest XP rate limits and the exclusion of X-0 doomsday packets are unchanged. Timings and the installed phone version still require device evidence.
