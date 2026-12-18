# Loading-screen slides (owner 2026-12-18 16:36 UTC)

Owner wants the Battle Pirates loading-screen system (private refs: global-assault-offline space-corsair-refs/battle-pirates/, `loadingscreen_sequence` there = a list of slides the client reads at start). Same idea for Space Corsair, delivered through our signed content packs so new slides need no APK update.

## Behaviour
- Boot and preload screens (DESIGN.md 02/05) show a rotating slide while work runs; never add waiting time. Boot work finishing ends the slide immediately.
- Layout like the reference: slide art on the left 65%, a dark side panel on the right with the game logo, the slide title and one short lore line (EN + ES). Status line and progress stay where DESIGN.md puts them (faction colour).
- Slide types: `ship` (one 2.5D showcase render `_1`, transparent, over a faction background), `scene` (a 3D launch cover, full-bleed under the panel), `tip` (text over a background), later `character` (faction leaders/officers, visual only).
- Order: `first` slides show on the first boot; after that, random without repeats until all were seen. Optional `unlock`: `always` | `owned` (pilot owns the hull) | `stage5`. Seconds per slide default 6.

## Data
Pack file `loading/sequence.json` (text, in a content pack):
```json
{"slides":[{"id":"bloodforge","type":"ship","fg":"loading/cap_reaver_1.webp","bg":"loading/bg_reaver.webp","faction":"reaver","seconds":6,"first":true,"unlock":"always","title":{"en":"Bloodforge","es":"Bloodforge"},"lore":{"en":"...","es":"..."}}]}
```
- Art lossless WebP under `loading/`, pack-only (never in the APK).
- Code validates every row (id `[a-z0-9_]{1,56}`, files exist, known type/faction, both languages) and skips bad rows; if no valid slide, use the current built-in boot art. Never require a pack to show the screen that installs the pack.

## Content (first set)
- 10 ship slides from the approved 2.5D angles (`_1`), one per cover ship, lore from stage-lore/.
- 10 scene slides from the final 3D covers (launch-covers redo1/final).
- 4-6 tip slides (EN/ES).

## Not now (owner)
Skins/camos/decals, functional officers, mega/tactical modules. Armour slot with functional modifiers and a multi-purpose special slot (warp slot accepting other modules past a level) are design ideas only; see memory gameplay-ideas-2026-12-18.
