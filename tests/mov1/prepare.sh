#!/bin/bash
# MOV1 on the runner: the v51 candidate built from this commit, the movies rendered from it, and a test pack for build 58.
set -euo pipefail
O=$PWD/mov1; mkdir -p "$O/apk" "$O/src/video" "$O/src/covers" out
curl -sSfL -o "$O/v50.apk" https://github.com/JosePriet/docker-android/releases/download/v50/space-corsair-mod.apk
echo "f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2  $O/v50.apk" | sha256sum -c -
unzip -qo "$O/v50.apk" 'res/drawable-nodpi-v4/*' 'res/raw/*' -d "$O/apk"
sudo apt-get update -qq || true
sudo apt-get install -y -qq ffmpeg >/dev/null
sudo python3 -m pip install -q --break-system-packages numpy==2.5.3 scipy==1.18.1 opencv-python-headless==5.1.0.95
python3 -I tools/cinematic/render.py "$PWD" "$O/apk/res/drawable-nodpi-v4" "$O/src/video"
cp tests/mov1/covers/*.webp work/packcovers/covers/index.json "$O/src/covers/"
python3 -I tools/updates/pack_build.py "$O/src" "$O/movies-58-1.zip" --id movies-58-1 --build 58
python3 -I tools/updates/pack_build.py "$O/src" "$O/movies-57-1.zip" --id movies-57-1 --build 57   # for the comparison with the released v50
sha256sum "$O"/src/video/*.mp4 "$O"/movies-5?-1.zip | tee out/mov1_media.txt

# The candidate itself must not become public (this repository is), so the runner builds it. As in
# scripts/test-build-integrity.sh the test key and its pin exist only in a disposable clone. The APK stays outside out/.
B=$O/build; [ -n "${JAVA_HOME_21_X64:-}" ] && export JAVA_HOME=$JAVA_HOME_21_X64 PATH=$JAVA_HOME_21_X64/bin:$PATH
# tools/sim/pace_check.py does not start on the runner's Python 3.14 ("25%" in an argparse help text): BUILD_PY is a 3.13.
P=$(dirname "${BUILD_PY:-$(command -v python3)}"); export LD_LIBRARY_PATH=$P/../lib
"$P/python3" -c 'import PIL' 2>/dev/null || "$P/python3" -m pip install -q pillow
git clone --quiet --no-local "$PWD" "$B"
( cd "$B"; export PATH=$P:$PATH; python3 --version
  keytool -genkeypair -keystore work/key.p12 -storetype PKCS12 -storepass android -keypass android -alias fixture \
    -keyalg RSA -keysize 2048 -dname CN=Disposable -validity 30 2>/dev/null
  keytool -exportcert -keystore work/key.p12 -storepass android -alias fixture 2>/dev/null | sha256sum | cut -d' ' -f1 >scripts/release-cert.sha256
  MODVER_NAME=v51 bash scripts/check.sh 58 )
unset LD_LIBRARY_PATH
mkdir -p scenario/tests/apks; A=scenario/tests/apks/space-corsair-v51.apk
cp "$B/out/space-corsair-mod-signed-v58.apk" $A; mv "$O/v50.apk" scenario/tests/apks/space-corsair-v50.apk
# Same content as the candidate out/space-corsair-mod-signed-v58.apk (sha256 d19bce94...) apart from the signature:
# every other file byte for byte, and the disassembled code.
unzip -p $A classes.dex >"$O/c.dex"
( cd "$B"; java -cp "$(cat tools/cp.txt)" org.jf.baksmali.Main d "$O/c.dex" -o "$O/smali" )
code=$(cd "$O/smali" && find . -name '*.smali' | LC_ALL=C sort | xargs cat | sha256sum | cut -d' ' -f1)
{ grep -vE '^#' "$B/out/space-corsair-mod-signed-v58.apk.build"; echo "files $(python3 -I tests/mov1/apk_digest.py $A)"; echo "code $code"; } | tee out/mov1_apk.txt
if grep -qx 'files 4467eccfc7205803188a167f6e47881331c90e51453aad5b03a25b66547fb2f3 1132 entries' out/mov1_apk.txt &&
   grep -qx 'code 0486187e8e080791e044925f539b6a68846759cef348a8b114a4cea78977f4bf' out/mov1_apk.txt; then echo "same as the candidate"
else echo "NOT the candidate"; git -C "$B" diff --stat | tail -30; fi | tee -a out/mov1_apk.txt   # verdict.py requires the first
mkdir -p out/movies && cp "$O"/src/video/*.mp4 out/movies/
