# GPT round 3: fixes and redos from the round-2 review (owner 2026-12-12)

Source of truth: `REVIEW-RESULTS.md` (copy in this folder) (marks + owner notes), `gpt-carrier/22-redo-round2/README.md` (rules 1-4 and faction directions still apply). Effort: GPT-6.2 Sol High. Output: commit each file to `gpt-results/22-redo-round3/<faction>/<art>/<art>_stage<N>.png` (base: `<art>.png`; variants: `<art>_stage<N>_varA.png`), same canvas, transparent background, same orientation as the round-2 file. KEEP stages are anchors: match them, do not redraw them. Round-2 files: `gpt-results/20-review-redos-r2/<faction>/<art>/`.

## Rules from this review (apply to every ship below)
1. SECRET SHIPS s2-s5: representative camo that varies per hull + faction emblem; no green/red nav lights past s3; thrusters spaced with visible cooling gaps (never a solid row).
2. UPPER-VIEW PROPULSION: where noted, do not draw visible thrusters; show only the rough shape a hidden propulsion system would make from above (Iron Saga style).
3. STAGE CONSISTENCY: every stage keeps the same core design, central spine, propulsion layout and armour logic; details only grow or evolve, never pop in for one stage and vanish. s4 previews s5. Owner rejected many ships for exactly this.
4. RESOLUTION: owner sees pixelation on retrofit art; render at maximum sharpness, clean edges, no upscaled-looking texture.
5. Varn: keep the central pilot area on every Varn ship; stay away from Reaver/Spartan looks.

## FIX (small changes to the round-2 image)
- **Helion Comet s2, s3, s4**: remove the protruding rear piece on s2/s3 and the two canine-like blue prongs at the nose on s3/s4 (owner screenshots: `owner-notes/comet-s3-remove-nose-prongs.png`, `comet-s4-...`). Replace the nose prongs with a thin sensor/beacon spire (crystal mast, shorter s3, taller s4). Otherwise keep the design.
- **Far Meridian (secret Helion) s2, s3**: faction logo must not block or cut the central spine; merge it on top so upper and lower spine read connected. Apply secret-ship rule 1. s4 is KEEP (anchor), also apply rule 1 as an optional `_varA`.
- **Foundry Sentinel (secret Ironclad) s2-s5**: make the top structure read as a giant MAC cannon around the hull firing huge shells; explain or remove the bright yellow "fire chamber" lights (no glowing strips on hull for no reason, thrust glow only where thrust is); one consistent thruster design s2-s5; keep camo + insignia; slightly more sophisticated, less rough. Rule 1 and 2.
- **Tempest s4, s5**: follow s1-s3. Also produce Tempest BASE (and s1-s3 if feasible) in UPPER-VIEW propulsion style (rule 2) as `_varA` and report how it looks.
- **Harbinger s4, s5**: owner prefers the s4 look; make s4 and s5 a coherent pair (s5 evolves s4; swapping them is acceptable). No thrusters, no red/green side lights (Kre'tari rules).
- **Cobalt s2-s5** (Varn): consistent propulsion, armour plates and central spine across s1-s5 (s1 is KEEP anchor). Pilot area at centre.
- **Tidewarden s1-s5** (Warden): current shape reads as Ironclad. Keep these as is, and draw `_varA` alternatives for all five stages inspired by Halo ship designs; owner will pick. Warden palette/thrusters follow Seraph (owner reference).

## REDO (draw again)
- **Hornet s4**: wings like the Hornet s5 wings, not the current ones. Anchors: s3, s5.
- **Citadel (spartan_capital_1) s5**: keep roughly the s4 size (do not grow as much as the current s5); must read as a flying citadel with impervious shields (shield read through visuals); keep the faction logos. Anchors s3, s4.
- **Verdant s4, s5**: clear logical visual order following s1-s3 pattern; s4 previews s5. Wing design stays separate (wing art is KEEP, ability wings).
- **Varn**: Bastille s3 (match s1, s2, s4, s5); Hydra s2-s5 (s1 KEEP, old s3-s5 dropped: new consistent line, not a Reaver copy, no gold tube clutter); Indemnity Crown (secret Varn) s3-s5 (s5 must read as the strongest finished form, rule 1); Sovereign s1, s3, s5 (s2, s4 KEEP anchors; s5 must match them); Sunlance s3 (fits s1, s2, s4, s5); Wraith s1-s5 (full consistent line, central pilot area).
- **Wayfarer Prime (secret Warden) s3, s4, s5**: s1, s2 are anchors; s4 must preview s5; rule 1.

## KEEP + apply notes as a VARIANT (original stays as fallback; write `_varA`)
- Helion capital base: owner approved base but wants it redrawn with an UPPER POV and no visible propulsion (rule 2).
- Ironclad titan base: add visible extra armour plates and spots that will look rough when damaged.
- SRS Resolute s5 (owner: 10/10): variant applying secret-ship rule 1 only.
- Seraph s1-s5: apply the Seraph thruster look through s5, plus an upper-view variant (rule 2) of the set.
- Kre'tari titan base and Secret Kre'tari s2-s4 (and s1, s5 if time): apply secret-ship rule 1.
- Kre'tari capital: s5-style eyes that look alien and could track the player (art only: draw eyes as separate sprites if possible).

## #21 ability art
- **Ironclad sub-turret mount sheets (30)**: sub-turret mounts are 45% the diameter of the regular turret slots (owner rule 2026-12-12; Imperator s2 regular slots currently ~96 px mounts on 1254 canvas, so sub-turret ~43 px). Regular slots keep current size. Same counts: cruisers and Tortoise 4, Tempest and Imperator 6, Foundry Sentinel 8. Sub-turrets look like small naval twin-barrel deck guns, visibly different from regular turrets. Update `mount_points.csv` (`mount_diameter_px`, `turret_draw_diameter_px`).
- **Ironclad stripped-armour images (13)**: Sanctum (6), Secret Ironclad (6), Tortoise: redo to match the new hulls when they change; hold until Foundry Sentinel and Tempest hull fixes settle, but Sanctum and Tortoise can be fixed now.
- **Tempest s5 Frontier concept**: fix after Tempest s4/s5.

## Not art (do not send to GPT)
Kre'tari capital second form (NPC-only giant alien past an HP threshold) and Verdant guided floating wings are code/design questions for the coordinator.

## Order
1. Helion Comet, Far Meridian, Hornet s4, Citadel s5, Verdant (small set first). 2. Ironclad mounts 45% + Sanctum/Tortoise stripped armour. 3. Foundry Sentinel, Tempest, Harbinger. 4. Varn. 5. Warden. 6. Variants (upper-view, secret-rule applications).

## Notes for GPT (Claude, 2026-12-12)
- Tidewarden `_varA`: original designs only. Borrow the general language of that style (long armoured prow, layered sloped plates, recessed engines), do not replicate any specific ship from that franchise.
- Owner screenshots for Comet are in `gpt-carrier/23-redo-round3/owner-notes/`.
- Commit per hull as you finish it, and report image counts (renders, committed, rejected) in each status update.
- No glow masks (Gemini owns them).
