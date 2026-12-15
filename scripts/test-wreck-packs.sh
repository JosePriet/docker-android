#!/bin/bash
# Exercise the actual zip writer, including build routing and stale staging.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pack() { python3 -I tools/updates/pack_build.py "$@"; }
pack work/packart "$tmp/common.zip" --id common --build 0
pack work/packart "$tmp/overlay.zip" --id overlay --build 60 --wreck-overlay
python3 -I - "$tmp" <<'PY'
from pathlib import Path
from zipfile import ZipFile
import sys
sys.path.insert(0, 'scripts')
import wreck_revisions as wr
tags = wr.generate()
for name, build in [('common', 0), ('overlay', 60)]:
    with ZipFile(Path(sys.argv[1]) / (name + '.zip')) as z:
        assert z.read('pack.txt').decode().splitlines()[1] == 'build=%d' % build
        expected = {'modart/' + v + '.webp': k for k, v in tags.items()
                    if k.startswith('wreck_crimson_throne_') == bool(build)}
        assert {p for p in z.namelist() if p.startswith('modart/wreck_')} == set(expected)
        if build: assert len(z.namelist()) == 5
        for path, k in expected.items():
            assert z.read(path) == (wr.ART / (k + '.webp')).read_bytes()
PY
if pack work/packart "$tmp/bad.zip" --id bad --build 0 --wreck-overlay; then exit 1; fi
mkdir -p "$tmp/stage/modart"
echo stale > "$tmp/stage/modart/wreck_albatros_v1.webp"
if pack "$tmp/stage" "$tmp/bad.zip" --id bad --build 0; then exit 1; fi
echo 'WRECK PACKS OK'
