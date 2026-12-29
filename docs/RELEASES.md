# Release index

One place for "what is live, what is merged but not released". Update it in the same PR as each release or merge.

## Live

| Version | Build | Date | Source | APK SHA-256 | Size |
|---|---|---|---|---|---|
| v51 | 59 | 2026-12-29 | `sc-mod-workspace` 22576f36 + fix (0c48debc) | `573c7cc1464683375b241732109e4e5082b09cb6961465ad4f6f36b0d7ee0dd7` | 74,488,352 bytes |
| v50 | 57 | 2026-12-25 | `sc-mod-workspace` f4b4a16b + #100 (713677ae) | `f36d9a05acc18c40e2fc146f46b70dcf88588c978d1bc2a3a8e000b8f7f7fec2` | 74,476,064 bytes |
| v49 | 56 | 2026-12-16 | `sc-mod-workspace` 87bbbee5 (#89, #90, #91) | `c37e34a16ad051fff67ad39eece873c9ba136255001dbdc5eda3c31e4e9cb25d` | 74,431,008 bytes |
| v48 | 55 | 2026-12-16 | `claude/project-thread-slbveu` c369913d (sc-mod-workspace 0e97a1e3 + v48 art and audit fixes) | `52d5b64d1d330f2035e1b7a4d97da7bd7fb5f3e2bce91753e2ac206cbd432fa7` | 74,418,720 bytes |
| v47 | 54 | 2026-12-12 | `sc-mod-workspace` c88513ed | `cc7bb2bac4c1944bc5c9aae2df76c518246774a5d034fe451bc99af5be12d556` | 73,290,365 bytes |

Download: `https://github.com/JosePriet/docker-android/releases/download/v51/space-corsair-mod.apk`

Update channel `channel-stable`, sequence 7. Pack chain: art-1, wrecks-2 (build 0), wrecks-54-1 (build 54 only), art-2, stages-2, stages-3, art-3, wrecks-55-1 (build 55 only), stages-4, wrecks-56-1 (build 56 only), stages-5 (build 0), wrecks-57-1 (build 57, Throne v2 overlay), covers-57-1 (build 57, launch covers and loading slides), wrecks-59-1 (build 59, the same overlay), covers-59-1 (build 59, covers, ship angles, slides and both story movies). Patches v48/v49/v50 and private build 58 to v51. Release record: `audits/v51-release-changes.md`. The next build must re-ship the Throne overlay and the covers pack (`work/packcovers`) as wrecks-<build>-1 and covers-<build>-1.

Keep the seven-file `wrecks-54-1` entry for build 54. Use the revisioned
common pack for newer readers, a build-specific Throne overlay and a refreshed
stages pack for Hornet. Follow the revisioned wreck recipe in
`tools/updates/README.md`. Keep each archive below 100 MiB and increase the
sequence from the actual live manifest. Verify assets before switching the list.

## Release step: private DEV twin (every release)

Owner-only, never published. After the public APK exists, from the same source commit:
`bash scripts/dev-build.sh v<version> <build> <public.apk>`. It writes
`/mnt/project-files/space-corsair/private/space-corsair-v<version>-build<build>-DEV-PRIVATE.apk`
(dev key `assets/corsair_dev.key`, same code as the public APK). Record its SHA-256 in
the release's directive audit, then attach it to the release thread for the owner's phone.
Do not stage it in git, a GitHub Release or the update channel, and do not copy it to the PC.

Latest DEV twin: v51 build 59, `647e668288e358882e19c1ce716ada5a2328706fbc042e6202e13415f5639563` (source 0c48debc).

## In v51 (released 2026-12-29, phone test pending)

| PR | What | Audit |
|---|---|---|
| #102 | Dev test kit (hidden test profile only) | PR #102 |
| #103, #108 | Doomsdays: full cap on flagships and police titans; everything but allies can be hit | `audits/v99-doomsday-flagships-changes.md`, `audits/v99-doomsday-targets-changes.md` |
| #104, #107 | Launch flow and story movie fixes, other apps' music | `audits/v99-movie-handover-changes.md`, `audits/v99-movie-sound-angles-changes.md` |
| #105 | Covers pack 2: ship angles, slides, two story movies | `audits/v99-covers-pack-2-changes.md` |
| #109 | Police titan pressure, small-ship death flash | `audits/v100-police-titan-deathflash-changes.md` |
| #110 | Station danger, turrets and repairs | `audits/v99-station-danger-changes.md` |
| v51 thread | Skill gap fix, Leviathan text, release record, REL11 | `audits/v51-release-changes.md` |

## In v50 (released 2026-12-25, phone test pending)

| PR | What | Audit |
|---|---|---|
| #93 | X-0 free form swaps in flight, catch-up XP | `audits/v94-x0-anywhere-changes.md` |
| #94 | Launch flow, prologue briefing, daily and weekly market offers | `audits/v96-launch-flow-changes.md` |
| #95 | Faster early leveling | PR #95 |
| #98 | v49 audit items, loading slides, turret recoil, boost tint | `audits/v97-open-items-slides-fx-changes.md` |
| #100 | Covers and slides pack, update offer, save-safety fixes, REL10 | `audits/v50-release-changes.md` |

## In v49 (released 2026-12-16)

| PR | What | Audit |
|---|---|---|
| #89 | X-0 cone lance; doomsdays destroy uncapped ships, rocks, mines, wrecks | `audits/v90-x0-beam-doomsday-changes.md` |
| #90 | DEV twin release step | `audits/v94-dev-build-process-changes.md` |
| #91 | X-0 forms I-V (stages-5 pack) | `audits/v91-x0-forms-changes.md` |
| v49 thread | Release record, REL9 scenario, dev-build.sh fixes | `audits/v49-release-changes.md` |

## In v48 (released 2026-12-16, phone test pending)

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
| #63 | One-piece Throne wreck v2 | `audits/v75c-throne-wreck-v2-changes.md` |
| #64 | Wallet, award and queue | `audits/v87-journal-changes.md` |
| #65 | CI verdicts and hull checks | `audits/v88-ci-changes.md` |
| #66 | Update quotes, repair and resume | `audits/v81-update-changes.md` |
| #67 | Revisioned wrecks | `audits/v81-wreck-changes.md` |
| #68 | Catalog simulation | `audits/v81-econ-changes.md` |
| #69 | Barrel heat timestamps | `audits/v81-heat-changes.md` |
| #70 | Follow-up checks | `audits/v81-review-fixes-changes.md` |
| #71-#84 via #87 | integration5 (table below) | `audits/v89-netcloud-nat-changes.md`, `audits/v89-split-changes.md`, `audits/v89-update-fix-changes.md`, `audits/v89-wreck-fix-changes.md`, `audits/v90-journal-review-changes.md`, `audits/v91-review-closure.md`, `audits/v92-lan-settle-changes.md`, `audits/v93-integration5-review.md` |
| earlier, listed late | Shot look gaps (#37), engine glows (#38) | `audits/v60b-shots-gaps-changes.md`, `audits/v72-engine-glow-changes.md` |
| v48 thread | Dec 14 GPT art, round 3-4 Keep stage art, audit fixes | `audits/v48-release-changes.md` |

The upload verification workflow (#50) merged separately into the releases branch.

## Integrated candidate on 2026-12-15 (merged by #87, 0e97a1e3)

`integration5` at `182b8f43` combines `sc-mod-workspace` at `ead3528b`
with the following PR heads. This trial tree already contains the corrected
Throne v2 table, the LAN cleanup in `6317981` and the regenerated LAN smali.
Inclusion here does not imply an owner merge or a public release.

| PR | Commit | Change |
|---|---|---|
| #71 | `44a248ae` | Throne v2 key `r62780737bbe8610848d8792c` and pre-sign revision check |
| #72 | `b42a0a91` | Combined direct and relay verdict |
| #73 | `189cc585` | LAN helpers and bounded diagnostics |
| #74 | `bf3fc1fa` | Enforced download byte ceiling |
| #75 | `df50117b` | Recovery, repair, CCEF and Activity fixes |
| #76 | `b37772cc` | APK approval evidence and verifier parity |
| #77 | `9c51f54b` | Signed channel, remote payload checks and manifest published last |
| #78 | `ec8774d4` | Hull source lock and additive pack overlap checks |
| #79 | `f4d83da2` | Export of the emulator and NetCloud workflows |
| #80 | `24258990` | Loopback listener retries and atomic HTTP test counters |
| #81 | `4cd4d1e3` | Release index and build instructions |
| #82 | `b77c30ad` | Co-op pack mismatch before a shared suffix |
| #83 | `c8820824` | Review closure audit and audio probe |
| #84 | `36aa8a9d` | LAN loot settlement and bounded gameplay diagnostics |

The deployment PRs target separate branches. #85 (`875fbfaf`) ports the
verifier and channel publisher to `releases`. #86 (`6f8ca062`) installs the
exported workflows and gates on `emulator-tests`. Neither is deployed by
integrating the game. See `tests/ci/README.md` for runner scope.

Check the candidate with `bash scripts/test-jvm-paths.sh baseline` and
`bash scripts/test-jvm-paths.sh`. Run `bash scripts/test-wreck-packs.sh`
before preparing the packs.

Phone evidence remains outstanding for sustained combat and resume at
0, 10 and 20 clears, radar and frame-index comparisons on both peers,
small-screen EN/ES at large fonts, alarm audibility and combat-scale art.

## Before the next release

1. Build with the production key using `MODVER_NAME=v<ver> bash scripts/check.sh <build>`. Keep the APK and its `.apk.build` record.
2. Obtain emulator evidence on that exact APK. REL7 covers v46 to v47 only.
3. Complete the two-agent check and directive audit against the APK SHA-256. Obtain owner approval.
4. Create `<apk>.build.approval` beside the build record using [the evidence format](release-evidence.md). Bind all four references to this APK, source, version and version code.
5. Confirm the verifier on `releases` matches `src/VerifyApk.java` before staging with `scripts/release.sh`. Update `release/VERSION` separately for publication.
6. Confirm the channel workflow and publisher are installed together. Prepare the revisioned packs and increase the signed channel sequence following [the update recipe](../tools/updates/README.md).
