# v90 journal cross-review

Reviewed merged PR #64 (head `145c8e34`, merge `2b129c1c`) on
`ead3528b41681a05a9b37fc97f545a0f5d3f2c29`. Line references below use that
checkout. Java paths are relative to `src/java/fr/testudo/spacecorsair/mod/`.

## Findings and regression cases

1. **New inventory lost after a failed rename.** `ModJournal.java:66-70,100-101,125`.
   Buy for 1,200 from 7,000. If either installation or recovery cannot rename
   the selected image, the dirty live inventory can subsequently save 6,200
   credits and 42 alien credits. Restart reinstalls 5,800 and the old alien
   balance. The next purchase can also install that obsolete image before its
   own decision. Killing the process at its sync point exposes the same loss.
   All four combinations failed against the parent. The decision now records
   the stock file's modification time and SHA-256 alongside the image ID.
   Both entry points check for a changed, readable stock save before replay.
   `VJournal.stale` blocks the rename with a directory and preserves the old
   timestamp on the subsequent save to exercise the digest. `installDeath`
   verifies recovery from truncated stock and death after rename before pointer
   cleanup. A pointer alone was harmless on the parent once the image was gone.
   Cleanup runs after consumption and does not decide the transaction.

2. **Free Ironclad repair after restart.** `ModIronclad.java:342-350,466-469`.
   `Inventory.smali:1740-1759` only changes RAM and sets dirty. If armour
   preferences reach disk and the process dies before inventory storage runs,
   the original credits return alongside full armour. The existing journal now
   decides the repair debit and the flown hull's armour together. Live plates
   change only on success. `VJournal.repair` checks insufficient funds and the
   balance/armour pair after each fault and two boots.

3. **CCEF ticks blocked indefinitely.** `ModCcef.java:521-527,705-712` and
   `ModJournal.java:170-176,186-195`. On the parent, a saved `2,3` throws on
   every attempt. A ticket for clear 1 with clear 2 already saved, an excessive
   amount or a full faction counter returns false forever. These failures
   persisted through restart. Every frame returned before normal CCEF work.
   `VJournal.invalid` exercises the settlement path, including wrong types,
   invalid fields, stale serials and overflow. A rejected string is retained
   in `ccef_rejected_v90` and removed from the payable slot in one commit,
   without credit, cores, receipt or clear. A non-string award is removed.
   A failed commit keeps the active ticket for retry. The cached victory follows
   the stored ticket after settlement. `ticketDeath` checks death before and
   after the victory decision and a single subsequent payout.

4. **UI callback after destruction.** `ModGameQueue.java:19,74,89,116` and
   `ModRefitPanel.java:51-55`. Recreating a station can destroy the original
   Activity with `isFinishing() == false`. A late completion can try to reopen
   the dialog on that Activity. The parent delivered to the dead test screen.
   Busy, timeout and completion callbacks now check configuration change and,
   where available, destruction on dispatch. `VJournal.gone` checks those
   callbacks, slot reuse and delivery to a live screen. Null-Activity gift
   callbacks remain supported.

## Other paths checked

- The existing refit and grant matrix plus repair covers 30 cases with two
  restarts each. Normal completion, commit false/throw, memory-only and durable
  commit interruption, image sync, post-commit, each live balance update and
  installation all passed. No additional double debit or double award appeared.
  `ModSave.java:21-29` installs recovery before refunds. `ModV35.java:512-535`
  rechecks the ship, level and costs. Both refit screens use the same queue.
- `ModGameQueue.java:49-65,95-105` serializes claims by job identity and
  claimed state. The paused worker checks the waiting run frame while holding
  the same monitor used by resume. `VJournal.race` races the worker's actual
  execute method with drain 32 times and retries each stale claim after slot
  reuse. One winner per job. Existing timeout, busy and duplicate-delivery
  tests passed. No change to claim synchronization was needed.
- `ModDev.java:201-233` checks hull ownership and missing items before calling
  stock storage. Repeating a partially saved gift can restore missing items.
  It spends no currency and consumes no one-use ticket. The stock player and
  inventory files remain separate.

## Commands and results

Ran the first baseline before editing. The local OpenJDK 21 runtime lacks
javac and jar launchers and ct.sym. Temporary launchers outside Git invoked
`java -m jdk.compiler/com.sun.tools.javac.Main` and
`java -m jdk.jartool/sun.tools.jar.Main`. As in v87, the compiler launcher
translated `--release 8` to `-source 8 -target 8`. This targets Java 8 bytecode
without checking the entire Java 8 API surface. Only the two unrelated ModFx
snapshots selected a newer FloatBuffer.position return type. Restored those
files before testing the exact smali tree for handoff.

```bash
bash scripts/test-jvm-paths.sh baseline
# After editing, use an isolated signing fixture.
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
bash scripts/test-jvm-paths.sh
bash scripts/test-jvm-paths.sh baseline
git diff --check ead3528b
```

Copied `VJournal*.class` from the build's temporary work/dtest directory
during the run and compared with an independent compile. The following
reproduces the class refresh with the same JDK.

```bash
M=fr/testudo/spacecorsair/mod
CP=work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls
classes=$(mktemp -d)
javac --release 8 -nowarn -cp "$CP" -d "$classes" src/java/$M/*.java
javac -nowarn -cp "$classes:$CP" -d work/dtest work/dtest/$M/VJournal.java
java -Xverify:all -cp "work/dtest:$classes:$CP" fr.testudo.spacecorsair.mod.VJournal
```

| Check | Result |
| --- | --- |
| Parent baseline | 27/27 committed smali |
| Disposable build 60 | 27 JVM programs, JOURNAL OK, 128 layered assets, PACE-OK, v1 and v2 verified, 73,816,525 bytes, BUILD-OK |
| JVM comparison | 27/27 Java and 27/27 rebuilt smali, JOURNAL OK on both |
| Candidate baseline | 27/27 final committed smali, JOURNAL OK |
| git diff --check ead3528b | Passed |
| Saved VJournal classes | Byte-identical to separate compile, standalone run printed JOURNAL OK |
| Signing cleanup | Original pin compared byte for byte, disposable key removed |

## Limits

The test harness uses real Inventory, Gson and files with simulated death and
preference persistence. The repair reproduction modeled a completed armour
preference write before the stock save. The old live balance was 5,800 and
dirty, then 7,000 on restart with armour 1,000/1,000. Queue tests enter the
shared claim site directly. They do not emulate Android's monitor stack,
Activity manager or actual device kills. Production signing remains with
Claude.

An existing v87 image has no record of the prior inventory. Its first recovery
keeps the v87 decision authoritative. If that installation fails, recovery
records the stock version for later attempts. There is no reliable way to
distinguish a pre-upgrade overwrite from the original stock file without that
record. A valid ticket that cannot fit the stored numeric counters is preserved
for diagnosis without issuing a partial payout.
