#!/bin/bash
# Run the pinned emulator scenario with its own fixtures. Defer the verdict
# until after upload. Even a missing status file is a failure.
set -euo pipefail
mkdir -p out scenario/tests/apks
rm -f out/{test.exit,progress.txt,install.txt,ui_r47_after.xml,ui_r49_after.xml,ui_r50_after.xml,ui_r50_flight.xml,logcat_live.txt}
ln -s "$PWD/out" scenario/out
cd scenario
rc=0
timeout --kill-after=15s "${SCENARIO_LIMIT:-1800}" bash tests/run.sh "$1" || rc=$?
printf '%d\n' "$rc" >out/test.exit
echo "Emulator scenario $STAGE exited $rc"
