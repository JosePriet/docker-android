#!/bin/bash
# Private DEV twin of a release. Usage:
#   scripts/dev-build.sh <vNN> <build> <public.apk>
# Builds from the CURRENT checkout (must be the release source commit, clean), signs with
# the release key, adds assets/corsair_dev.key, verifies, writes to the private folder.
# Never stages, commits or publishes anything. Output stays in PRIVATE_DIR (outside git).
set -euo pipefail
cd "$(dirname "$0")/.."
NAME=${1:?version label, e.g. v49}
BUILD=${2:?build number, e.g. 56}
PUBLIC=${3:?public APK of this release (copy it outside out/ and the repo root first)}
KEYS=${KEYS_DIR:-/mnt/project-files/space-corsair/keys}
PRIVATE_DIR=${PRIVATE_DIR:-/mnt/project-files/space-corsair/private}
[[ $NAME =~ ^v[0-9][A-Za-z0-9._-]{0,63}$ ]] || { echo "invalid version label" >&2; exit 2; }
[[ $BUILD =~ ^[1-9][0-9]{0,8}$ ]] || { echo "invalid build number" >&2; exit 2; }
# Resolve first: a relative PRIVATE_DIR (e.g. "private") would otherwise pass the outside-the-repo check (Astra v49 #2).
PRIVATE_DIR=$(realpath -m -- "$PRIVATE_DIR")
case "$PRIVATE_DIR" in "$PWD"|"$PWD"/*) echo "PRIVATE_DIR must be outside the repository" >&2; exit 2;; esac
if [[ -n $(git status --porcelain --untracked-files=no -- . ':!out') ]]; then
    echo "working tree not clean: build from the exact release commit" >&2; exit 1
fi
test -f "$KEYS/dev.key" || { echo "dev key missing" >&2; exit 1; }
test -f work/key.p12 || cp "$KEYS/key.p12" work/key.p12
SRC=$(git rev-parse --short=8 HEAD)
# build.sh deletes out/ and root copies of the same build number: work on a private copy of the public APK.
PUB=$(mktemp -d)/public.apk
cp -- "$PUBLIC" "$PUB"
PUBLIC=$PUB
# build.sh also deletes and rewrites out/ and root copies (apk + .build) of this build number:
# back them up and restore them so the public build's files are never replaced by the DEV ones.
BK=$(mktemp -d)
F=space-corsair-mod-signed-v$BUILD.apk
for f in "$F" "$F.build" "out/$F" "out/$F.build"; do
    if [[ -e $f ]]; then mkdir -p "$BK/$(dirname "$f")"; cp -p -- "$f" "$BK/$f"; fi
done
restore() {
    for f in "$F" "$F.build" "out/$F" "out/$F.build"; do
        rm -f -- "$f"
        if [[ -e $BK/$f ]]; then cp -p -- "$BK/$f" "$f"; fi
    done
}
# Astra v49 #3: restore the public files and drop the temporary copies on every exit, failed builds included.
T=
cleanup() { restore; rm -rf -- "$BK" "$(dirname "$PUB")" ${T:+"$T"}; }
trap cleanup EXIT
MODVER_NAME=$NAME DEV_KEY_FILE=$KEYS/dev.key bash build.sh "$BUILD"
APK=$BK/dev-candidate.apk
cp -- "out/$F" "$APK"
restore
LIST=$(unzip -Z1 "$APK")
grep -qx 'assets/corsair_dev.key' <<<"$LIST" || { echo "corsair_dev.key missing" >&2; exit 1; }
size=$(stat -c %s "$APK")
(( size < 90000000 )) || { echo "DEV APK over 90 MB" >&2; exit 1; }
if [[ -n $PUBLIC ]]; then
    # dx output is not byte-reproducible (same source gives different classes.dex), so compare
    # the disassembly of both DEX files instead.
    T=$(mktemp -d)
    CPJ=$(cat tools/cp.txt)
    for n in pub dev; do
        f=$PUBLIC; [[ $n == dev ]] && f=$APK
        unzip -p "$f" classes.dex > "$T/$n.dex"
        java -cp "$CPJ" org.jf.baksmali.Main d "$T/$n.dex" -o "$T/$n" >/dev/null 2>&1
    done
    diff -rq "$T/pub" "$T/dev" >/dev/null || { echo "code differs from public APK (wrong source commit?)" >&2; exit 1; }
    PLIST=$(unzip -Z1 "$PUBLIC")
    ! grep -q 'corsair_dev.key' <<<"$PLIST" || { echo "public APK contains the dev key" >&2; exit 1; }
    echo "code identical to public APK (smali diff)"
else
    echo "WARNING: no public APK given, code parity not checked" >&2
fi
# build.sh refreshes tracked snapshots; the tree was clean before, so put them back.
git checkout -q -- work/smali i18n/lang/es_full.json
mkdir -p "$PRIVATE_DIR"
OUT=$PRIVATE_DIR/space-corsair-$NAME-build$BUILD-DEV-PRIVATE.apk
cp "$APK" "$OUT"
echo "DEV-BUILD-OK $OUT src=$SRC size=$size sha256=$(sha256sum "$OUT" | cut -d' ' -f1)"
echo "Record this SHA-256 in audits/$NAME-release-directive-audit.md. Never git add, never publish."
