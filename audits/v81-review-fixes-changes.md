# v81 cross-review of #55 through #62

Locations below refer to 85cdb174 before fixes. I ran `git diff 629936b5..85cdb174 -- <paths>` separately with each PR's source, documentation, asset and test paths, then followed the relevant callers. Shared files such as ModLan contain other cards too. The changes here are limited to the eight review cards.

## Findings and fixes

- **#58, ModTeach.java:25–35 and ModShips.java:54,811.** The whole hull description includes future drone stages. The one-time tip could be spent on a base Mantis or Verdant while it had zero drones. Use the actual ModDrones.count rule and retry later without consuming the preference. The old delay tracked only the hull, so jumping just before the tip could collide with the arrival banner. Restart the delay on sector changes and skip docked or destroyed ships. Previously saved seen flags are retained.
- **#59, tools/updates/pack_build.py:44–48.** An arbitrary staging directory could supply a 1×1 glow mask while the canonical art passed. Validate the staged files over the canonical set as well. A partial pack with the correct mask still works.
- **#59, scripts/hull_assets.py:127,134–140,168.** Checking only the next index missed a stray v99. Missing rectangles defaulted to full size, zero-area rectangles passed, and a removed mask escaped the lock when other layers remained. Validate exact variant membership and nonempty geometry, and flag missing individual layers.
- **#61, ModPerf.java:53–54,64,131.** Cycling experiments changed the labels on the current histogram without ending the old window. Apply the switch on the game thread, report the preceding segment under its original settings, then start fresh. An unchanged mode retains samples.
- **#57, ModLan.java:246,256,668.** An unreadable install hash with equal pack keys was reported as different APKs. A long host chain could also be truncated into a matching prefix. Use the existing generic message for either unreadable side or an oversized key. The FILES refusal and legacy byte-only handling are unchanged.
- **#62, records/hull-assets.lock.json:322,397,410.** The three regenerated engine glows were absent from the lock refresh. Ran `python3 -I scripts/hull_assets.py --write` and verified just the Hornet stage 4 and two Ironclad hashes changed. No art edits.
- **#56, docs/RELEASES.md:23,28.** The bundled FX audit path did not exist and the index stopped at #48. Replaced the path with the three actual filenames, verified audit references on disk and listed the merged cards. GitHub shows #50 targeted releases, separately from sc-mod-workspace.
- **#55 and #60.** No additional concrete regression found in cue loading/priority or the history lookup. SoundPool playback and Android layout remain device checks. No changes to the protected bay or art classes.

Generated files include ModLan and its nested classes, ModTeach, ModShips and ModPerf smali, V49 with changed anonymous test classes, and VBudget bytecode. Most nested ModLan diffs are generated source line references.

## Targeted verification

- `python3 -I scripts/hull_assets.py` passed on 128 owners. `bash scripts/test-hull-assets.sh` passed, including partial staging, a mismatched staged mask, missing single layer, orphan v99 and invalid geometry.
- `python3 -I scripts/gen_stage_lore.py --check` passed. V49 tested the diagnostic fallbacks, the drone stage boundaries and jumping with 1 ms left on the timer. VBudget checked mode transitions and unchanged samples. VElite, V60U and VFx2 also passed.
- Both this card and p1-wreck add logic near pack_build.py's art check. A disposable staging fixture ran the wreck pack test with both checks, without changing either Git branch's base.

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
