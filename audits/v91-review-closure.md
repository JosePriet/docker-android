# v91 · Closure of the 6.8/10 review

**Scope on 2026-12-15.** The inventory is the 13 defect rows and all 20
priority rows in `gpt-results/30-game-review/REVIEW.md` on
`claude/project-thread-pshhji`. This is a closure check of that score, without
a new gameplay rating. Fixed means the stated behavior is implemented and
checked in the candidate. Partly identifies the exact remaining work, including
deployment or missing device evidence. Open would mean no substantive fix.
The first column of verdicts describes the requested base plus #71–75. The
second includes this review's topic branches. Neither column describes a
released APK.

**Result.** Both candidates close 12 of 13 defects. B12 still depends on
deploying the emulator workflow. The fixes raise fully closed priorities
from 8 to 10 of 20. The other 10 are partly complete.

## Revisions examined

Base `ead3528b41681a05a9b37fc97f545a0f5d3f2c29`. The first four PRs have
parent `894179e4`. I applied their changes relative to that parent in scratch,
keeping the newer base artwork and layout. For #71 the two art/data blobs
already matched the base, so I used its new lookup table and build check.
#75 has parent `ead3528b`. No merge commit or publication was made.

| PR | Head | Examined change |
|---|---|---|
| #71 | `44a248aea8bc62bb0b17ccfb81ef70dbe04f15df` | Wreck revision and build gate |
| #72 | `b42a0a917850d49ba59e14fd54c878e693e9a1fe` | Paired NAT and relay verdict |
| #73 | `189cc585897a5002f7b540ef29574ccf168d9496` | Codec, rendering, network helpers and fault reporting |
| #74 | `bf3fc1faf285f147bef3920205b7dffe0abe9e70` | Signed download byte limit |
| #75 | `df50117bcbdf8a9ca6b3f3894418f1c7e9d80f3c` | Journal recovery, repair, ticket handling and callback lifetime |

Java references are relative to `src/java/fr/testudo/spacecorsair/mod/` in
the combined candidate. Named JVM markers come from newly run tests.
`releases@` refers to `cfc94709aa698dc950e9221581797d34e1518724` and
`emulator-tests@` to `59c8b3f113bd9669f67089897f4254312dfd73b7`.
I read their workflow files separately from the workspace copies.

## Defect ledger

| ID | Before | After | Evidence and remaining action |
|---|---|---|---|
| B1 Guest shift energy | Fixed | Fixed | `ModDimension.java:357–376,503–511`. VDim credited totals 1, 2, 2, 4, discarded late reports on reconnect, handled host zero and a lower restart, and skipped catch-up while ineligible. |
| B2 Refit art reversal | Fixed | Fixed | `ModV35.java:575–601,653–665`, `ModRefitScreen.java:111–126`. V60U passed 32 subsets × 5 hulls × 6 stages, split hulls and enemy overrides. |
| B3 Stale shield cues | Fixed | Fixed | `ModShipFx.java:79–87`. VFx1 passed the former wrap, long idle beyond int range and a reused hull with a new shield. The barrel heat wrap tests passed too. |
| B4 False refit success | Fixed | Fixed | `ModV35.java:512–535`, `ModJournal.java:151–206`. VJournal covered failed writes, both sides of the decision, installation and repeated recovery. Newer stock survived failed renames at purchase and recovery. |
| B5 Lost or misleading CCEF reward | Fixed | Fixed | `ModCcef.java:691–733`, `ModJournal.java:219–283`. JOURNAL OK includes one tuned 1,234,567 receipt, one clear, both currencies and all cores, lost-process retry and invalid-ticket retirement. |
| B6 Wrong update size | Fixed | Fixed | `ModUpdate.java:266–306,360–385,503–517`. V60U matched v45 and v46, full fallback, completed file, remaining bytes and disk allowance. Both oversized response cases stopped once. |
| B7 Police cache | Fixed | Fixed | `ModArt.java:556–584` hashes source bytes. V60U replaced s5 under the same name with the old cache present and separately invalidated the mask entry. |
| B8 Spanish hails | Fixed | Fixed | `work/dtest/check_hails.sh` printed VHAIL VALUES-OK 56 against the assembled game. All seven commanders passed. The translation consistency check reported zero problems. |
| B9 Stale executable | Fixed | Fixed | `build.sh:10–48`, BUILD INTEGRITY OK. Seeded old outputs, then forced dex exit 73 and smali exit 74. Neither left a signed candidate or record. |
| B10 Negative signer verdict | Fixed | Fixed | `src/VerifyApk.java:28–38,84–109`, `src/Sign.java:23–43`, `releases@scripts/verify-release.sh:15–24`. Invalid signature, wrong signer and negative record all failed. Approval evidence is a separate P0 requirement below. |
| B11 V42 false green | Fixed | Fixed | `scripts/check.sh:5–17`. A deliberately wrong expected value produced V42 VALUES-FAIL 1 and exit 1. Deleting the success marker also failed. |
| B12 Swallowed emulator failure | Partly | Partly | CI GATES OK rejected exit 17, timeout 124, missing status/markers, missing emulator, crash and wrong chain while retaining artifacts. `emulator-tests@.github/workflows/emulator-test.yml:41` still swallows status. Install the exported runner files described below and rerun a negative scenario on the branch. |
| B13 Rotated area | Fixed | Fixed | VBudget passed the 45° corner reaching 10.71 inside, both oblique corners, quarter turn and an outside rejection. This is the FX cost meter. |

