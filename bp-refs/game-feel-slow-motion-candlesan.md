# "Better Game Feel with Slow Motion Examination" (candlesan, 100 s)

Source: owner upload 2026-12-19. Read from 1 fps stills plus burned-in subtitles. No audio.

## What the video says
A 3-second harpoon shot in Dave the Diver feels good because of 10 stacked effects, found by stepping through footage frame by frame:
1. Aim tracker: the harpoon in Dave's hands physically tracks up and down as you aim, so you feel in control.
2. Precision aim UI: an arc shows the shot angle and the min/max of how far you can aim.
3. Camera push-in: camera zooms in while you aim (on-screen FOV -22%), building anticipation.
4. Lean-back recoil: the instant you fire, Dave snaps into a lean-back animation that sells the power of the shot.
5. Knockback: the fish is knocked further back, again communicating power.
6. Blood particles burst from the impact point and from the fish itself: extra visual feedback.
7. Bubble trail along the harpoon's whole path: a subconscious cue that it ripped through the water.
8. Kicking feet: while Dave fights the fish his feet kick rapidly, read as a struggle.
9. Camera shake (small, amplified x3 in the demo) while the fish is hooked, emphasising the struggle.
10. Ease back out: when the catch completes the camera eases back out, closure for the whole sequence.
Lesson: satisfaction comes from these little details; record games you like and step through them frame by frame.

## Space Corsair mapping (what we already have vs gaps)
Already in: screen shake with a user slider (ModQol.addShake, 0.6 default), hit-stop 60 ms + slow-mo on big kills and skill casts, single player only (ModVfx item 8), knockback on drone kills, sparks/debris/shockwaves, effect budgets (ModVfx/ModFx). Thrust trails exist on ships.
Gaps worth a look (design only; feature freeze still applies to new mechanics, these are visual):
- 1/4 recoil: turret barrel kick + tiny hull nudge opposite the shot on heavy weapons (rails, cannons, lances). Owner rule: barrel overheat only on continuous fire; recoil is separate.
- 3/10 camera push-in / ease-out: slight zoom-in while a doomsday or charge skill charges, ease back out on release. Same for boss intro and boss death.
- 2 precision aim UI: fits B4 range display (own range arc, rails 100% accurate). Show min/max range on the arc.
- 5 knockback: scale small knockback by weapon class vs target class (fits penetration by class gap).
- 6 impact particles at the hit point AND from the target (debris/sparks from the hull side hit), coloured by damage type.
- 7 projectile trails: subtle trail on heavy slugs/torpedoes so the path reads.
- 8 struggle tells: a ship under a tractor/drain/stun shows jittering thrusters.
- Keep all of it inside the anti-clutter rule (owner, DFO lesson): cosmetic layers tagged ModFx.cosmetic, Large-only gated by quality tier.
- Method for us: owner records clips; Claude steps through frames (same pipeline as the BP videos).
