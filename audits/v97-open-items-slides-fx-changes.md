# v97 · v49 open items, loading slides, FX leftovers (2026-12-25)

Branch `claude/project-thread-brpfky` from `sc-mod-workspace` 2f4c5838. No release, no pack published, no balance or
gameplay change (feature freeze). `MODVER_NAME=v50 bash scripts/check.sh 57`: PASS on the head (all JVM tests incl.
VX0, VDoom, VLaunch, VParts, VFx1). Not emulator-tested; phone test still due.

## 1 · v49 directive-audit open items (Astra #4-#8)

| # | Fix | Files |
|---|---|---|
| 4 | Damage-dealt achievements (10K/100K/1M) no longer count doomsday overkill: smali patch `hooks97_achdmg` routes the stock credit in `Element.applyProjectileHit` through `ModTitan.achDamage`, which caps a doomsday shot (player or co-op guest lance) at the target's remaining hull. Hull a capped % slice takes straight off a titan/boss is now credited (it bypassed the hit path). Other shots unchanged. | `ModTitan`, `src/patch/hooks97_achdmg.py`, `Element.smali` |
| 5 | X-0 bay at ~320 dp: when five 44 dp cards do not fit above the HISTORY link, HISTORY moves to the header line (right) and the cards take the full height, shrinking to 30 dp with one profile line; a status message with no room under the cards shows on the header line. | `ModRefitScreen.drawForms` |
| 6 | Straight doomsday bands (Leviathan, Throne, guest lances) keep the pre-v90 reach exactly (centre at most `reach` ahead, edges padded by the target radius, square corners). Only the X-0 cone uses the exact polygon test. | `ModTitan.inLance`, VDoom |
| 7 | Switching to Genesis shows "NEW FORM: I Genesis" / history "I Genesis" instead of "STAGE 0" / "Form 0" (`ModX0.formOfStage`). ES "NUEVA FORMA: ". | `ModRefitScreen`, `ModX0`, `i18n/gpt/v97_fixes_es.json` |
| 8 | X-0 lore pass by Claude (Astra not reachable from this cloud session): Awakening line now names its thrust/turn edge; ES Executioner uses "yelmo" (casco = hull/helmet ambiguity). Regenerated `ModStageLore`. Astra can still review. | `i18n/gpt/stage_lore/developers.md` |

## 2 · Loading-screen slides (owner 2026-12-18, codex/onboarding/LOADING-SLIDES.md)

- `ModSlides` reads `loading/sequence.json` from the active content packs (worker thread), validates each row (id
  `[a-z0-9_]{1,56}`, type ship/scene/tip, known faction (tips may be neutral), art under `loading/` or `covers/` and present
  in a pack, EN+ES title ≤ 60 and lore ≤ 300, seconds 3-15, `owned`/`stage5` need `ship`) and skips bad rows. No valid row
  or no pack = the built-in boot art exactly as before.
- Boot check and preload pages add a slide layer: art over the left 65% (scene full-bleed, ship render fitted), dark side
  panel on the right 35% with "SPACE CORSAIR", faction, title and lore. Status line and progress stay in the page column;
  the single scene caption hides while slides run. 350 ms crossfade, previous bitmaps released after the fade.
- Order: first boot shows the `first` rows in file order, then random without repeats until all were seen (never the slide
  just shown). Seen ids in the launch prefs. Rotation pauses while the window has no focus. Slides never add waiting time:
  the page change (title) removes the layer.
- Unlock: `always`, `owned` (pilot owns the hull), `stage5`. Before a save is readable, owned/stage5 rows stay hidden.
- Pack paths: `ModContent.safeName` accepts `loading/sequence.json` and `loading/<name>.webp`.
- Template `codex/onboarding/loading/sequence.json`: 26 slides (11 scene slides on the existing `covers/cover_*.webp`,
  10 ship slides on `covers/<ship>_angle1.webp` with each hull's stage V lore, 5 tips EN/ES checked against the code:
  refits/turrets, red skull at +5 levels, kill chain 6 s +10% to +50%, faction weapon fit, art packs/offline). It reuses the
  covers art, so it needs no new images; ship it in the same build-specific pack as covers/index.json. Docs:
  tools/updates/README.md.
- Deviation from the spec: no new faction backgrounds (`loading/bg_<faction>.webp`) yet, so ship slides show over the
  page's starfield; add them later in the pack without a code change.

## 3 · Visual FX plan leftovers (space-corsair/proposals/visual-fx/FINAL-PLAN.md)

- Moving parts on refit stages: stage arts the review did not place by hand (`<base>_stage<N>`) now get turret recoil at
  the pads that stage really uses (ModV38 stage pads, else the hull's default mounts), sized like the base recoil rows.
  VParts checks the pad mapping lands on the hand-placed base recoil rows for 9 hulls. Hatches, nozzles and plates stay
  base-only (their positions differ per stage art).
- EVE touch "hull tint shifts under boost": the player's hull warms red all over (one additive hull copy, alpha 0.2,
  Medium/High only, cosmetic budget) and its lights shift toward red while the booster burns; 300 ms ease in/out.
  Emergency red lighting under 25% keeps priority over the light colour.
- Still open, not buildable here: Kre'tari D phase rift (held by owner until a sketch); new art sprites listed in the plan
  (Gemini); per-stage hatches/nozzles (needs hand placement per stage art).

## Other
- The committed `work/smali/.../mod/` on sc-mod-workspace predated #94/#95; this branch commits the refreshed smali.

## Needs in-game
Slide layer layout on 16:9 and 19.5:9, crossfade, Spanish fit; X-0 bay at 320 dp; recoil look on stage art; boost tint
strength; achievements progress after a doomsday kill.

## Verifier (one Sonnet subagent, read-only; Astra not reachable from this session)
Findings fixed: (1) slide layer sat under the backdrop shade (panel dimmed): now inserted just under the status column,
with its own fade under the column; (2) first-boot order lost when preload replaced the boot layer: first/seen state is
read once per process and the first-boot flag is saved only after every `first` slide was shown; (3) slides were marked
seen before showing: now marked in show(); (4) boost forced light alpha to 0.55 at any tint and ignored the Leviathan
power-down: now eased with the tint and scaled by ModLevDoom.lightMul; (5) doomsday credit on an invincible target is 0.
No bugs found in inLance, drawForms/Genesis labels, stageRecoil, achDamage registers.
Checks after the fixes: check.sh PASS. One earlier run failed V60U "patch is smaller than the new file" (random fixture
gave a 138-byte larger patch; untouched update code); the rerun passed.
