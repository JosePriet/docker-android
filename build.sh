#!/bin/bash
# bash build.sh BUILD_NUMBER, e.g. MODVER_NAME=v47 bash build.sh 54
set -euo pipefail
cd "$(dirname "$0")"
V=${1:-33}
[[ $V =~ ^[1-9][0-9]{0,8}$ ]] || { echo "invalid build number" >&2; exit 2; }
NAME=${MODVER_NAME:-v$V}
FILE=space-corsair-mod-signed-v$V.apk
mkdir -p out
# One writer per checkout. Never reuse last run's DEX, smali, signer or test classes.
exec 9>out/.build.lock
flock -n 9 || { echo "another build is running" >&2; exit 1; }
clear_candidate() {
    rm -f -- "$FILE" "$FILE.build" "out/$FILE" "out/$FILE.build"
}
clear_candidate
[[ $NAME =~ ^v[0-9][A-Za-z0-9._-]{0,63}$ ]] || { echo "invalid version label" >&2; exit 2; }
RUN=$(mktemp -d "$PWD/out/.candidate.XXXXXXXX")
cleanup() {
    rc=$?
    if (( rc != 0 )); then clear_candidate; fi
    rm -rf -- "$RUN"
    exit "$rc"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
SOURCE=$(git rev-parse --verify HEAD)
echo "Building $NAME ($V) from $SOURCE"
MOD=fr/testudo/spacecorsair/mod
W=$RUN/work
mkdir -p "$W/modcls" "$W/dtest"
javac --release 8 -nowarn -cp work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls \
    -d "$W/modcls" src/java/"$MOD"/*.java
test -s "$W/modcls/$MOD/ModTitan.class"
test -s "$W/modcls/$MOD/ModUi.class"
jar cf "$W/mod.jar" -C "$W/modcls" fr
java -cp tools/d2j/dalvik-dx-9.0.0_r3.jar com.android.dx.command.Main \
    --dex --min-sdk-version=14 --output="$W/mod.dex" "$W/mod.jar"
test -s "$W/mod.dex"
CP=$(cat tools/cp.txt)
java -cp "$CP" org.jf.baksmali.Main d "$W/mod.dex" -o "$W/modsmali"
test -s "$W/modsmali/$MOD/ModTitan.smali"
cp -a work/smali "$W/smali"
rm -rf "$W/smali/$MOD"
cp -a "$W/modsmali/$MOD" "$W/smali/$MOD"
java -cp "$CP" org.jf.smali.Main a -a 15 "$W/smali" -o "$W/classes.dex"
test -s "$W/classes.dex"
java -cp "tools/d2j/*" com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$W/game.jar" "$W/classes.dex"
test -s "$W/game.jar"

# Run the freshly compiled tests against the actual assembled DEX. V60U uses
# relative paths to the patch maker and art. V49 writes its fixture in dtest.
ln -s "$PWD/tools" "$RUN/tools"
ln -s "$PWD/work/modart" "$W/modart"
ln -s "$PWD/work/packart_stages" "$W/packart_stages"
TEST_CP="$W/game.jar:$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls"
tests=(V17b V17 V30 V34 V35 V37W V42 V44S
       "$MOD"/{V49,V60U,VScar,VKret,VElite,VReso,VDrone,VIron,VVent,VFx1,VFx2,VParts,VBudget,VDim,VReav,VHeli,VCCEF,B2ArenaAI,VJournal,VDoom,VX0,VPrologue,VLaunch,VTestKit,VPity,VGear,VLogin})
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
python3 -I scripts/wreck_revisions.py
python3 -I scripts/hull_assets.py | tee -a "$RUN/jvm.log"
bash scripts/check.sh --markers "$RUN/jvm.log"
python3 -I tools/sim/pace_check.py "$RUN/econ_report.md" | tee "$RUN/pace.log"
grep -qx 'PACE-OK' "$RUN/pace.log"
cp "$RUN/econ_report.md" out/econ_report.md

# The stage pack must never leak into the base APK.
shopt -s nullglob
declare -A seen=()
assets=()
for f in work/modart/*.{png,webp}; do
    base=${f##*/}
    stem=${base%.*}
    [[ -z ${seen[$stem]+x} ]] || { echo "duplicate modart: $stem" >&2; exit 1; }
    [[ ! $stem =~ _stage[0-9] ]] || { echo "stage belongs in packart_stages: $stem" >&2; exit 1; }
    seen[$stem]=1
    assets+=("+assets/modart/$base=$f")
