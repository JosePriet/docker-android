# v81 economy report

Base 85cdb174. Only tools/sim and this report changed. No balance or game code edits.

ExportCatalog.java and export_catalog.py read ModShips declarations and boot ModV34 in a fresh JVM for original hull overrides. catalog.json includes all 56 hulls with tech, price, effective level, access, core and summed ModV35 cost, plus XP, bounty, rare salvage, core and CCEF inputs. The old sim optimized its own income against assumed prices. econ_sim.py now uses the actual curves, keeps ships for licences and selects the cheapest eligible standard route. No reputation, premium, retired or developer shortcuts. The stock policeShip and megatronShip have no mod class licence. Leviathan and Crimson Throne tie at 4M and level 32 (stock 17). ID breaks the tie, which matters for core timing.

## Results

Hours from a level-zero starter with no cash. Cash is bare hull affordability after earlier purchases. Fitted adds a 50% gear allowance. Buy requires both fitting and unlock. Full redirects all later income to that hull in a separate save, with materials saved since the start. These columns do not assume buying later ships after paying for earlier refits.

| Run | Hull | Price | Level | Cash h | Fitted h | Unlock h | Buy h | Full h | Target h |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Solo | Cruiser (policeShip) | 140,000 | 12 | 4.26 | 5.14 | 10.20 | 10.20 | 10.20 | 2 |
| Solo | Battleship (megatronShip) | 500,000 | 20 | 10.20 | 10.20 | 13.08 | 13.08 | 13.08 | 8 |
| Solo | Titan (hullLeviathan) | 4,000,000 | 32 | 14.22 | 15.82 | 18.76 | 18.76 | 25.00 | 20 |
| Solo + CCEF | Cruiser (policeShip) | 140,000 | 12 | 4.26 | 5.14 | 10.20 | 10.20 | 10.20 | 2 |
| Solo + CCEF | Battleship (megatronShip) | 500,000 | 20 | 10.20 | 10.20 | 13.08 | 13.08 | 13.08 | 8 |
| Solo + CCEF | Titan (hullLeviathan) | 4,000,000 | 32 | 13.08 | 13.08 | 18.76 | 18.76 | 18.76 | 20 |
| Co-op host | Cruiser (policeShip) | 140,000 | 12 | 2.82 | 3.44 | 6.82 | 6.82 | 6.82 | 2 |
| Co-op host | Battleship (megatronShip) | 500,000 | 20 | 6.82 | 6.82 | 8.74 | 8.74 | 8.74 | 8 |
| Co-op host | Titan (hullLeviathan) | 4,000,000 | 32 | 9.48 | 10.54 | 12.54 | 12.54 | 16.68 | 20 |
| Co-op host + CCEF | Cruiser (policeShip) | 140,000 | 12 | 2.82 | 3.44 | 6.82 | 6.82 | 6.82 | 2 |
| Co-op host + CCEF | Battleship (megatronShip) | 500,000 | 20 | 6.82 | 6.82 | 8.74 | 8.74 | 8.74 | 8 |
| Co-op host + CCEF | Titan (hullLeviathan) | 4,000,000 | 32 | 8.74 | 8.74 | 12.54 | 12.54 | 12.54 | 20 |

The first cruiser and battleship miss the old 2 and 8 hour targets by more than 25%. The solo titan purchase is inside the old 20 hour window. Level gates bind all three purchases. A 10M CCEF clear advances fitted titan affordability by 2.74 hours solo without moving the purchase. Its cores and credits bring the modeled first full Leviathan refit forward 6.24 hours solo or 4.14 hours in co-op.

## Assumptions and limits

- Each 0.02 h step uses the game XP table and bounty. Assume 40 normal, 4 elite and 0.3 boss kills/h, matched XP of 7 × (level + 1)^1.5 and 1/2/8 reward weights.
- Assume 1.5 average missions/h worth three bounties each, three deaths/h costing two bounties each capped at 15% combined, no resale or other spending.
- Co-op models a host at 1.5× kill throughput, shared XP and personal loot. No wallet pooling. This is a sensitivity estimate.
- CCEF means one successful clear at L20 for 10,000,000 credits and cores. Its timing is assumed. No repeat, hunt time or alien-credit conversion.
- Expected materials include rare salvage, 15% elite parts, two parts per boss and targeted stock boss pools. One expected core is a planning threshold, not a guaranteed drop. No renegade hunts.
- No reputation, premium, retired or dev hulls. Stock purchases bypass mod licences. Both standard titans tie on price and level. The ID breaks ties.

The full titan refit costs 4.4M, 15 parts and one faction core. The model targets the relevant stock boss pool. The three-way Spartan pool gives 0.04 expected cores per solo hour. The two-way Reaver pool makes the tied alternative different. Measured device progression could differ substantially, especially for XP, mission mix and hunts.

## Simulator checks

- `python3 -I tools/sim/export_catalog.py --write` from Java, then `python3 -I tools/sim/export_catalog.py --game-jar out/v81/game.jar` from assembled smali agreed on all 56 entries and constants.
- `python3 -I tools/sim/test_sim.py` passed three tests covering source/export discrepancies, all four scenarios, price and part bottlenecks.
- `python3 -I tools/sim/pace_check.py out/pace.md` passed. The build checks its fresh DEX jar. Standalone runs compile Java. An isolated copy with the Throne price raised one credit failed with PACE-FAIL catalog drift: hullThrone.
- `python3 -I tools/sim/pace_check.py out/strict.md --strict-targets` failed as expected for Cruiser and Battleship. With balance reserved for the owner, default PACE-OK means export parity, G3, death and milestone checks, and no drift from the measured solo baseline. It does not certify the old target times. The optional strict check enforces those too.

## Verification

Ran `bash scripts/check.sh 60` with a disposable PKCS12 key and matching temporary certificate pin. The gate passed, including v1/v2 signature verification, the APK size limit, JVM checks and PACE-OK. The tracked pin was restored. Production signing and phone testing remain with the owner.

Also ran the 26 tests from scripts/test-jvm-paths.sh on both paths. The local equivalent commands below reuse the same assembled jar and run from work/dtest. Both logs passed `bash scripts/check.sh --markers LOG`. This JDK 21 runtime lacks ct.sym, so the local javac launcher translated `--release 8` to `-source 8 -target 8`. No Java 8 API surface check was available. Unrelated JDK-specific ModFx Buffer descriptors were excluded from the generated diff before reassembly.

```bash
m=fr/testudo/spacecorsair/mod
mkdir -p out/v81
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o out/v81/game.dex
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o out/v81/game.jar out/v81/game.dex
cp="$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls"
javac --release 8 -nowarn -cp "work/game_v168.jar:$cp" -d out/v81/java src/java/$m/*.java
tests=(V17b V17 V30 V34 V35 V37W V42 V44S "$m"/{V49,V60U,VScar,VKret,VElite,VReso,VDrone,VIron,VVent,VFx1,VFx2,VParts,VBudget,VDim,VReav,VHeli,VCCEF,B2ArenaAI})
for path in java committed; do
  classes=$PWD/out/v81/game.jar:$cp
  if [[ $path = java ]]; then classes=$PWD/out/v81/java:$classes; fi
  dir=$PWD/out/v81/test-$path
  mkdir -p "$dir"
  (cd work/dtest
   javac -nowarn -cp "$classes" -d "$dir" "${tests[@]/%/.java}"
   for t in "${tests[@]}"; do java -Xverify:all -cp "$dir:$classes" "${t//\//.}"; done
  ) > "out/v81/$path.log" 2>&1
  bash scripts/check.sh --markers "out/v81/$path.log"
done
```