## Priority ledger

### P0 · Publication

| Review item | Before | After | Evidence and smallest remaining step |
|---|---|---|---|
| 1. Fresh outputs and producer failures | Fixed | Fixed | B9 and B11. `scripts/test-build-integrity.sh` compared both signed copies and records, checked source SHA and printed DEX and APK hashes. |
| 2. Public APK policy at both boundaries | Partly | Partly | Staging reached the worktree check without approval on the parent. The new verifier binds four evidence references to APK SHA, source, version and code. BUILD INTEGRITY OK rejected each missing reference, each mismatched binding, signed private content, wrong version, bad signatures and exactly 90,000,000 bytes. The live release job verifies the snapshot it later attaches but lacks the evidence check. Port the identical verifier as described below and run its negative fixture on the publication checkout. |

### P1 · Progress and correctness

| Review item | Before | After | Evidence and smallest remaining step |
|---|---|---|---|
| 1. Durable payments and bounded UI | Fixed | Fixed | B4–B5 and JOURNAL OK. The suite covered purchase, award and repair checkpoints, a busy slot, timeout, dead Activity and 32 competing claims against drain. |
| 2. Sparse stages and generated police art | Fixed | Fixed | B2 and B7. V60U tested Crimson Throne, Comet, Raptor, Albatros and Monolith, including zero and full packs. `ModPoliceGen.java:84–98` retains the police source rule. Tests simulate separate launch listings. |
| 3. Guest hits and session reset | Fixed | Fixed | B1. VDim also accepted a new link's identical total from zero and consumed a reset followed by the same total between ticks. |
| 4. Update quote and content repair | Fixed | Fixed | B6. V60U detected same-length damage, fetched one verified copy and matched a resumed range to the quote. `ModUpdate.java:724–737` offers the repaired chain under Download content. |
| 5. Wreck compatibility and publication order | Partly | Partly | The base failed `wreck_revisions.py` on Throne v2. #71 passed 143 revisions. VScar passed legacy reader, old cache, missing pack, safe mode and undo. WRECK PACKS OK verified common and four-file overlay routing. The live channel workflow still uploads a wildcard. Deploy the tested two-file publisher below. Keep wrecks-54-1 for build 54 and use fresh immutable names. |
| 6. Enforce tests and bind network checks | Partly | Partly | B11–B12, CI GATES OK, MAPPING OK and NAT GATE OK. Both jobs refused the wrong SHA and a branch name. No-path on two independent mappings failed, and both relays remained mandatory. Install the runner export to replace the historical branch defaults on the separate runner branch. |
| 7. Catalog and unlock modeling | Fixed | Fixed | `tools/sim/econ_sim.py:92–111`, three simulation tests including intentional drift, and PACE-OK. The report separates cash, fitted, unlock, purchase and full refit for solo/co-op with and without CCEF. Solo purchases were 10.20 h cruiser and 13.08 h battleship against 2 h and 8 h targets. Owner decision only. No price or tuning change. |
| 8. Sustained low-end battle and recovery | Partly | Partly | `ModPerf.java:9–21,137–145` and VBudget histogram tests prove instrumentation. Heap figures are not process RSS. Run 0/10/20 clears with background/resume, capture peak RSS externally and compare p50/p90/p99, stalls, GL errors, drops and time over 33 ms before claiming 30 FPS. |

