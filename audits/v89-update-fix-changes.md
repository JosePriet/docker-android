# v89 · Limit update responses to the accepted size

Parent 894179e4. The merged ModUpdate is identical to f7f5d9c6. At ModUpdate.java lines 479–481 the worker wrote an entire read before comparing it with the signed size. Lines 443–454 treated oversize as a transient error. With a four-byte target and a five-byte HTTP 200 response the old worker made six requests and left a five-byte partial file.

The worker now refuses an oversized Content-Length before opening the destination and bypasses retries on a size change. For a chunked response the application reads at most the remaining bytes and only promotes data matching the signed SHA-256. HTTP stack buffering and network overhead are outside that limit. V60U tests both response types against a local server, requiring one request and no damaged file. Normal range and offline promotion tests still run.

## Verification

- `bash scripts/check.sh 60` passed 27 JVM programs, hull and pacing gates and disposable v1/v2 signing at 73,816,525 bytes.
- `bash scripts/test-jvm-paths.sh baseline` passed all 27 on the committed smali.
- `bash scripts/test-jvm-paths.sh` passed all 27 on Java and 27 after reassembly, including both new cases.
- `git diff --check 894179e4` passed.

The committed V60U bytecode was rebuilt with the assembled game classes.

```bash
mkdir -p out/jvm
unzip -p out/space-corsair-mod-signed-v60.apk classes.dex >out/jvm/game.dex
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o out/jvm/game.jar out/jvm/game.dex
javac -nowarn -cp out/jvm/game.jar:tools/android-4.1.1.4.jar:work/stubcls -d work/dtest work/dtest/fr/testudo/spacecorsair/mod/V60U.java
```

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
