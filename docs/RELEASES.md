# Release index

One place for "what is live, what is merged but not released". Update it in the same PR as each release or merge.

## Live

| Version | Build | Date | Source | APK SHA-256 | Size |
|---|---|---|---|---|---|
| v47 | 54 | 2026-12-12 | `sc-mod-workspace` c88513ed | `cc7bb2bac4c1944bc5c9aae2df76c518246774a5d034fe451bc99af5be12d556` | 73,290,365 bytes |

Download: `https://github.com/JosePriet/docker-android/releases/download/v47/space-corsair-mod.apk`

Update channel `channel-stable`, sequence 3. Pack chain: art-1, wrecks-2 (build 0), wrecks-54-1 (build 54 only: redrawn Albatros/Monolith wrecks), art-2, stages-2, stages-3. Patches v45/v46 to v47.

**Next release must re-ship the 7 `wrecks-54-1` files** (build-specific packs are pruned after a game update) in a build-0 pack or a new per-build pack, publish as sequence 4, and keep every zip under 100 MiB.

## Merged since v47 (not released, phone test pending)

| PR | What | Audit |
|---|---|---|
| #40 | Crucible stern vents | `audits/v73-crucible-vents-changes.md` |
| #41 | FX quality tiers and additive cap | `audits/v74-fx-budget-changes.md` |
| #42-#44 | FX batches 1-3 (shield break, faction signatures, skill cast) | `audits/v75-fx-batch1-changes.md`, `audits/v76-fx-batch2-changes.md`, `audits/v77-fx-batch3-changes.md` |
| #45 | Crimson Throne new base hull | `audits/v75-throne-base-changes.md` |
| #46 | Crimson Throne wrecks redrawn (needs a new wrecks pack) | `audits/v75b-throne-wrecks-changes.md` |
| #47, #48 | Moving parts (23 hulls) | `audits/v78-moving-parts-changes.md`, `audits/v78b-moving-parts-changes.md` |
| #49 | Build integrity and signer pin | `audits/v79-build-integrity-changes.md` |
| #51 | Guest shift credit | `audits/v80-guest-changes.md` |
| #52 | Shield timers and FX budget | `audits/v80-fx-changes.md` |
| #53 | Spanish commander hails | `audits/v80-es-changes.md` |
| #54 | Sparse forms and police cache | `audits/v80-stages-changes.md` |
| #55 | Alarm priority and sound loading | `audits/v81-audio-changes.md` |
| #56 | Release index and build instructions | This index |
| #57 | Co-op content diagnostics | `audits/v81-join-changes.md` |
| #58 | Prologue and ability hints | `audits/v82-teach-changes.md` |
| #59 | Hull layer checks | `audits/v83-hull-assets-changes.md` |
| #60 | Stage history | `audits/v84-stage-lore-changes.md` |
| #61 | Test recorder and switches | `audits/v85-perf-recorder-changes.md` |
| #62 | Throne Low wreck selection and engine glows | `audits/v86-art-check-changes.md` |

The upload verification workflow (#50) merged separately into the releases branch.

## Before the next release

1. `MODVER_NAME=v<ver> bash scripts/check.sh <build>` with the production key: PASS and a `.apk.build` record.
2. Emulator run on that exact APK (branch `emulator-tests`).
3. Final two-agent check and directive audit naming the APK SHA-256 (`audits/<ver>-*`).
4. Owner's word, then `scripts/release.sh`, `release/VERSION`, channel sequence bump and packs.
