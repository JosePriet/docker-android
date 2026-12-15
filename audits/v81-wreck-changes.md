# v81 wreck compatibility

Base 85cdb174. The old unqualified texture names let an APK draw new pixels with stale rectangles. scripts/wreck_pack.py now calls scripts/wreck_revisions.py to generate ModWreckData.java with both the geometry and a per-atlas key. Each suffix contains 96 bits of SHA-256 over the canonical layout (including masks, or the 4 by 2 debris grid) and encoded pixels. tools/updates/pack_build.py checks the generated table and staged pixels, then uses those exact keys. No bare alias can redirect legacy clients. The signed pack SHA still covers the ZIP.

ModContent and ModWreck use the active index for both prefetch and breakup. A missing or mismatched variant selects the existing generic path, and absent debris is skipped. Java and smali snapshots are included. VScar.java and VScar.class cover matching and missing variants, legacy lookups, stale revisions, build 54 rejecting build 60, safe mode and undo using real ZIP chains. The legacy case exercises name lookup and build acceptance, not a v47 device.

tools/updates/README.md gives local staging commands. Keep the existing legacy chain. The new shared pack includes tagged Albatros and Monolith. Only the target build receives the four tagged Crimson Throne entries via --wreck-overlay. No pack or manifest was published.

## Pack checks

- `python3 -I scripts/hull_assets.py --write` changed only three unrelated #62 glow hashes. Restored the base lock here because no pixels or geometry changed. `python3 -I scripts/hull_assets.py` passed for 128 images. `bash scripts/test-hull-assets.sh` passed.
- `python3 -I scripts/wreck_revisions.py --write` then `python3 -I scripts/wreck_revisions.py` passed for 143 entries.
- `bash scripts/test-wreck-packs.sh` compared all 139 shared and 4 overlay entries byte for byte and refused a build-0 overlay and stale staged file. The local ZIPs were 102,508,548 and 2,116,488 bytes.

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
