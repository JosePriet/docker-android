#!/bin/bash
# One command for build + JVM bytecode checks: bash scripts/check.sh [version]
# Full log: out/build-v<version>.log. Exit code = the build's exit code.
cd "$(dirname "$0")/.." || exit 2
V=${1:-33}; mkdir -p out; LOG=out/build-v$V.log
bash build.sh "$V" > "$LOG" 2>&1; rc=$?
if [ $rc -eq 0 ] && grep -q "BUILD-OK" "$LOG" && grep -q "V30 VERIFY-OK" "$LOG" && { [ "$V" -lt 34 ] || { grep -q "V34 VALUES-OK" "$LOG" && python3 -I tools/sim/pace_check.py out/econ_report.md >> "$LOG" && grep -q "PACE-OK" "$LOG"; }; } && { [ "$V" -lt 35 ] || grep -q "V35 VALUES-OK" "$LOG"; } && { [ "$V" -lt 37 ] || grep -q "V37W VALUES-OK" "$LOG"; } && { [ "$V" -lt 43 ] || grep -q "V44S VALUES-OK" "$LOG"; } && { [ "$V" -lt 49 ] || grep -q "V49 VALUES-OK" "$LOG"; } && { [ "$V" -lt 52 ] || grep -q "V60U VALUES-OK" "$LOG"; } && { [ "$V" -lt 52 ] || { grep -q "VCCEF VALUES-OK" "$LOG" && grep -q "B2 AI OK" "$LOG"; }; } && { [ "$V" -lt 53 ] || grep -q "VSCAR VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VKRET VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VELITE VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VRESO VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VREAV VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VHELI VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VDIM VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VIRON VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VVENT VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VBUD VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VFX1 VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VFX2 VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VPARTS VALUES-OK" "$LOG"; } && { [ "$V" -lt 53 ] || grep -q "VDRONE VALUES-OK" "$LOG"; }; then
  echo "PASS v$V: out/space-corsair-mod-signed-v$V.apk (log: $LOG)"
else
  [ $rc -eq 0 ] && rc=1
  echo "FAIL v$V (exit $rc), log: $LOG"; grep -nE "error|Error|FAIL|missing|VERIFY|Exception" "$LOG" | grep -v JAVA_TOOL | head -20; tail -5 "$LOG"
fi
exit $rc