### P2 · Clarity and maintenance

| Review item | Before | After | Evidence and smallest remaining step |
|---|---|---|---|
| 1. Shield timing, FX cost and essential warnings | Fixed | Fixed | B3 and B13. `ModFx.java:591–610` and VBudget queued both arrival rings above cap after flipbook overflow and expired them. |
| 2. Profile radar and frame index separately | Partly | Partly | FRAME PARITY OK covered 256 frame pairs and 64 radar scenarios. `ModFx.java:22–23` leaves both switches off. Run the same host/guest phone replay with neither switch and each alone, comparing times and memory. |
| 3. Separate transport, frames and session rewards, diagnose failures | Partly | Partly | #73 provides `ModLanCodec.java:12–48`, `ModLanRender.java:18–50`, ModStun and ModNetAddress. V49, WireParity, BatchSession and BatchHooks passed. TRACE OK admitted one line for 3,200 same-site calls. `ModLan.java:1129–1171` still owns loot. Extract settlement behind the existing session interface and extend the bounded reporter to remaining silent gameplay catches in a maintenance pass. No gameplay rewrite during freeze. |
| 4. Teach survival and automatic states, hails and small screens | Partly | Partly | B8, `ModPrologue.java:415–418,465–466`, `ModTeach.java:39–58` and V49 teach checks. Ability names alone do not establish comprehension. Check the boss floor, shift, cloak, soak and the five-follow limit (`ModCcef.java:125–138,589–590`) with new players in both languages at large text on the smallest landscape phone. Correct any missed cue after freeze. |
| 5. Approved asset register and overlap checks | Partly | Fixed | A staged build-0 copy of APK-owned albatros_glow_e.webp passed the parent. The new register ties source location to the form, mask, parts, FX and wreck fingerprints. HULL-ASSETS TEST OK rejected an APK shadow, duplicate stems, moved ownership, stale layers, bad masks and invalid rectangles. A targeted replacement and a partial stage delta passed. |
| 6. Release index and shared recipe | Partly | Fixed | `docs/RELEASES.md` stopped at #62. The corrected snapshot covers #63–70 and separates #71–75, the live v47/build 54 manifest, pack revisions and phone work. Index paths were checked on disk. CLAUDE.md points to the shared command, staging and publication remain distinct. |
| 7. Audio priority and cue isolation | Partly | Partly | VElite checked priority 3 for siren/alarm, 2 for warnings and 1 for weapons. AUDIO ISOLATION OK 34/35 skipped wpn_auto while loading every other cue through `ModSound.java:52–89`. Saturate all eight real SoundPool streams on a phone and verify both alerts remain audible. |

### P3 · Polish

| Review item | Before | After | Evidence and smallest remaining step |
|---|---|---|---|
| 1. Refit history | Fixed | Fixed | `ModRefitScreen.java:216–218,717–735` selects previous, current and next approved forms in the bay. V60U checked bilingual six-form rows, gaps and unknown keys. |
| 2. Throne v2 and Hornet s4 | Partly | Partly | `work/wreckdata.json` has one collapsed Throne v2 piece, `ModWreckData.java:574` binds its revision and `scripts/gen_engine_glow.py:21–23,46` uses the Hornet stern slots. VFx2 passed Low selection, which uses v1. Confirm v2 on Medium/High and Hornet s4 at actual combat scale on a phone before sign-off. |
| 3. Co-op pack comparison and Updates shortcut | Partly | Partly | The original message named c on both sides for x,b,c versus y,b,c. PACK MISMATCH OK now names x and y and detects an earlier digest difference. V49 still refuses incompatible peers. `ModLan.java:243–250` directs users to the menu. A direct Updates control is a deferred UI feature. |

