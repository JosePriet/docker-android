# v87 · Wallet recovery and station queue

Parent `85cdb1749b80a24edb9e5a118c9344063fcfae57` on sc-mod-workspace.

## B4 and B5

- ModJournal writes the stock Inventory in the game's Gson format to a unique file beside `inventory`, syncs it and verifies both balances by reading it back. One synchronous preference commit selects that UUID alongside the refit level, parts and optional core, or the CCEF payout, clears and inbox receipt. Failed commits restore the touched preference keys because Android can change its RAM map first.
- Until that decision, restart ignores the unselected file. After the decision, the stock restore hook in ModSave loads a selected image still awaiting installation. Same-directory rename consumes the image. Repeated restores use the installed inventory, avoiding a second debit or award. Orphan files are removed at restore.
- A purchase is bound to the ship and level shown when tapped. The grant saves a victory ticket containing the previous clear count and tuned amounts, replacing the persisted hunt. A pending ticket retries on the game thread. The same decision that grants it consumes the ticket and appends one localized receipt. Pop-ups, gold text and achievements run separately after the grant.
- ModGameQueue has one slot and no caller-side fallback or latch wait. A two-second timer cancels unclaimed work and reports pending for claimed work. A late result is delivered once. A claimed job retains the slot until completion so a stalled write cannot be duplicated. The worker can service a paused station only while holding the stock pause monitor with the game thread waiting in GameThread.run. An unrecognized thread state or unavailable private field falls back to a normal tick or cancellation. Gift codes, armour repair and both refit interfaces use the async path.

## Evidence

```bash
bash scripts/test-jvm-paths.sh baseline
bash scripts/test-jvm-paths.sh
bash scripts/check.sh 60
grep -v '^JOURNAL OK' out/build-v60.log >/tmp/no-journal
bash scripts/check.sh --markers /tmp/no-journal
git diff --check 85cdb174
```

The untouched parent passed 26/26 on its committed smali. The candidate passed 27/27 on Java and 27/27 after dexing the new mod and assembling it with the game's smali. Build 60 passed 27 JVM programs, JOURNAL OK, PACE-OK, signature verification under the disposable pin and BUILD-OK. It measured 73,804,237 bytes. Removing JOURNAL OK returned 1. The diff check passed.

VJournal exercises 20 purchase or grant cases using stock Inventory, Gson, real files and a preferences double. Each case simulates two restarts. Cases cover normal success, commit false, a thrown commit, process loss between memory and disk, after disk persistence, after image sync, after the decision, after either live balance change and after install. Checks include level 9 to 10, parts, final core, both balances, seven faction grants, neutral cores, one clear, a single receipt at 1,234,567 credits, stale purchase and duplicate victory rejection. A stalled worker, duplicate tap, unclaimed timeout and repeated callback exercise the queue separately.


The candidate's first committed-smali run stopped at V49.java:165 with a loopback connection refusal. Rerunning `bash scripts/test-jvm-paths.sh baseline` unchanged with no other JVM suites running passed 27/27, including JOURNAL OK. These are JVM failure injections. Real Android lifecycle transitions, actual process kills, storage hardware failure and production signing remain unverified.
### Toolchain and disposable signing

This host had OpenJDK 21 modules but no javac or jar launcher and no Java 8 release symbols. Temporary launchers ran `java -m jdk.compiler/com.sun.tools.javac.Main` and `java -m jdk.jartool/sun.tools.jar.Main`. As in the review, the compiler launcher translated `--release 8` to `-source 8 -target 8`. That targets Java 8 bytecode without enforcing its API surface. It selected the newer FloatBuffer.position return type in two unrelated ModFx smali files. Those two snapshots were restored to the parent versions. The disposable APK is test evidence only. Rebuild on a full JDK and the production key before shipping.

The following commands ran in a test checkout with no production key. The trap restores the public pin and removes the throwaway key. No test APK, pin or key is in the diff.

```bash
set -euo pipefail
test ! -e work/key.p12
tmp=$(mktemp -d)
cp scripts/release-cert.sha256 "$tmp/pin"
trap 'cp "$tmp/pin" scripts/release-cert.sha256; rm -f work/key.p12; rm -rf "$tmp"' EXIT
keytool -genkeypair -keystore work/key.p12 -storetype PKCS12 -storepass android -keypass android -alias fixture -keyalg RSA -keysize 2048 -dname CN=Disposable -validity 2
keytool -exportcert -keystore work/key.p12 -storepass android -alias fixture | sha256sum | cut -d' ' -f1 >scripts/release-cert.sha256
bash scripts/check.sh 60
grep -E '^(size|version|dex_sha256|apk_sha256)=' out/*.apk.build
```
