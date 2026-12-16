# X-0 swivel parts

Use the matching `dev_prototype_stageN_hull_socket.png` underneath `dev_prototype_stageN_skull.png`. Both are untrimmed 1024 × 1024 RGBA. Coordinates in pixels from the top-left canvas edge, +x right, +y down. Nose up. Muzzle is the centre of the barrel opening.

| Form | Pivot | Socket radius | Rest muzzle | Firing muzzle |
|---|---|---:|---|---|
| IV Executioner | (512, 560) | 69 | (512, 689) | (512, 431) |
| V Thanatos | (512, 555) | 100 | (512, 784) | (512, 326) |

Rotate the part about P in ship space, 0° to 180° before firing, then reverse after firing. At 180° the muzzle is 2P − M and points along local −Y. Apply the ship transform last. Draw above wing hardware during the swing. Both firing poses fit the original silhouette. The long V jaw briefly sweeps outside that silhouette mid-turn but remains inside the canvas.

At rest, normal source-over reproduces every original RGB value. The source metal is slightly translucent, so ordinary layering raises alpha by up to 4/255 on IV and 5/255 on V. For byte-exact RGBA, use source-over RGB and take hull alpha wherever nonzero, otherwise part alpha. Alternatively draw the original whole sprite at rest.