## Branches and handoff

All branches below have the prefix `claude/project-thread-pshhji-` and the
single parent `ead3528b`. I fetched each published head and compared its tree
with the corresponding local commit.

| Suffix | Head | Scope |
|---|---|---|
| release-evidence | `b37772cc356dfb051a430935068d4a9be349f2c7` | Staging, shared upload verifier and negative fixtures |
| channel-order | `9c51f54bac274aa830b41388dfdea9271bc696f8` | Signed channel publisher, workflow template and offline failures |
| pack-overlap | `ec8774d4af0c128b113cc61fa18250c352237885` | Source-aware hull lock and additive pack checks |
| ci-handoff | `f4d83da26845ba14effe3f0ddb27e421cc4c6e39` | Export tested gates for the separate runner checkout |
| jvm-fixtures | `242589904cc374e5ea4361cbb69ac3a2e075ab4f` | V49 listener readiness and V60U HTTP accounting |
| release-index | `4cd4d1e31fcc063789704ebc6b0c0bbfcb8db40c` | Live versus pending revisions and shared build directions |
| join-pack-fix | `b77c30add04c140ad3a6b527782573735005181c` | Earlier mismatch behind equal trailing packs |

The source changes were tested together. Generate the binary outputs again
after integration, especially `ModLan.smali` with #73, `V49*.class` with #73
and `V60U*.class` with #74. Each independent topic was built against its own
base. Taking a whole binary snapshot from one side can erase the other side.

### Remaining deployment work

1. **Release verifier.** Port `src/VerifyApk.java` to
   `scripts/VerifyApk.java` on releases before staging. The existing
   `scripts/verify-release.sh` compiles this location. I ran that script
   locally against a disposable APK with the candidate verifier. Missing
   approval failed, matching fixture evidence passed and both cmp and
   SHA256SUMS verified the output. Staging also checks verifier parity.
   The four PASS references in `docs/release-evidence.md` record attestations.
   A reviewer still has to check their contents. No owner approval was inferred.
2. **Signed channel.** Copy `tools/updates/channel-workflow.yml` to
   `.github/workflows/channel.yml` and `tools/updates/channel_publish.py`
   to `scripts/channel_publish.py` together on releases. The publisher checks
   the ECDSA signature, reads back the APK and all referenced payloads, then
   replaces the signature followed by the manifest. Existing names are immutable
   for packs and patches. The two fixed manifest filenames cannot be switched
   atomically. During the interval the client rejects a mismatched pair.
   CHANNEL ORDER OK used a local release adapter and a temporary signing fixture.
3. **Runner.** After integrating #72, run
   `python3 -I tests/ci/export-runner.py out/runner`. Review the two workflows
   and two scripts together for emulator-tests. The exported NetCloud dispatch
   requires an explicit game SHA. The exporter made no remote changes. The
   emulator verdict remains scoped to REL7. Require the new APK's own markers
   before using a different scenario as release evidence.

## Test record

I ran the following from the relevant checkout. The integrity script uses a
disposable clone of the committed topic. The combined checkout applied only
source and asset changes, regenerated the mod snapshots and ran both paths.
The scratch checkout's Git HEAD alone cannot identify these overlaid inputs.
The resulting APK was for verification only.

```bash
# On the original base, then on release-evidence
bash scripts/test-build-integrity.sh

# In each keyless build checkout
(
  set -euo pipefail
  test ! -e work/key.p12
  pin=$(mktemp)
  cp scripts/release-cert.sha256 "$pin"
  trap 'cp "$pin" scripts/release-cert.sha256; rm -f work/key.p12 "$pin"' EXIT
  keytool -genkeypair -keystore work/key.p12 -storetype PKCS12 -storepass android -keypass android -alias fixture -keyalg RSA -keysize 2048 -dname CN=Disposable -validity 2
  keytool -exportcert -keystore work/key.p12 -storepass android -alias fixture | sha256sum | cut -d' ' -f1 >scripts/release-cert.sha256
  bash scripts/check.sh 60
)
test ! -e work/key.p12
git diff --exit-code ead3528b -- scripts/release-cert.sha256
M=fr/testudo/spacecorsair/mod
git restore --source=ead3528b -- work/smali/$M/ModFx.smali work/smali/$M/'ModFx$Sprite.smali'
bash scripts/test-jvm-paths.sh baseline
bash scripts/test-jvm-paths.sh
python3 -I scripts/wreck_revisions.py
bash scripts/test-wreck-packs.sh
bash scripts/test-hull-assets.sh
python3 -I scripts/test-channel-order.py
python3 -I tests/ci/test-gates.py
python3 -I tests/ci/test-export.py
python3 -I tests/netcloud/test-gate.py
python3 -I tools/sim/test_sim.py
python3 -I i18n/lang/check_gpt.py .
node server/rendezvous/test/registry.test.mjs
```

