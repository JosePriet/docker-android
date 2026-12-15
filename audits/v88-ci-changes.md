# v88 · Emulator verdict, NetCloud revision and hull validation

Parent `85cdb1749b80a24edb9e5a118c9344063fcfae57` on sc-mod-workspace. The game branch lacked the active workflows, so this ports both to the requested base. The emulator-tests branch is unchanged.

## Changes

- B12 · The REL7 emulator job checks out the runner, tap helper and reference manifests from emulator-tests at `59c8b3f113bd9669f67089897f4254312dfd73b7`. The scenario still exercises the released v46 to v47 update through its online test channels. It does not install a local v60 build.
- `tests/ci/capture.sh` records the actual producer status under a 30-minute timeout with a 15-second kill grace. Video and upload run even after errors. The final always-run verdict requires status zero, a successful install, completion, matching v46 and v47 pack IDs and digest prefixes in order, v47 code 1054, no remaining update prompt, a UI dump and the final flight marker. Missing evidence, unknown scenarios and crash signatures fail. The runner's broad log error count includes unrelated Android messages and is not itself a test count.
- Both NetCloud jobs use the same full candidate SHA, defaulting to the triggering revision. They compare HEAD before compiling, propagate failures and check the expected role or relay markers. The workflow and its tests/netcloud copy match. Push triggers target only the relevant paths on sc-mod-workspace. No hosted job was requested or dispatched.
- `build.sh` appends the hull checker output to the build's JVM log under pipefail. `scripts/check.sh` requires its positive image count before signing.

## Local checks

```bash
python3 -I tests/ci/test-gates.py
bash scripts/test-hull-assets.sh
python3 -I scripts/hull_assets.py
CP=work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls
mkdir -p ../logs/netclasses
javac --release 8 -nowarn -cp "$CP" -d ../logs/netclasses src/java/fr/testudo/spacecorsair/mod/*.java tests/netcloud/NetCloud.java
bash scripts/test-jvm-paths.sh baseline
bash scripts/test-jvm-paths.sh
bash scripts/check.sh 60
bash scripts/check.sh --markers out/build-v60.log
grep -v '^HULL-ASSETS OK' out/build-v60.log >../logs/no-hull.log
bash scripts/check.sh --markers ../logs/no-hull.log
```

- CI GATES OK with PyYAML. The local runner copied evidence to an artifact directory before checking each verdict. The positive case returned 0. Forced exit 17 and GNU timeout 124 (one-second fixture) each returned verdict 1 with progress retained. A missing flight marker, wrong chain, fatal log, disconnected emulator and missing status each returned 1. Both NetCloud jobs accepted HEAD and refused an unrelated SHA and a branch name. NetCloud compiled. No live peers or hosted emulator ran.
- The archived sc-v47-update2 files from emulator-results run 198 at `410c36dff39776598c9bd552061bafbd62dc1b6e` also passed. The replay used progress.txt, install.txt, logcat_live.txt and ui_r47_after.xml under ../logs/rel/out and the pinned reference manifests under ../logs/rel/scenario/tests. The old run lacked status capture, so only for this replay we supplied `echo 0 >../logs/rel/out/test.exit`. Running `(cd ../logs/rel && python3 ../../ci/tests/ci/verdict.py REL7)` printed EMULATOR REL7 OK. This validates the evidence format only.
- All five hull fixtures passed. The tree reported HULL-ASSETS OK for 128 images with layers. The original build log passed and removing that line made the marker check exit 1.
- Committed smali passed 26/26 on the clean parent, identical for all game code, tests and smali. Candidate Java and fresh assembly each passed 26/26. Build 60 passed 26 JVM programs, the hull gate, PACE-OK, disposable signature verification and BUILD-OK at 73,800,141 bytes.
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
