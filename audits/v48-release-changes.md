# v48 release: changes (release thread "Check 3 weeks of work and ship release", 2026-12-16)

Build: v48, build 55 (versionCode 1055), public APK (no DEV key), source `claude/project-thread-slbveu` c369913d
(= sc-mod-workspace 0e97a1e3 + the commits below). Candidate `space-corsair-mod-signed-v48.apk`, 74,418,720 bytes
(limit 90,000,000), sha256 52d5b64d1d330f2035e1b7a4d97da7bd7fb5f3e2bce91753e2ac206cbd432fa7, signer pin 19f4639f...
`MODVER_NAME=v48 bash scripts/check.sh 55` PASS. Previous public release: v47 (build 54, c88513ed).

## Owner directives for this release (2026-12-16)
1. "Go": two subagents check everything added in the last ~3 weeks; ChatGPT Astra 6.3 audits the same files against the
   directives and working rules; fix small findings, bring bigger ones to the owner; build, emulator, approval, publish.
2. Card 1: integrate the Dec 14 GPT art before this release (owner: "can't we include the art?").
3. Card 2: also ship the reviewed round 3-6 GPT hull art, "drop-in stage art only".

## What is in v48 (merged into sc-mod-workspace since v47 c88513ed)
Everything in docs/RELEASES.md "Merged since v47" (#40-#70) and the integration5 set (#71-#84, merged by #87), plus the
changes files not listed there before: v60b-shots-gaps, v72-engine-glow, v89-netcloud-nat, v89-split, v89-update-fix,
v89-wreck-fix, v90-journal-review, v91-review-closure, v92-lan-settle, v93-integration5-review.

## What this thread changed (tag: asked / fix / not asked)
| # | Commit | Change | Tag |
|---|---|---|---|
| 1 | ea47c3ed | Comet s2-s5 (round 6 s3/s4, final batch s2/s5), stages pack | asked (card 1) |
| 2 | ea47c3ed | Mantis s5 GPT wing split (hull + left wing, right = mirror), new ModWings pivot, ModDrones s5 centres, s5 band recut from the GPT hull, glow masks from the GPT pixels | asked (card 1) |
| 3 | ea47c3ed | Foundry Sentinel (secret_ironclad) stripped base + s1-s5 | asked (card 1) |
| 4 | ea47c3ed | Phoenix Lance item icon (icon_phoenix_lance, APK) + ModIcons hook | asked (card 1; open item #16) |
| 5 | ea47c3ed | V60U test expects Comet forms 012345 (art now has s2-s4) | fix (test follows art) |
| 6 | c8401e6b | ModUpdate.execute: a failed re-plan in `finally` no longer hides the transfer error | fix (cross-check N3) |
| 7 | c8401e6b, cee4071c | audits/v48-directive-sources.md (rules for the Astra audit; test-mode line corrected) | asked (audit) |
| 8 | cee4071c | 55 owner-Keep stage images (74 webp with the recut parts and glow masks of row 9) from GPT rounds 3-4 (Varn Cobalt/Bastille/Hydra/Sovereign/Sunlance/Wraith/Secret Varn, Secret Warden, Seraph and Tidewarden variants, Secret Helion, Harbinger s4/s5, Secret Kre'tari variants, Hornet s4, Secret Spartan s5, Spartan capital s5, Verdant s4/s5, Foundry Sentinel s3-s5 armoured) | asked (card 2) |
| 9 | cee4071c | Verdant s4/s5: round-4 art is a new design; the s5 wings and s4 drones are now the outer pods (src/genverdant48.py), pivot and centres updated; glow masks for Verdant s4/s5 (src/glow_spartan48.py) and Hornet s4 (scripts/gen_engine_glow.py) | fix (needed for card 2) |
| 10 | c369913d | ModMonoBurn uses the earned stage (ModMonolith.earnedStage), not the installed art form | fix (Astra #2) |
| 11 | c369913d | ModHornet.active uses the earned stage | fix (Astra #3) |
| 12 | c369913d | ModScars.big: the player's battleship is Large for shield shards and faction signatures | fix (Astra #7) |
| 13 | c369913d | plain secret_ironclad_stage1-5 (= armoured image) so the Sentinel stages and their armour pair render | fix (Astra #4) |
| 14 | each | records/hull-assets.lock.json rewritten after each reviewed art change | fix (lock rule) |

Not used: GPT Monolith s4 split (drawn on the old white s4, not the gold s4 in the game) and GPT Verdant s5 split (Verdant
s5 replaced by the round-4 design). Not taken from rounds 3-4 (not drop-in): mount sheets, Sanctum/Tortoise stripped,
Tempest _varA line (no matching stripped art), Tempest Frontier concept, Kre'tari capital separate eyes, base-hull
variants (Helion capital, Ironclad titan, Kre'tari titan, Kre'tari capital).

## Asset packs and patches (releases branch, channel-stable seq 4)
Chain: art-1, wrecks-2, wrecks-54-1 (build 54, kept for v47 phones), art-2, stages-2, stages-3 (all kept) + new:
- `art-3` (build 0): full work/packart with revisioned wreck names (tools/updates/README.md recipe), 102,514,929 bytes.
  Carries the 7 Albatros/Monolith wreck files that wrecks-54-1 had (tagged names) and the new Sentinel stripped base.
- `wrecks-55-1` (build 55): Crimson Throne v2 wreck overlay (4 files), 2,050,744 bytes.
- `stages-4` (build 0): the 102 stage files that are new or changed against stages-2/3 (later packs override earlier
  ones in ModContent), 41,344,372 bytes. Nothing was deleted, so nothing is revoked beyond stages-1.
- Patches: v47->v48 6,359,650, v46->v48 10,849,711, v45->v48 11,317,668 bytes.

## Download sizes for players
- v47 phone: game patch ~6.4 MB, then art-3 + wrecks-55-1 + stages-4 = ~146 MB.

## Pack notes shown in game
- art-3: "Wrecks and effects art (revised)" / "Arte de restos y efectos (revisado)"
- wrecks-55-1: "Crimson Throne wreck redraw" / "Restos redibujados del Crimson Throne"
- stages-4: "New ship refit stage art" / "Nuevo arte de etapas de mejora de naves"

## Emulator
REL8 on branch claude/project-thread-slbveu-emu (from emulator-tests): released v47 + v47 packs -> test channel rel48
(seq 5003, same files as the release) -> in-game update to v48 -> packs -> chain live.
Result: PASS. Run https://github.com/JosePriet/docker-android/actions/runs/49847487776 (commit fd42808d, APK sha256
52d5b64d…432fa7, scenario exited 0, verdict "EMULATOR REL8 OK").

## Open items for the owner (not fixed in v48)
From the Astra audit (#6, #8, #10-#14, #16, #19-#23), the two-agent check (N2 pack hashing on every start, N4) and
art integration (Tempest varA line, Kre'tari capital eyes, mount sheets, Hornet s5 mechanics need the s5 parts pack).
