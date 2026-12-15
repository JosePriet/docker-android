# v81 barrel heat

Base 85cdb174, fresh p2-heat branch. ModShipFx.java, ModShipFx.smali and ModShipFx$Heat.smali keep four mounts per weak shooter entry. Both shot registration and drawing now use monotonic long milliseconds from System.nanoTime(), as the shield stamps do. Only the elapsed interval enters the float decay formula. Tracking occupancy separately permits negative clock origins. The previous modulo stamp revived cold glows every 1,000,000 ms and could give the first shot after an idle cycle a continuous-fire bonus. Mount matching, capacity, gain and the separate fault-light timer are unchanged.

VFx1.java and VFx1.class exercise a burst across the old boundary, idle rendering after exactly one period, a fresh shot after five periods, oldest-mount replacement and a negative monotonic origin. All passed alongside the slow, continuous and capped heat cases.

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
