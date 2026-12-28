#!/bin/bash
# builds the test music app with the runner's Android SDK: build.sh OUT.apk
set -euo pipefail
D=$(cd "$(dirname "$0")" && pwd); O=$(realpath -m "$1"); W=$(mktemp -d)
B=$(ls -d "$ANDROID_HOME"/build-tools/3[3-6]* | sort -V | tail -1); J=$(ls "$ANDROID_HOME"/platforms/android-3[3-6]*/android.jar | sort -V | tail -1); echo "$B $J"
"$B/aapt2" link -o "$W/a.apk" --manifest "$D/AndroidManifest.xml" -I "$J"
javac -nowarn --release 8 -cp "$J" -d "$W/c" "$D/fr/test/music/Play.java"
"$B/d8" --min-api 26 --lib "$J" --output "$W" $(find "$W/c" -name '*.class')
( cd "$W" && zip -q a.apk classes.dex )
"$B/zipalign" -f 4 "$W/a.apk" "$O"
keytool -genkeypair -keystore "$W/k" -storepass android -keypass android -alias t -keyalg RSA -keysize 2048 -dname CN=T -validity 30 2>/dev/null
"$B/apksigner" sign --ks "$W/k" --ks-pass pass:android "$O"; ls -l "$O"
