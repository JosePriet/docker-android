# v5: Viper, Hornet, Ironside, Sunlance (test only)
Same method as v3: plates traced from the painting, three.js mesh export, Blender Cycles render.
`node run.js <ship>` then `bash go.sh <ship> <tag> <size> <samples> <pitch> <yaw>` (0 0 = from above, 38 208 = angled); `cmp.py <ship> <tag>` puts it next to the painting.
Paths in go.sh, cmp.py and grid.py point at the original scratch folder. `raptor-round4/` holds the Raptor source the owner called decent (matte dark plates, level engines).
