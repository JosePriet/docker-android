#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
# build.sh calls this gate before signing, including for direct builds.
if [[ ${1:-} == --markers ]]; then
    log=$2
    if grep -E '^(FAIL|VERIFY) |(VALUES-FAIL|VERIFY-FAIL| FAILED |!!! )' "$log"; then exit 1; fi
    for marker in 'V30 VERIFY-OK' 'V42 VALUES-OK' 'B2 AI OK' 'JOURNAL OK' 'VX0 FLIGHT-OK' \
        V{34,35,37W,44S,49,60U,SCAR,KRET,ELITE,RESO,DRONE,IRON,VENT,FX1,FX2,PARTS,BUD,DIM,REAV,HELI,CCEF,DOOM,X0,PROLOGUE,LAUNCH,TESTKIT,PITY,GEAR,LOGIN}' VALUES-OK'; do
        grep -Eq "^$marker( |$)" "$log" || { echo "missing $marker" >&2; exit 1; }
    done
    grep -Eq '^HULL-ASSETS OK: [1-9][0-9]* images with layers$' "$log" || {
        echo "missing HULL-ASSETS OK" >&2
        exit 1
    }
    exit 0
fi
V=${1:-33}
[[ $V =~ ^[1-9][0-9]{0,8}$ ]] || exit 2
mkdir -p out
log=$(mktemp "out/.build-v$V.XXXXXXXX")
rc=0
bash build.sh "$V" >"$log" 2>&1 || rc=$?
if (( rc == 0 )) && ! grep -qx BUILD-OK "$log"; then rc=1; fi
mv "$log" "out/build-v$V.log"
if (( rc != 0 )); then
    echo "FAIL v$V (exit $rc), log: out/build-v$V.log"
    tail -12 "out/build-v$V.log"
    exit "$rc"
fi
echo "PASS v$V: out/space-corsair-mod-signed-v$V.apk (log: out/build-v$V.log)"
