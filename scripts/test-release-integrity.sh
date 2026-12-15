#!/bin/bash
# Offline exercise of the upload gate using the historical v47 APK. All writes
# (including the synthetic record and disposable signer) are in a scratch copy.
set -euo pipefail
jar=$(realpath "${1:?path to uber-apk-signer-1.3.0.jar}")
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp"/{release,apk,scripts}
cp scripts/{VerifyApk.java,release-cert.sha256,verify-release.sh} "$tmp/scripts/"
f=apk/space-corsair-mod-signed-v47.apk
original=$PWD/$f
cd "$tmp"
export GITHUB_ENV=$tmp/env
echo v47 >release/VERSION
cp "$original" "$f"
# v47 predates build records. Fixed values are from the public binary and notes.
cat >good.build <<'RECORD'
source_sha=c88513ed638c2869a43f0d435b111c1905edf9e5
version=v47
version_code=1054
size=73290365
apk_sha256=cc7bb2bac4c1944bc5c9aae2df76c518246774a5d034fe451bc99af5be12d556
dex_sha256=8974894804cdfe283b0c5016650b9a1927929a33fe30dd9f2791d6076e1ed1a4
signer_sha256=19f4639fe35f87c1f6a717a585330f796b9caeba51b066a923d958fcee6eb620
verified=true
RECORD
cp good.build "$f.build"
reject() {
    local rc=0
    : >"$GITHUB_ENV"
    bash scripts/verify-release.sh "$jar" >result 2>&1 || rc=$?
    if [[ $rc == 0 ]] || ! grep -Fq "$1" result; then cat result; exit 1; fi
    test ! -e space-corsair-mod.apk && test ! -e SHA256SUMS || exit 1
    test ! -s "$GITHUB_ENV"
    echo "exit $rc, rejected $1"
}
# Synthetic references exist only in the fixture. Never stage them.
evidence="$f.build.approval"
reject 'missing release approval'
grep -E '^(version|version_code|source_sha|apk_sha256)=' good.build >"$evidence"
for gate in emulator cross_review directive_audit owner; do
    reject "missing approval evidence: $gate"
    echo "$gate=PASS disposable-local-fixture" >>"$evidence"
done
cp "$evidence" matching
for key in apk_sha256 source_sha version version_code; do
    sed "s/^$key=.*/$key=stale/" matching >"$evidence"
    reject "approval mismatch: $key"
done
sed 's/^owner=.*/owner=FAIL fixture/' matching >"$evidence"
reject 'missing approval evidence: owner'
sed 's/^owner=.*/owner=PASS/' matching >"$evidence"
reject 'missing approval evidence: owner'
cp matching "$evidence"
bash scripts/verify-release.sh "$jar"
cmp "$original" space-corsair-mod.apk
sha256sum -c SHA256SUMS
grep -qx VERSION=v47 "$GITHUB_ENV"
rm "$f.build"
reject 'missing build record'
for field in apk_sha256 dex_sha256 verified version_code size; do
    sed "s/^$field=.*/$field=wrong/" good.build >"$f.build"
    reject "build record mismatch: $field"
done
cp good.build "$f.build"
echo v48 >release/VERSION
cp "$original" apk/space-corsair-mod-signed-v48.apk
sed 's/version=v47/version=v48/' good.build >apk/space-corsair-mod-signed-v48.apk.build
reject 'version mismatch'
echo v47 >release/VERSION
truncate -s 90000000 "$f"
reject 'APK must be under 90000000 bytes'
cp "$original" "$f"
echo changed >extra.txt
zip -q "$f" extra.txt
reject 'APK verification failed'
cp "$original" "$f"
keytool -genkeypair -keystore fixture.p12 -storetype PKCS12 -storepass android \
    -keypass android -alias fixture -keyalg RSA -keysize 2048 -dname CN=Disposable -validity 2
keytool -exportcert -keystore fixture.p12 -storepass android -alias fixture |
    sha256sum | cut -d' ' -f1 >scripts/release-cert.sha256
reject 'unexpected APK signer certificate'
# Re-sign to ensure these fail specifically on asset policy, even with a valid
# signature, matching certificate, APK digest, version and size.
for path in assets/corsair_dev.key assets/modart/test_sprite.webp; do
    cp "$original" unsigned.apk
    zip -qd unsigned.apk 'META-INF/*'
    mkdir -p "$(dirname "$path")"
    echo fixture >"$path"
    zip -q unsigned.apk "$path"
    java -cp "$jar" com.android.apksigner.ApkSignerTool sign --ks fixture.p12 \
        --ks-pass pass:android --out "$f" unsigned.apk
    sed -e "s/^signer_sha256=.*/signer_sha256=$(cat scripts/release-cert.sha256)/" \
        -e "s/^size=.*/size=$(stat -c %s "$f")/" \
        -e "s/^apk_sha256=.*/apk_sha256=$(sha256sum "$f" | cut -d' ' -f1)/" good.build >"$f.build"
    reject "private/test asset $path"
done
echo 'RELEASE INTEGRITY OK'
