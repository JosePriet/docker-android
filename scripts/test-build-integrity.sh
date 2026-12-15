#!/bin/bash
# Destructive fixtures live only in a disposable local clone of the committed tree.
# No release keystore or network is used. The clone starts with a real base APK.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
git clone --quiet --depth 1 --no-local "$PWD" "$tmp/game"
cd "$tmp/game"
unset DEV_KEY_FILE
export MODVER_NAME=v47-test
file=space-corsair-mod-signed-v54.apk
mkdir -p out "$tmp/bin"
export REAL_JAVA
REAL_JAVA=$(command -v java)
cat >"$tmp/bin/java" <<'WRAPPER'
#!/bin/bash
case " $* " in
  *" com.android.dx.command.Main "*) if [[ $FAIL_AT == dex ]]; then echo "injected dex failure"; exit 73; fi ;;
  *" org.jf.smali.Main "*) if [[ $FAIL_AT == smali ]]; then echo "injected smali failure"; exit 74; fi ;;
esac
exec "$REAL_JAVA" "$@"
WRAPPER
chmod +x "$tmp/bin/java"
export PATH="$tmp/bin:$PATH"
# Seed output locations used by the old build, including both signed copies.
seed() {
    local old=base/space-corsair-mod-signed-v12.apk
    for f in "$file" "out/$file" work/unsigned54.apk; do cp "$old" "$f"; done
    for f in "$file.build" "out/$file.build"; do echo stale >"$f"; done
    unzip -p "$old" classes.dex >work/classes_v54.dex
    cp work/classes_v54.dex work/mod.dex
    mkdir -p work/modsmali/fr/testudo/spacecorsair/mod
    cp work/smali/fr/testudo/spacecorsair/mod/ModTitan.smali work/modsmali/fr/testudo/spacecorsair/mod/
}
reject() {
    local rc=0
    seed
    FAIL_AT=$1 bash scripts/check.sh 54 >"$tmp/$1.log" 2>&1 || rc=$?
    [[ $rc == "$2" ]] && grep -Fq "$3" out/build-v54.log || {
        cat "$tmp/$1.log"; echo "unexpected $1 result $rc" >&2; exit 1;
    }
    for f in "$file" "out/$file" "$file.build" "out/$file.build"; do test ! -e "$f"; done
    if grep -qx BUILD-OK out/build-v54.log || compgen -G 'out/.candidate.*' >/dev/null; then exit 1; fi
    echo "$1: exit $rc, $3, no candidate or record"
}
reject dex 73 'injected dex failure'
reject smali 74 'injected smali failure'
python3 - <<'PY'
from pathlib import Path
p = Path('work/dtest/V42.java')
text = p.read_text()
needle = 'ModPolice.unlockedClass(0),-1,0'
assert text.count(needle) == 1
p.write_text(text.replace(needle, 'ModPolice.unlockedClass(0),99,0'))
PY
reject V42 1 'V42 VALUES-FAIL 1'
git restore work/dtest/V42.java
export FAIL_AT=none
# A fixture signer is accepted only in this clone, with its own temporary pin.
keytool -genkeypair -keystore work/key.p12 -storetype PKCS12 -storepass android \
    -keypass android -alias fixture -keyalg RSA -keysize 2048 -dname CN=Disposable -validity 2
cp scripts/release-cert.sha256 "$tmp/production.pin"
keytool -exportcert -keystore work/key.p12 -storepass android -alias fixture |
    sha256sum | cut -d' ' -f1 >scripts/release-cert.sha256
