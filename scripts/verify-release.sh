#!/bin/bash
# Use the same apksig version and certificate as the game build. Check the
# exact bytes to be uploaded, with a record supplied by scripts/release.sh.
set -euo pipefail
cd "$(dirname "$0")/.."
JAR=${1:?path to the pinned uber-apk-signer JAR}
HASH=e1299fd6fcf4da527dd53735b56127e8ea922a321128123b9c32d619bba1d835
printf '%s  %s\n' "$HASH" "$JAR" | sha256sum --check -
V=$(cat release/VERSION)
[[ $V =~ ^v[0-9][A-Za-z0-9._-]{0,63}$ ]] || { echo "invalid release/VERSION" >&2; exit 1; }
F=apk/space-corsair-mod-signed-$V.apk
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
rm -f space-corsair-mod.apk SHA256SUMS
test -f "$F.build" || { echo "missing build record: $F.build" >&2; exit 1; }
cp "$F" "$TMP/space-corsair-mod.apk"
javac -cp "$JAR" -d "$TMP" scripts/VerifyApk.java
java -cp "$TMP:$JAR" VerifyApk "$TMP/space-corsair-mod.apk" "$F.build" scripts/release-cert.sha256 "$V"
unzip -tq "$TMP/space-corsair-mod.apk" >/dev/null
mv "$TMP/space-corsair-mod.apk" space-corsair-mod.apk
sha256sum space-corsair-mod.apk > SHA256SUMS
if [[ -n ${GITHUB_ENV:-} ]]; then printf 'VERSION=%s\n' "$V" >> "$GITHUB_ENV"; fi
