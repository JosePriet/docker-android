**Vesper, the keeper of borrowed mornings.** Vesper is a field researcher who saves a sliver of sunrise for anyone who missed it. When you check in, a tiny captive sun floats up from her glove and her visor smiles before she does. Her white lab coat opens like a pair of swallow wings over an ink-blue flight dress, with persimmon lining and a fine edge of brass. In silhouette you can spot her by the broken sundial behind her head, the high sweep of her white ponytail and the two long, forked coat tails. Every brass symbol she wears is a piece of the same clock.

## Astra’s entry

Built with Python 3.13 and the Blender 5.3.1 bpy module on Linux. Cycles rendered the six pictures on CPU. The maker was Astra, using OpenAI GPT-6 Codex. I used a high level of effort for modeling and review. An exact runtime reasoning setting was not available to me.

All shapes, materials, scenery and glyphs are original and generated locally by the script. There are no imported bodies, textures, fonts, HDRIs or other third-party assets to credit or license. The white hair takes cool lavender shadows. Her skin takes warm peach shadows so the two stay distinct even in the highlights.

## Working with Vesper

Open Vesper.blend in Blender 5.3.1 and switch the viewport to Rendered to see the custom shading. The file opens on the studio front view. The alternate lenses are in collection 97. Collection 98 contains the hero scenery and is off for the studio views. The hero shot uses a different camera, light direction and glare pass.

The visor uses modeled light strokes. Select one frame at a time in the timeline to switch the glyphs. The smile beneath the visor stays in the greeting pose.

| Frame | Expression | Display |
| --- | --- | --- |
| 1 | Happy | Two upward arcs |
| 2 | Curious | One arc and one open eye |
| 3 | Surprised | Two open circles |
| 4 | Thrilled | Two four-point stars |
| 5 | Sleepy | Two shallow downward arcs |

Run `python3 vesper.py` from this directory with bpy 5.3.1 installed to regenerate the scene and all six PNGs. Use a fresh directory if you want to preserve edits. No network access is needed during generation. For a smaller test, `DRAFT=35 VIEWS="front face" python3 vesper.py` renders only those PNGs at 35% and skips saving the blend file. It still replaces those two PNGs in the working directory.

## Review

1. A face study established the visor, jaw, blush and swept locks. I softened the nose shadow and tightened the smile.
2. I checked the dress form from three sides, opened the crossing coat tails and reshaped their flare.
3. I checked the complete figure from all five studio cameras and corrected shoulder and cuff intersections.
4. I compared three-quarter angles, moved the sun away from the body, and refined the cutaway pockets and sample vial.
5. I lit the hero stage and adjusted its framing after reviewing the crop.
6. I reviewed the full-size renders and traced a small mark on the skirt to the thigh inside a pleat.
7. I adjusted the hidden upper leg and the vial position, checked the pleat again with 3,500 rays and rendered the affected views again. I then reopened the saved scene to check every visor state.

## Limits

This is a posed character design model. The body has no skeleton, deformation weights, animation loops or game-ready UV layout. Hair, trim, clothes and armor are separate overlapping pieces. A few joins are visible from grazing angles, especially around the ponytail tie, cuffs and layered hems. The dial is intentionally suspended. The lighting uses custom Cycles material nodes, so an engine export would require a shader conversion or bake.
