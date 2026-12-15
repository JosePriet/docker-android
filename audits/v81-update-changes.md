# v81 update planning and repair (B6)

Base 85cdb174. ModUpdate.java and its generated smali now use a shared plan for the launch prompt, Updates panel and worker. The old smallest-patch estimate ignored the installed hash. Plans select the matching delta or full APK, account for resumable bytes and verified complete files, and separate current content from the target build's post-install chain. Browser-only devices quote the full APK. A larger rechecked quote requires a new tap. A refused Range cannot silently restart a full transfer.

Space reserves the installer copy, reconstruction or remaining APK bytes, and 20 MiB headroom. Content reserves the remaining bytes and one full rollback copy per missing or damaged pack plus the margin. These are conservative free-space requirements for separate actions. Repair content rehashes the signed manifest's eligible chain and fetches only bad or absent files. A verified part can be promoted offline. The new labels live in i18n/gpt/v45_updates_es.json and the rebuilt i18n/lang/es_full.json.

V60U.java and rebuilt test bytecode cover synthetic v45 and v46 bases with different patch sizes, an unmatched base, browser, completed APK, interrupted APK and patch, different target hash, same-length pack damage and rollback, a loopback server checking actual transfer and Range bytes, and offline completion. All passed. The signed build was 73,804,237 bytes.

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
