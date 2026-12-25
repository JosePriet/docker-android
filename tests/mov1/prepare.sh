#!/bin/bash
# MOV1 on the runner: movies rendered from this commit + the test pack the released game (build 57) accepts.
set -euo pipefail
O=$PWD/mov1; mkdir -p "$O/apk" "$O/src/video" "$O/src/covers" out
curl -sSfL -o "$O/v50.apk" https://github.com/JosePriet/docker-android/releases/download/v50/space-corsair-mod.apk
echo "f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2  $O/v50.apk" | sha256sum -c -
unzip -qo "$O/v50.apk" 'res/drawable-nodpi-v4/*' 'res/raw/*' -d "$O/apk"
sudo apt-get update -qq || true
sudo apt-get install -y -qq ffmpeg >/dev/null
sudo python3 -m pip install -q --break-system-packages numpy==2.5.3 scipy==1.18.1 opencv-python-headless==5.1.0.95
python3 -I tools/cinematic/render.py "$PWD" "$O/apk/res/drawable-nodpi-v4" "$O/src/video"
cp tests/mov1/covers/*.webp work/packcovers/covers/index.json "$O/src/covers/"
python3 -I tools/updates/pack_build.py "$O/src" "$O/movies-57-1.zip" --id movies-57-1 --build 57
sha256sum "$O"/src/video/*.mp4 "$O/movies-57-1.zip" | tee out/mov1_media.txt
mkdir -p out/movies && cp "$O"/src/video/*.mp4 out/movies/
