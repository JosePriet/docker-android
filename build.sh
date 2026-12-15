#!/bin/bash
# Build the signed mod APK (fail fast). Run from the repo root: bash build.sh <version>
set -e -o pipefail
V=${1:-33}   # mod version: bash build.sh 32
mkdir -p out
test -f work/key.p12 || { echo "work/key.p12 missing: copy the signing key here (see CLAUDE.md)"; exit 1; }
rm -rf work/modcls && mkdir work/modcls
javac --release 8 -nowarn -cp work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls -d work/modcls src/java/fr/testudo/spacecorsair/mod/*.java 2>&1 | grep -v "JAVA_TOOL\|Note:" || true
test -f work/modcls/fr/testudo/spacecorsair/mod/ModTitan.class && test -f work/modcls/fr/testudo/spacecorsair/mod/ModUi.class
n=$(ls work/modcls/fr/testudo/spacecorsair/mod/*.class | wc -l); echo "mod classes: $n"
(cd work/modcls && rm -f ../mod.jar && jar cf ../mod.jar fr)
java -cp tools/d2j/dalvik-dx-9.0.0_r3.jar com.android.dx.command.Main --dex --min-sdk-version=14 --output=work/mod.dex work/mod.jar 2>&1 | grep -v JAVA_TOOL || true
rm -rf work/modsmali && java -cp "$(cat tools/cp.txt)" org.jf.baksmali.Main d work/mod.dex -o work/modsmali 2>&1 | grep -v JAVA_TOOL || true
test -f work/modsmali/fr/testudo/spacecorsair/mod/ModTitan.smali
rm -rf work/smali/fr/testudo/spacecorsair/mod && cp -r work/modsmali/fr/testudo/spacecorsair/mod work/smali/fr/testudo/spacecorsair/
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o work/classes_v${V}.dex 2>&1 | grep -v JAVA_TOOL || true
java -cp "tools/d2j/*" com.googlecode.dex2jar.tools.Dex2jarCmd -f -o work/game_v${V}.jar work/classes_v${V}.dex 2>&1 | tail -1
(cd work/dtest && java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V17b 2>&1 | grep -v JAVA_TOOL | grep -v "^ok" ; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V17 2>&1 | grep -c "^ok ")
(cd work/dtest && rm -f V30.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V30.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V30 2>&1 | grep -v JAVA_TOOL | grep "V30 VERIFY-OK")
# v34: value checks of the v34 rules (prints every FAIL line; must end with V34 VALUES-OK)
(cd work/dtest && rm -f V34.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V34.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V34 2>&1 | grep -v JAVA_TOOL | grep -v "^ok " ; java -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V34 2>&1 | grep -q "V34 VALUES-OK")
# v35: value checks of the v35 rules (refits, AI score, wreck timers, pursuit, prices, missions); must end with V35 VALUES-OK
(cd work/dtest && rm -f V35.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V35.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V35 2>&1 | grep -v JAVA_TOOL | grep -v "^ok " ; java -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V35 2>&1 | grep -q "V35 VALUES-OK")
# v37 wrecks: blast push, hit brake and cap, beam line test; must end with V37W VALUES-OK
(cd work/dtest && rm -f V37W.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V37W.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V37W 2>&1 | grep -v JAVA_TOOL | grep -v "^ok " ; java -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V37W 2>&1 | grep -q "V37W VALUES-OK")
# v42 police escalation maths; must end with V42 VALUES-OK
(cd work/dtest && rm -f V42.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V42.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V42 2>&1 | grep -v JAVA_TOOL | grep -v "^ok " ; java -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V42 2>&1 | grep -q "V42 VALUES-OK")
# v44 station turret rules; must end with V44S VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f V44S.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V44S.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls V44S 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v49 LAN co-op: render-list round trip, shot mirror, link; must end with V49 VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/V49.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/V49.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.V49 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v45 in-game updates: manifest signature, pack safety + layering, .scp delta; must end with V60U VALUES-OK
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/V60U.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/V60U.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.V60U 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# Damage states (owner 2026-11-28/30): grid, mark snapping, repair, wreck variants, variant data; must end with VSCAR VALUES-OK (check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VScar.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VScar.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VScar 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# Kre'tari Brood-Mother regeneration (owner 2026-12-02); must end with VKRET VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VKret.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VKret.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VKret 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v62 elite police / CCEF rules (owner 2026-12-02); must end with VELITE VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VElite.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VElite.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VElite 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v64 Resolute shield emitters (owner 2026-12-02/03); must end with VRESO VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VReso.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VReso.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VReso 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v65 Spartan drone boats (owner 2026-12-02); must end with VDRONE VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VDrone.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VDrone.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VDrone 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v68 Ironclad armour (owner 2026-12-02); must end with VIRON VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VIron.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VIron.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VIron 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v73 Crucible stern vents (owner note 2026-12-08); must end with VVENT VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VVent.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VVent.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VVent 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# FX batch 1 shield break, speed ring, seams, barrel heat (owner picks 2026-12-14); must end with VFX1 VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VFx1.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VFx1.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VFx1 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# FX batch 2 faction signatures (owner picks 2026-12-14); must end with VFX2 VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VFx2.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VFx2.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VFx2 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# FX item 4 moving parts (owner picks 2026-12-15); must end with VPARTS VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VParts.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VParts.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VParts 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# FX batch 0 quality tiers + additive cap (owner pick 2026-12-14); must end with VBUD VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VBudget.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VBudget.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VBudget 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v67 Kre'tari dimension shift (owner 2026-12-02); must end with VDIM VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VDim.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VDim.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VDim 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# Reaver blood drain (owner 2026-12-02/03); must end with VREAV VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VReav.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VReav.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VReav 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# v66 Helion cloak (owner 2026-12-02); must end with VHELI VALUES-OK (checked by scripts/check.sh)
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VHeli.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VHeli.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VHeli 2>&1 | grep -v JAVA_TOOL | grep -v "^ok ")
# CCEF hunt rules (owner 2026-11-22); must end with VCCEF VALUES-OK (checked by scripts/check.sh). Also the PR #6 AI decision checks (B2 AI OK).
(cd work/dtest && rm -f fr/testudo/spacecorsair/mod/VCCEF.class fr/testudo/spacecorsair/mod/B2ArenaAI.class && javac -nowarn -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr/testudo/spacecorsair/mod/VCCEF.java fr/testudo/spacecorsair/mod/B2ArenaAI.java 2>&1 | grep -v JAVA_TOOL || true; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.VCCEF 2>&1 | grep -v JAVA_TOOL | grep -v "^ok "; java -Xverify:all -cp .:../game_v${V}.jar:../../tools/android-4.1.1.4.jar:../stubcls fr.testudo.spacecorsair.mod.B2ArenaAI 2>&1 | grep -v JAVA_TOOL)
# v30: modart is lossless WebP (ModArt.open tries <name>.webp, then <name>.png); each name must ship once
shopt -s nullglob
dups=$(for f in work/modart/*.png work/modart/*.webp; do b=$(basename "$f"); echo "${b%.*}"; done | sort | uniq -d)
test -z "$dups" || { echo "modart names present as both .png and .webp: $dups"; exit 1; }
# APK size rule (owner 2026-11-30/12-01): refit-stage art ships as the downloaded stages asset pack, never in the APK
stg=$(find work/modart -maxdepth 1 -name '*_stage[0-9]*' -printf '%f\n')
test -z "$stg" || { echo "refit-stage art belongs in work/packart_stages/modart (asset pack), not work/modart: $stg"; exit 1; }
ADDS=$(for f in work/modart/*.png work/modart/*.webp; do echo -n "+assets/modart/$(basename $f)=$f "; done; for f in work/modsfx/*.ogg; do echo -n "+assets/modsfx/$(basename $f)=$f "; done)
# v36: louder copies of the quiet stock music tracks replace res/raw/<name>.ogg (stored entries, same names)
MUSIC=$(for f in work/modmusic/*.ogg; do echo -n "res/raw/$(basename $f)=$f "; done)
shopt -u nullglob
# v30: Spanish resources (es locale in resources.arsc) + mod dictionary
python3 -I i18n/lang/build_es_json.py . >/dev/null   # second check S2: the dictionary is rebuilt every build (new ES strings always ship)
test -f i18n/values-es/strings.xml && test -f i18n/lang/es_full.json
# v30: the phone's app info shows the mod version (versionName = app_version string) and versionCode climbs per release
# fix list 2A (owner 2026-11-17): DEV_KEY_FILE=<path> builds the private DEV APK (the key ships as an asset; never in git)
if [ -n "$DEV_KEY_FILE" ]; then test -f "$DEV_KEY_FILE" || { echo "DEV_KEY_FILE missing"; exit 1; }; ADDS="$ADDS +assets/corsair_dev.key=$DEV_KEY_FILE"; fi
MODVER=$V
# v43a: the release tag can differ from the build number (the owner keeps the number small).
# MODVER_NAME overrides only what the phone shows; versionCode still climbs with the build number.
MODNAME=${MODVER_NAME:-v$MODVER}
SET_STRINGS="app_version=mod $MODNAME (base 1.5.1)" python3 -I es/add_locale.py base/space-corsair-mod-signed-v12.apk i18n/values-es work/resources_v${V}.arsc es fr
python3 -I src/set_version_code.py base/space-corsair-mod-signed-v12.apk $((1000 + MODVER)) "mod $MODNAME (base 1.5.1)" work/AndroidManifest_v${V}.xml
python3 -I src/add_permission.py work/AndroidManifest_v${V}.xml android.permission.REQUEST_INSTALL_PACKAGES   # v45 in-game updates (PackageInstaller)
python3 -I -c "import json,sys; json.load(open(sys.argv[1],encoding='utf-8'))" i18n/lang/es_full.json
python3 -I src/rebuild.py base/space-corsair-mod-signed-v12.apk work/unsigned${V}.apk classes.dex=work/classes_v${V}.dex resources.arsc=work/resources_v${V}.arsc AndroidManifest.xml=work/AndroidManifest_v${V}.xml +assets/lang/es.json=i18n/lang/es_full.json $MUSIC $ADDS | tail -1
unzip -tq work/unsigned${V}.apk
java -cp tools/uber-apk-signer-1.3.0.jar:work Sign work/unsigned${V}.apk out/space-corsair-mod-signed-v${V}.apk work/key.p12 android 2>&1 | grep -v JAVA_TOOL
unzip -p out/space-corsair-mod-signed-v${V}.apk classes.dex | cmp - work/classes_v${V}.dex
unzip -p out/space-corsair-mod-signed-v${V}.apk resources.arsc | cmp - work/resources_v${V}.arsc
cp out/space-corsair-mod-signed-v${V}.apk ./
# APK size rule (owner 2026-12-01): the APK stays at or under 90 MB (decimal); art that does not fit ships as an asset pack
SZ=$(stat -c %s out/space-corsair-mod-signed-v${V}.apk)
echo "APK size: $SZ bytes"
test "$SZ" -le 90000000 || { echo "APK over 90 MB ($SZ bytes): move art to an asset pack (tools/updates/README.md)"; exit 1; }
test "$SZ" -le 85000000 || echo "WARNING: APK over 85 MB ($SZ bytes); less than 5 MB left under the 90 MB limit"
echo BUILD-OK
