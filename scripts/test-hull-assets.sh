#!/bin/bash
# Self-test for scripts/hull_assets.py: a clean tree passes; a redrawn hull with stale layers, a resized glow mask,
# a wreck record without its file, and a ModParts key without an image each fail. Prints HULL-ASSETS TEST OK.
set -euo pipefail
cd "$(dirname "$0")/.."
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mk() {   # fresh tree: art dirs linked, the APK art dir copied (it is the one mutated), sources and lock copied
  rm -rf "$T/r"; mkdir -p "$T/r/work" "$T/r/src/java/fr/testudo/spacecorsair" "$T/r/records" "$T/r/base"
  cp -a work/modart "$T/r/work/modart"
  ln -s "$PWD/work/packart" "$T/r/work/packart"; ln -s "$PWD/work/packart_stages" "$T/r/work/packart_stages"
  cp work/wreckdata.json "$T/r/work/"; cp -a src/java/fr/testudo/spacecorsair/mod "$T/r/src/java/fr/testudo/spacecorsair/mod"
  cp records/hull-assets.lock.json "$T/r/records/"; ln -s "$PWD/base/space-corsair-mod-signed-v12.apk" "$T/r/base/"
}
run() { python3 -I scripts/hull_assets.py --root "$T/r" > "$T/out" 2>&1 && echo pass || echo fail; }
expect() {   # name, pass|fail, grep pattern
  local got; got=$(run)
  if [ "$got" != "$2" ] || ! grep -q -- "$3" "$T/out"; then echo "FAIL $1 (got $got)"; cat "$T/out"; exit 1; fi
  echo "ok $1"
}
mk; expect "clean tree" pass "HULL-ASSETS OK"
mk; python3 -I - "$T/r/work/modart/albatros.webp" <<'PY'
import sys
from PIL import Image
p = sys.argv[1]; im = Image.open(p).convert('RGBA'); im.transpose(Image.FLIP_LEFT_RIGHT).save(p, lossless=True)
PY
expect "redrawn hull, stale layers" fail "albatros changed but these layers did not: fxdata, glow_e, glow_l, wreck"
mk; python3 -I - "$T/r/work/modart/albatros_glow_e.webp" <<'PY'
import sys
from PIL import Image
p = sys.argv[1]; im = Image.open(p); im.resize((im.size[0] // 2, im.size[1] // 2)).save(p, lossless=True)
PY
expect "resized glow mask" fail "albatros_glow_e is"
mk; python3 -I - "$T/r/work/wreckdata.json" <<'PY'
import json, sys
p = sys.argv[1]; d = json.load(open(p)); d['albatros']['variants'].append(d['albatros']['variants'][0]); json.dump(d, open(p, 'w'))
PY
expect "wreck record without its file" fail "albatros lists 4 variants but wreck_albatros_v4 is missing"
mk; sed -i '0,/T.put("crimson_throne_stage1"/s//T.put("no_such_hull_stage1"/' "$T/r/src/java/fr/testudo/spacecorsair/mod/ModParts.java"
expect "parts key without image" fail "ModParts key no_such_hull_stage1 has no image"
mk; cp "$T/r/work/modart/albatros.webp" "$T/r/work/modart/wreck_albatros_v99.webp"
expect "orphan after gap" fail "wreck_albatros_v99 is not listed"
mk; rm "$T/r/work/modart/albatros_glow_e.webp"
expect "single removed layer" fail "albatros lost layers: glow_e"
mk; python3 -I - "$T/r/work/wreckdata.json" <<'PYTEST'
import json, sys
p = sys.argv[1]
d = json.load(open(p))
piece = d['albatros']['variants'][0][0]
piece.pop('canvas')
piece['atlas'][2] = piece['atlas'][0]
json.dump(d, open(p, 'w'))
PYTEST
expect "empty atlas rect" fail "albatros atlas rect out of range"
expect "missing canvas rect" fail "albatros canvas rect out of range"
mk; python3 -I - "$T/r/records/hull-assets.lock.json" <<'PYLOCK'
import json, sys
p = sys.argv[1]
d = json.load(open(p))
d['albatros']['source'] = 'work/packart/modart/albatros.webp'
with open(p, 'w') as f: json.dump(d, f)
PYLOCK
expect "moved between APK and pack" fail "albatros: source or layers differ"
mkdir -p "$T/staged/modart"
pack() { python3 -I tools/updates/pack_build.py "$T/staged" "$T/partial.zip" --id test --build "${1:-0}" > "$T/pack.log" 2>&1; }
cp work/modart/albatros_glow_e.webp "$T/staged/modart/"
if pack; then echo 'FAIL build-0 APK collision'; exit 1; fi
grep -q 'build-0 art shadows APK' "$T/pack.log"
pack 60
rm "$T/staged/modart/albatros_glow_e.webp"
cp work/packart_stages/modart/bastion_stage1_glow_e.webp "$T/staged/modart/"
pack
cp "$T/staged/modart/bastion_stage1_glow_e.webp" "$T/staged/modart/bastion_stage1_glow_e.png"
if pack; then echo 'FAIL duplicate staged stem'; exit 1; fi
grep -q 'duplicate staged art name' "$T/pack.log"
rm "$T/staged/modart/bastion_stage1_glow_e.png"
echo 'ok APK shadow rejected, targeted replacement accepted, duplicate stem rejected'
python3 -I - "$T/staged/modart/bastion_stage1_glow_e.webp" <<'PYTEST'
from PIL import Image
import sys
Image.new('RGBA', (1, 1)).save(sys.argv[1], lossless=True)
PYTEST
if pack; then echo "FAIL accepted invalid staged mask"; exit 1; fi
grep -q "staged hull layers disagree: bastion_stage1_glow_e is 1x1" "$T/pack.log"
echo "ok staged partial pack and mismatched mask"
echo "HULL-ASSETS TEST OK"
