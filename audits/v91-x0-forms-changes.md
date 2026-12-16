# v91: DEV Prototype X-0 forms I-V ("Project Thanatos")

Owner 2026-12-16: X-0 (hullDev) gets made-up retrofit stages designed by Astra 6.3 High, with a skull on V around the
doomsday weapon, and free switching between stages at no cost. The owner approved design D and the sprites at 19:21 UTC.
At 19:36 the owner kept the art exactly as approved (nose up, skull at the stern). The skull/helmet swivels forward when
the doomsday fires. At 19:38 the owner added looping green sparks on IV/V. Base: sc-mod-workspace 5e59b378 (PR 89 cone lance + PR 90 dev build).

## Art (stages pack, work/packart_stages/modart, lossless WebP)
- dev_prototype_stage2..5.webp: Astra's untouched 1024 production sprites (gpt-results 756f8584, 29-x0-skull-parts/originals/).
  Form I keeps work/modart/dev_prototype.webp. There is no stage1 file, so refit-stage 1 falls back to the base art.
- dev_prototype_stage4/5_hull.webp (socket hull) + _skull.webp (swivelling part): Astra, gpt-results 7a4851d8. At rest the
  composite matches the original RGB exactly (alpha +4/255 IV, +5/255 V, per Astra's notes).
- records/hull-assets.lock.json: dev_prototype gains its stage2-5 layers (--write after review).
- APK unchanged in size class: 74.4 MB. The stage art reaches phones only once a stages pack that holds these files is on the update channel.

## Code
- ModX0 (new): pref dev_x0_form 1..5 stands in for refit level 0/4/6/8/10, so stage() = 0/2/3/4/5 everywhere the game
  reads ModV35.level. Per-form stat profiles (relative to form I, no stacking): II thrust x1.12 turn x1.15; III shield
  x1.2 (4.8 vs 4) regen x1.25; IV shield x1.1, damage x0.9; V damage x0.9, turn x0.88. choose(): docked only, no credits /
  parts / cores / cooldown, keeps hull and shield fill fractions, applyGear for turrets/stats/art.
- Swivel: forms IV/V with part art draw the socket hull in flight (ModV35.flightArt -> _hull) and the skull part over it
  (ModCaps, after the hull), turned about Astra's pivot (IV 512,560; V 512,555) at 600 deg/s toward 180 while
  ModTitan.heat > 0 (charge/fire), back to 0 after. Eyes ride on the part.
- Doomsday muzzle: ModTitan.noseY(k, sz) for the X-0 = the jaw cannon at the current swivel angle (firing: IV y 431,
  V y 326 in 1024 px), forms I-III and IV/V without parts = the top of the hull on the centre line. Other titans keep 0.48.
- FX on IV/V (IV at 50%): eye glows, spine light running forward, looping green spark arcs + sparks round the hull, more
  while the doomsday is hot. Quality tiers: LOW eyes + few arcs, MEDIUM + spine + sparks, HIGH + bloom, more arcs.
- ModV35: level()/mults()/preview()/summary() X-0 branches; buyNow() refuses the paid refit for the X-0.
- ModV38: X-0 pads per form, measured on Astra's art: II 6, III 6, IV 7, V 8 (I = the ModHardpoints default 6).
- ModRefitScreen: X-0 shows five form cards (art, name, turrets, profile, ACTIVE), tap = switch with the stage morph
  animation; history link kept. ModRefitPanel: list-dialog fallback. ModFitting: FORMS section and button.
- Stage lore EN/ES: i18n/gpt/stage_lore/developers.md -> ModStageLore (written by Claude from Astra's spec; GPT did not review it).
- Spanish UI strings: i18n/gpt/v91_x0_forms_es.json (Claude ES), wired in build_es_json.py.
- Test: work/dtest VX0 (form map, profiles, pad counts, swivel step/turn math, spark rate), build.sh + check.sh marker
  X0 VALUES-OK.

## Not changed
- Doomsday damage, caps, cone (PR 89) and timing. Other hulls' refits. Co-op: the X-0 doomsday still stays local.

## Needs in-game testing
Swivel look and timing, spark density, pad alignment on II-V, form switch in the bay, and Spanish text fit.
Flaky note: one candidate run failed V60U "patch is smaller" (scp_make copied 0). The rerun passed and nothing in this
change touches that code.