bash scripts/check.sh 54
cmp "$file" "out/$file"
cmp "$file.build" "out/$file.build"
grep -E '^(size|apk_sha256|dex_sha256|version_code)=' "$file.build"
test "$(grep -c '^Running ' out/build-v54.log)" -eq 27
grep -qx PACE-OK out/build-v54.log
grep -qx "source_sha=$(git rev-parse HEAD)" "$file.build"
grep -v 'V42 VALUES-OK' out/build-v54.log >"$tmp/no-v42"
if bash scripts/check.sh --markers "$tmp/no-v42"; then exit 1; fi
echo "missing V42 marker rejected"
# Use a nonexistent staging worktree. No test can reach a remote push.
export RELEASES_WT="$tmp/nonexistent"
stage_reject() {
    local rc=0
    bash scripts/release.sh "$1" "$file" fixture >"$tmp/stage.log" 2>&1 || rc=$?
    if [[ $rc == 0 ]] || ! grep -Fq "$2" "$tmp/stage.log"; then cat "$tmp/stage.log"; exit 1; fi
    echo "staging: exit $rc, $2"
}
stage_reject "$MODVER_NAME" 'missing release approval'
evidence="$file.build.approval"
grep -E '^(version|version_code|source_sha|apk_sha256)=' "$file.build" >"$evidence"
for gate in emulator cross_review directive_audit owner; do
    stage_reject "$MODVER_NAME" "missing approval evidence: $gate"
    echo "$gate=PASS disposable-local-fixture" >>"$evidence"
done
cp "$evidence" "$tmp/matching"
for key in apk_sha256 source_sha version version_code; do
    sed "s/^$key=.*/$key=stale/" "$tmp/matching" >"$evidence"
    stage_reject "$MODVER_NAME" "approval mismatch: $key"
done
cp "$tmp/matching" "$evidence"
stage_reject "$MODVER_NAME" 'not a checkout of branch releases'
stage_reject v48 'version mismatch'
rm "$file.build"
stage_reject "$MODVER_NAME" 'missing build record'
sed 's/^verified=true/verified=false/' "out/$file.build" >"$file.build"
stage_reject "$MODVER_NAME" 'build record mismatch: verified'
cp "out/$file.build" "$file.build"
# Invalid signature, then a correctly signed private fixture.
cp "$file" "$tmp/input.apk"
python3 - "$file" <<'PYZIP'
import sys, zipfile
with zipfile.ZipFile(sys.argv[1], 'a') as z:
    z.writestr('assets/corsair_dev.key', b'fixture')
PYZIP
stage_reject "$MODVER_NAME" 'APK verification failed'
jar=tools/uber-apk-signer-1.3.0.jar
javac -cp "$jar" -d "$tmp" src/{Sign,VerifyApk}.java
DEV_KEY_FILE=fixture java -cp "$tmp:$jar" Sign "$file" "$tmp/private.apk" work/key.p12 \
    scripts/release-cert.sha256 "$MODVER_NAME" 54 "$(git rev-parse HEAD)"
cp "$tmp/private.apk" "$file"
stage_reject "$MODVER_NAME" 'private/test asset'
cp "$tmp/input.apk" "$file"
cp "$tmp/production.pin" scripts/release-cert.sha256
stage_reject "$MODVER_NAME" 'unexpected APK signer certificate'
# Independently exercise the signer cleanup path with a valid disposable
# signature and the real public pin. Re-signing this input must be refused.
jar=tools/uber-apk-signer-1.3.0.jar
javac -cp "$jar" -d "$tmp" src/{Sign,VerifyApk}.java
rc=0
java -cp "$tmp:$jar" Sign "$file" "$tmp/reject.apk" work/key.p12 \
    scripts/release-cert.sha256 "$MODVER_NAME" 54 "$(git rev-parse HEAD)" >"$tmp/sign.log" 2>&1 || rc=$?
test "$rc" -eq 1
grep -Fq 'unexpected APK signer certificate' "$tmp/sign.log"
test ! -e "$tmp/reject.apk"
test ! -e "$tmp/reject.apk.build"
echo 'Sign: wrong certificate, exit 1, no APK or record'
truncate -s 90000000 "$file"
stage_reject "$MODVER_NAME" 'APK must be under 90 MB'
echo 'BUILD INTEGRITY OK'
