# v80 shield timing, rotated FX and arrival warnings · B3 and B13

Independent base sc-mod-workspace 629936b5.

- ModShipFx.java keys ripple and break state by the newly assigned ModV34.Sh. Reusing an Albatros object no longer carries a previous shield's state forward. Both timestamps are full monotonic milliseconds. The unrelated barrel heat clock is unchanged.
- ModFx.java meters the clipped bounding box using the actual rotation in degrees, capped by the uncut area. Trig is skipped for axis-aligned sprites and conservative full containment or rejection. A diagonal near a corner can still be overestimated.
- ModCcef.java and ModPoliceTitan.java register one essential shock ring per arrival group, including sweeps, delayed reinforcements and standalone police titans. ModLive.java draws these first after the budget resets. ModFx uses the eager fx_shock texture, meters the cost and restores both queue flags. The separate eight-slot ring keeps the newest eight landings for up to 1.2 seconds. Sentry embellishments, individual particles and debris remain cosmetic.
- Matching smali for those five classes plus ModFx$1, ModFx$Arrival and ModShipFx$Shell. Regenerated with repo dx and baksmali. Preserved the original Java 8 FloatBuffer.position returning Buffer in ModFx.smali. Local javac targets 8 but otherwise emits the newer return descriptor.
- work/dtest VFx1.java covers a live crossing at 1,000,000 ms, expiry, another 1,000,100 ms, a long idle beyond 32 bits and reuse. VBudget.java checks rotated edges, corners, a quarter turn, relative coordinates and two simultaneous warnings. With additive capacity exhausted and 128 cosmetic insertions into the 64-slot pool, the rotated cosmetic was dropped and both metered rings reached the actual render queue, then expired.

## Results

All 25 review programs passed separately on both paths, including VFX1, VFX2, VBUD and V42. V17b loaded all 12 classes. FrameParity also passed 256 frame pairs and 64 radar scenarios on each path. V17 loaded its six classes on both. Its catalog diagnostic differs between game_v168.jar (293 types, 49 ships) and the newer assembled game (346, 56). No catalog changes here.

For V60U the partial checkout needed the repository scp_make.py and the two directory listings. Used the exact Git tree names (634 APK, 293 stage entries) for its File.list assertions. This does not check artwork bytes. Run paths sequentially because V49 uses a fixed loopback port and one overlapping run reset the socket. No Android GPU, device timing or signed APK test.

## Reproduction

From the branch root, use an empty temporary directory. The local JDK 21 compiler used source and target 8 because its Java 8 release symbols were unavailable. This tests bytecode but does not enforce the full Java 8 API surface.

```bash
set -euo pipefail
m=fr/testudo/spacecorsair/mod
o=$(mktemp -d)
cp=tools/android-4.1.1.4.jar:work/stubcls
mkdir -p "$o"/{classes,tests,extra}
javac -source 8 -target 8 -nowarn -cp "work/game_v168.jar:$cp" -d "$o/classes" src/java/$m/*.java
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o "$o/game.dex"
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$o/game.jar" "$o/game.dex"
tests=(V17b.java V30.java V34.java V35.java V37W.java V42.java V44S.java
       $m/{B2ArenaAI,V49,V60U,VBudget,VCCEF,VDim,VDrone,VElite,VFx1,VFx2,VHeli,VIron,VKret,VParts,VReav,VReso,VScar,VVent}.java)
cp=$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls
for game in "$o/classes:$PWD/work/game_v168.jar" "$o/game.jar"; do
  javac -source 8 -target 8 -nowarn -cp "$game:$cp" -d "$o/tests" "${tests[@]/#/work/dtest/}"
  for t in "${tests[@]}"; do
    c=${t%.java}
    (cd work/dtest && java -Xverify:all -cp "$o/tests:$game:$cp" "${c//\//.}") > "$o/log"
    tail -1 "$o/log"
    if grep -E 'FAIL|^VERIFY|^init-other' "$o/log"; then exit 1; fi
    if [[ $c != V17b ]]; then grep -Eq 'VALUES-OK|VERIFY-OK|B2 AI OK' "$o/log"; fi
  done
  javac -source 8 -target 8 -nowarn -cp "$game:$cp" -d "$o/extra" codex/tools/b2-08/*.java codex/tools/b2-08/jvm/android/util/FloatMath.java work/dtest/V17.java work/dtest/$m/FrameParity.java
  java -Xverify:all -cp "$o/extra:$game:$cp" fr.testudo.spacecorsair.mod.FrameParity
  java -Xverify:all -cp "$o/extra:$game:$cp" V17
done
```
