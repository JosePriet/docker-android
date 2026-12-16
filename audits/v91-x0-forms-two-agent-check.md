# v91 X-0 forms: two-agent check (2026-12-16)

Commit checked: 4b1ea1f4 (branch claude/project-thread-ndninu). Both agents read the code; neither ran the build (the build had already passed: check.sh PASS v56, VX0 VALUES-OK).

## Verifier (Sonnet 5.5)
No blocking issues. Minor points:
1. Sparks read ModFxData.LIGHTS with a stride of 5, and the dev row was said to be 6 floats. The cross-check refuted this: that 6-float row is ENGINES, and LIGHTS[10] holds 50 floats.
2. The test switch corsair_refit (ModDev) no longer moved the X-0, because level() reads dev_x0_form. FIXED: for the X-0 it now writes the form (stage 0 gives I, otherwise max(II, stage)).
3. sprR skips the skull until its texture is uploaded, so the socket can show bare for a few frames after the first load. Cosmetic, accepted.
4. parts() is keyed by the visual stage in one place and by the pref form in another. This can differ only if stage art were missing while the parts shipped, and they ship together. Accepted.

## Cross-check (Sonnet 5.5)
No blocking issues. Point (1) refuted, point (2) cosmetic, and nothing broken in ModJournal (paid path only), the LAN refit sync (sends 0/4/6/8/10, in range) or saves.
Independently checked with no fault found: ModV38 DEFAULTS caching, ModTitan.heat with Leviathan/Throne (no X-0 drawing for other hulls), per-frame cost and Spanish coverage.
- Nit: on very short landscape screens (under about 350 dp tall) the fifth form card overlaps the status line by under 25 dp. Taps still work. Left for the phone test.