done
for f in work/modsfx/*.ogg; do assets+=("+assets/modsfx/${f##*/}=$f"); done
for f in work/modmusic/*.ogg; do assets+=("res/raw/${f##*/}=$f"); done
if [[ -n ${DEV_KEY_FILE:-} ]]; then
    test -f "$DEV_KEY_FILE"
    assets+=("+assets/corsair_dev.key=$DEV_KEY_FILE")
fi
cp -a i18n "$RUN/i18n"
rm -f "$RUN/i18n/lang/es_full.json"
ln -s "$PWD/src" "$RUN/src"
python3 -I i18n/lang/build_es_json.py "$RUN"
ES=$RUN/i18n/lang/es_full.json
python3 -I -c 'import json,sys; json.load(open(sys.argv[1], encoding="utf-8"))' "$ES"
BASE=base/space-corsair-mod-signed-v12.apk
LABEL="mod $NAME (base 1.5.1)"
SET_STRINGS="app_version=$LABEL" python3 -I es/add_locale.py "$BASE" i18n/values-es "$W/resources.arsc" es fr
python3 -I src/set_version_code.py "$BASE" "$((1000 + V))" "$LABEL" "$W/AndroidManifest.xml"
python3 -I src/add_permission.py "$W/AndroidManifest.xml" android.permission.REQUEST_INSTALL_PACKAGES
# Dark start window without a title: Theme.Black.NoTitleBar.Fullscreen (ModEntry.window restores the menus' theme).
python3 -I src/set_theme.py "$W/AndroidManifest.xml" .activity.Main 0x0103000a
python3 -I src/rebuild.py "$BASE" "$W/unsigned.apk" "classes.dex=$W/classes.dex" \
    "resources.arsc=$W/resources.arsc" "AndroidManifest.xml=$W/AndroidManifest.xml" \
    "+assets/lang/es.json=$ES" "${assets[@]}"
unzip -tq "$W/unsigned.apk"
SIGNER=tools/uber-apk-signer-1.3.0.jar
javac -cp "$SIGNER" -d "$W" src/VerifyApk.java src/Sign.java
test -f work/key.p12 || { echo "work/key.p12 missing: signing unavailable" >&2; exit 1; }
java -cp "$W:$SIGNER" Sign "$W/unsigned.apk" "$RUN/$FILE" work/key.p12 \
    scripts/release-cert.sha256 "$NAME" "$V" "$SOURCE"
for entry in classes.dex resources.arsc AndroidManifest.xml; do
    unzip -p "$RUN/$FILE" "$entry" | cmp - "$W/$entry"
done
size=$(stat -c %s "$RUN/$FILE")
echo "APK size: $size bytes"
(( size < 90000000 )) || { echo "APK must be under 90 MB" >&2; exit 1; }
if (( size > 85000000 )); then echo "WARNING: APK over 85 MB"; fi

# Publish only after all checks. Keep the legacy root copy and its sidecar.
test -s "$RUN/$FILE.build"
mv "$RUN/$FILE.build" "out/$FILE.build"
cp "out/$FILE.build" "$FILE.build"
mv "$RUN/$FILE" "out/$FILE"
cp "out/$FILE" "$RUN/root-copy"
mv "$RUN/root-copy" "$FILE"
# Refresh the committed snapshots (CLAUDE.md: built mod smali and the ES dictionary are
# committed with each build). Only a fully verified run reaches this point.
rm -rf "work/smali/$MOD"
cp -a "$W/modsmali/$MOD" "work/smali/$MOD"
cp "$ES" i18n/lang/es_full.json
echo BUILD-OK
