Round 3: same traced meshes, exported from three.js and path traced in Blender Cycles (pip `bpy`, needs Python 3.13).
1. `node run.js raptor` writes the geometry (`raptor_v.f32`, `raptor_m.f32`).
2. `python scene.py raptor top.png 1536 32 0 0` renders straight down (args: size, samples, pitch, yaw, frames for a turntable).
3. `python post.py top.exr top.png 1024` tone maps, adds bloom and writes the sprite.
