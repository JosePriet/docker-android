#!/bin/bash
# Run from the repo root. Use baseline only against the unmodified parent and its own dtest sources.
set -euo pipefail
MOD=fr/testudo/spacecorsair/mod
RUN=$(mktemp -d)
trap 'rm -rf "$RUN"' EXIT
W=$RUN/work
mkdir -p "$W/modcls" "$W/dtest"
ln -s "$PWD/tools" "$RUN/tools"
ln -s "$PWD/work/modart" "$W/modart"
ln -s "$PWD/work/packart_stages" "$W/packart_stages"
CP=$(cat tools/cp.txt)
assemble(){
  java -cp "$CP" org.jf.smali.Main a -a 15 "$1" -o "$W/classes.dex"
  java -cp "tools/d2j/*" com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$W/game.jar" "$W/classes.dex"
  sha256sum "$W/classes.dex"
}
tests=(V17b V17 V30 V34 V35 V37W V42 V44S
       "$MOD"/{V49,V60U,VScar,VKret,VElite,VReso,VDrone,VIron,VVent,VFx1,VFx2,VParts,VBudget,VDim,VReav,VHeli,VCCEF,B2ArenaAI,VJournal})
run(){
  rm -rf "$W/dtest"; mkdir "$W/dtest"
  TEST_CP="$W/game.jar:$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls"
  if [[ $1 == java ]]; then TEST_CP="$W/modcls:$TEST_CP"; fi
  sources=()
  for t in "${tests[@]}"; do sources+=("work/dtest/$t.java"); done
  javac -nowarn -cp "$TEST_CP" -d "$W/dtest" "${sources[@]}"
  (
    cd "$W/dtest"
    for t in "${tests[@]}"; do
        echo "Running ${t##*/}"
        java -Xverify:all -cp ".:$TEST_CP" "${t//\//.}"
    done
  ) 2>&1 | tee "$RUN/jvm.log"
  if grep -E '^(FAIL|VERIFY) |(VALUES-FAIL|VERIFY-FAIL| FAILED |!!! )' "$RUN/jvm.log"; then exit 1; fi
  for m in 'V30 VERIFY-OK' 'B2 AI OK' 'JOURNAL OK' V{34,35,37W,42,44S,49,60U,SCAR,KRET,ELITE,RESO,DRONE,IRON,VENT,FX1,FX2,PARTS,BUD,DIM,REAV,HELI,CCEF}' VALUES-OK'; do grep -Fq "$m" "$RUN/jvm.log" || exit 1; done
  echo "$1 PASS $(grep -c '^Running ' "$RUN/jvm.log")"
}
if [[ ${1:-} == baseline ]]; then
  assemble work/smali
  run committed
  exit
fi
javac --release 8 -nowarn -cp work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls -d "$W/modcls" src/java/"$MOD"/*.java
assemble work/smali
run java
jar cf "$W/mod.jar" -C "$W/modcls" fr
java -cp tools/d2j/dalvik-dx-9.0.0_r3.jar com.android.dx.command.Main --dex --min-sdk-version=14 --output="$W/mod.dex" "$W/mod.jar"
java -cp "$CP" org.jf.baksmali.Main d "$W/mod.dex" -o "$W/modsmali"
cp -a work/smali "$W/smali"
rm -rf "$W/smali/$MOD"
cp -a "$W/modsmali/$MOD" "$W/smali/$MOD"
rm "$W/game.jar" "$W/classes.dex"
assemble "$W/smali"
run assembled
