# v50 release: changes (launch flow, covers, loading slides, leveling, 2026-12-25)

Owner 2026-12-25 03:22 UTC approved the work order that lists "Space Corsair v50: an emulator run of the merged fixes, a
covers pack so the loading slides show, then the release and the DEV build". Publishing itself waits for the owner's tap.

Build: v50, build 57 (versionCode 1057), public APK (no DEV key), source 713677ae on `claude/project-thread-cbznwf`
(`sc-mod-workspace` f4b4a16b + the fixes below). `space-corsair-mod-signed-v57.apk` (staged as
`space-corsair-mod-signed-v50.apk`), 74,476,064 bytes (limit 90,000,000), sha256
f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2, signer pin 19f4639f...
`MODVER_NAME=v50 bash scripts/check.sh 57` PASS. Previous public release: v49 (build 56, 87bbbee5).

## What is in v50 (merged into sc-mod-workspace since v49 87bbbee5; every merge was the owner's tap)
| PR | Change | Record |
|---|---|---|
| #92 | v49 release record, REL9 scenario, dev-build.sh fixes; no game code | `audits/v49-release-changes.md` |
| #93 | X-0 free form swaps in flight; Genesis cone check; catch-up XP for pilots from 16 against level 26+ enemies | `audits/v94-x0-anywhere-changes.md` |
| #94 | Launch flow (splash, content check, art-pack page, preload, title, cover picker, notices), prologue fix, prelude/recovery briefing, daily faction and weekly alien market offers | `audits/v95-onboarding-changes.md`, `audits/v96-launch-flow-changes.md`, `codex/onboarding/VERIFY-v96.md` |
| #95 | Faster early leveling (first cruiser 10.2 h -> 2.2 h simulated); pace tools | PR #95 (no separate audit file) |
| #98 | v49 audit items #4-#8, loading slides, stage-art turret recoil, boost hull tint | `audits/v97-open-items-slides-fx-changes.md` |

The final GPT art batch needed nothing: it already shipped in v48.

## What this thread changed
| # | Change | Tag |
|---|---|---|
| 1 | `work/packcovers/`: the 10 owner-approved final 3D covers as lossless WebP (pixel-identical to launch-covers/redo1/final/), `covers/index.json`, `loading/sequence.json` (refit tip reworded, ES title "Mejoras") | asked; wording = audit fix |
| 2 | `tools/updates/pack_build.py`: accepts `covers/`, `loading/`, the two briefing video names and `ui/splash_emblem.webp` in build-specific packs; build-0 packs still refuse them | asked (covers pack; video names asked by the launch-flow thread) |
| 3 | Launch page offers a newer game version first, with size, later pack size, mobile-data confirmation and Later (`ModLaunch`, `ModUpdate.launchGame`); v96 had stopped announcing versions | audit fix |
| 4 | Pack activation restarts only after the save is proven on disk: free-space check, fresh and complete `inventory`/`playerinfo`, no restart while a committed wallet image waits; Keep playing when it fails in flight (`ModActivation`, `ModJournal.open`) | audit fix |
| 5 | Prologue: an interrupted restore of the save is finished at the next start; while it cannot finish, saving and test-profile switches wait and the title says so (`ModPrologue`, `ModTestMode`) | audit fix |
| 6 | Old-save level conversion saves the inventory, then the pilot (`ModV34`) | audit fix |
| 7 | Game queue drains in the map view; title shows when a pack was turned off (`ModIntro`, `ModLaunch`) | audit fix |
| 8 | REL10 emulator scenario and its verdict | asked (release process) |
| 9 | This file, two-agent check, directive audit, docs/RELEASES.md | asked (release process) |

## Asset packs and patches (releases branch, channel-stable seq 6)
Chain kept: every v49 entry. New:
- `covers-57-1` (build 57): 10 covers + index + slide list, 17,054,667 bytes. "Launch covers and loading screens" /
  "Portadas de inicio y pantallas de carga".
- `wrecks-57-1` (build 57): Crimson Throne v2 overlay re-shipped (same 4 files as wrecks-56-1), 2,050,744 bytes.
- Patches: v49->v50 2,313,090, v48->v50 2,313,091, v47->v50 6,330,713 bytes. v46 is no longer patched (last three
  releases rule); a v46 phone gets the full APK.
- A v49 phone with its packs downloads about 2.3 MB, then 19.1 MB.

## Not in the pack yet
- `cover_mantis` and all `*_angle<N>` ship renders do not exist or are not approved (Bloodforge v4 awaits the owner's
  review; the other 9 ships are in the launch-flow thread). The game skips those rows: 15 of the 26 slides are valid (10
  scenes, 5 tips) and the picker shows 3D covers and in-game models only. A later covers-57-2 adds them without a new APK.
- Splash emblem and the two briefing videos: built-in fallbacks.

## Rules the directive audit checks (additions to v48-directive-sources.md and v49-release-changes.md)
- Launch flow picks: memory record of the owner's 2026-12-17 answers in `codex/onboarding/BRIEF2.md`.
- Final covers (owner 2026-12-18): bloodforge_v3, monolith_v3, leviathan, throne, moth, imperator_v5, bastille_v3, tempest,
  pillager_v4, wraith.
- Slides never add waiting time; no pack = built-in art; missing files skip the row.

## Known and left open
- Ordinary alien-credit purchases debit both wallets (stock 1.5.1 behaviour).
- The prologue warning is accepted by itself after 6 s if its card cannot open, so a player is never trapped.
- Slide faction colours in the status line; Later is not offered while the installer download runs.
- "Undo last update" is overridden at the next online launch.
- Replay of the prologue with a save error before the backup can restore the previous backup (already in v49).