For the probes, the classpath starts with a fresh conversion of the candidate
DEX. Run the audio probe with the audit files present.

```bash
D=$PWD/out/final
mkdir -p "$D"
unzip -p out/space-corsair-mod-signed-v60.apk classes.dex > "$D/game.dex"
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$D/game.jar" "$D/game.dex"
CP=$D/game.jar:$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls
bash work/dtest/check_hails.sh "$D/game.jar"
bash audits/v91-audio-probe.sh "$D/game.jar"
bash tests/net/test-log-limit.sh "$CP"
javac -nowarn -cp "$CP" -d "$D" codex/tools/b2-08/jvm/android/util/*.java \
  codex/tools/b2-07/fixtures/android/text/TextUtils.java tests/net/{WireParity,PackMismatch}.java \
  tests/netcloud/{NetCloud,MappingTest}.java codex/tools/b2-04/EventTool.java codex/tools/b2-08/Battle.java \
  work/dtest/$M/{Batch*,B6Refactors,B2Calibration,FrameParity,ProcgenEventsTest,V49,V60U}.java
for t in WireParity PackMismatch MappingTest BatchSession BatchHooks FrameParity; do
  java -Xverify:all -cp "$D:$CP" "fr.testudo.spacecorsair.mod.$t"
done
(cd work/dtest && for t in V49 V60U; do java -Xverify:all -cp "$D:$CP" "fr.testudo.spacecorsair.mod.$t"; done)
```

- Final combined build 60 passed 27 programs, JOURNAL OK, 143 wreck revisions,
  128 layered images, PACE-OK, v1/v2 disposable verification and BUILD-OK.
  APK size was 73,820,621 bytes. Regenerated baseline, Java and reassembled
  smali each passed 27/27. Signer pin restored and disposable keys removed.
- During separate builds the original V49 fixture once hit connection refused
  at line 169 after a fixed 400 ms delay. V60U once failed its range assertion
  at line 421. Its server incremented a plain shared counter after the client
  could read the full response. Both passed on unchanged reruns. The fixture
  fixes bound connection retries to three seconds before any protocol exchange
  and publish an atomic byte count before the write. Three additional pairs
  of V49 and V60U passed on the final assembled game.
- REGISTRY OK, MAPPING OK, TRACE OK, FRAME PARITY OK, VHAIL VALUES-OK 56,
  PACK MISMATCH OK, AUDIO ISOLATION OK 34/35 and all offline gate markers
  passed. BatchSession and BatchHooks completed 123 and 55 cases. The
  WireParity digest before and after these fixes was
  `8d4fe03dbe9716aee3bdac46ee3f066df9b60248e883870f46ba3680fcb74511`.
- Hornet s4 engine-mask pixels above alpha 11 occupied x=440–584, y=865–908
  on the 1024 canvas. Throne variant counts read 2, 1, 5. These file checks
  cannot establish combat-scale readability.
- Local OpenJDK 21 lacked javac and jar launchers and ct.sym. Temporary
  launchers invoked the compiler and jar modules, translating `--release 8`
  to `-source 8 -target 8`. That targets bytecode level without a Java 8 API
  surface check. Two unrelated FloatBuffer.position descriptor changes were
  excluded before the baseline. Rebuild with a complete JDK and the production
  signing key. No hosted jobs, device runs, protected-branch writes, release
  uploads, gameplay features or price changes were performed.
