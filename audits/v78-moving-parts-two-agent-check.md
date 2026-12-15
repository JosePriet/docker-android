# v78 moving parts: two-agent check (2026-12-15)
Scope: ModParts.java (new), hooks in ModLive, ModSkill, ModAegisDrones, ModTitan; VParts test. Both agents Sonnet, read-only.

## Verifier
- Rotation-about-pivot math consistent with ModFx.local / sprTex (same as ModFactionFx.hullFlash). Exceptions caught; cosmetic and tx restored; no per-frame allocation; hooks read-only.
- Minor, fixed: canopy shutter closed whenever an NPC cruises at its top speed (now only while speeding up past cruise); turn-rate spike after an off-screen gap (state reset after 250 ms); defensive ModFx.flatNext reset in finally.
- Minor, kept: first shot before a ship's first draw has no recoil (cosmetic).

## Cross-check
- Code matches the changes table (hulls, triggers, pol_ sharing, Low off, Large gate). No crash or gameplay path outside the try/catch; static table init safe.
- Fixed: parts skip when under 250 sprites of the frame budget remain, so lights and damage layers drawn later never starve. Audit wording: Citadel s2 is the one refit stage with parts.
- Its note that check.sh lacks VPARTS was wrong: check.sh greps VPARTS VALUES-OK.

Result: PASS after fixes; check.sh PASS.
