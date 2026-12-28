# go.sh ship tag size spp pitch yaw
cd /tmp/claude-0/sc3d/v5; P=../v3/venv/bin/python; $P scene.py $1 $1_$2.png $3 $4 $5 $6 > $1_$2.log 2>&1 && $P post.py $1_$2.exr $1_$2.png $3 bg 2>/dev/null || tail -5 $1_$2.log
