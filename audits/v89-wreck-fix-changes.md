# v89 · Catch stale wreck revisions before signing

The requested parent 894179e4 and a4c182de agree on all 143 revisions. The newer sc-mod-workspace commit ead3528b brought in the approved one-piece Crimson Throne v2 but retained the former four-piece atlas key in ModWreckData.java line 574 and the matching smali. The APK could look up the earlier layout, and pack_build.py refused to write the new overlay.

This branch starts at 894179e4 and uses the exact WebP and work/wreckdata.json from ead3528b. No art was regenerated. The new compiled key ends in r62780737bbe8610848d8792c. Relative to ead3528b the only functional differences are the Java and smali key and a mandatory revision check in build.sh before signing. This catches mismatches even when hull_assets.py passes.

## Verification

- On 894179e4, `python3 -I scripts/wreck_revisions.py` and `bash scripts/test-wreck-packs.sh` passed.
- On ead3528b, `python3 -I scripts/hull_assets.py` passed 128 images, but `python3 -I scripts/wreck_revisions.py` and `python3 -I tools/updates/pack_build.py work/packart ../logs/bad.zip --id test --build 60 --wreck-overlay` failed with a stale APK table. The pack command returned 1.
- On this branch, `python3 -I scripts/wreck_revisions.py --write` followed by `python3 -I scripts/wreck_revisions.py` passed for 143 keys. `bash scripts/test-wreck-packs.sh` passed with 139 common entries, four overlay entries and both negative cases.
- `bash scripts/check.sh 60` passed 27 programs and the revision, hull, pace and signature gates at 73,812,429 bytes.
- `bash scripts/test-jvm-paths.sh baseline` passed 27/27 on committed smali. `bash scripts/test-jvm-paths.sh` passed 27/27 on Java and 27/27 after assembly.
- `git diff --check 894179e4` passed. No packs were published.

## Local signing and JDK

OpenJDK 21 had the compiler and jar modules but lacked their launchers and ct.sym. Temporary wrappers invoked `java -m jdk.compiler/com.sun.tools.javac.Main` and `java -m jdk.jartool/sun.tools.jar.Main`, translating `--release 8` to `-source 8 -target 8`. This checks bytecode level only. Two unrelated FloatBuffer return descriptors in ModFx and ModFx$Sprite were restored to their parent smali before testing committed smali. Production signing and device checks remain with Claude. No keys, pin changes or APKs were committed.

The disposable build ran in a shell with the following setup.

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
