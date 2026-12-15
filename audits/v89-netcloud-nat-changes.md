# v89 · NetCloud direct and relay verdict

Parent 894179e4. The reported failure on run 49565362201 motivated this change. Candidate counts include local interfaces and predicted ports. The probe now measures port equality directly on each peer's own socket using both configured STUN servers. It makes two dedicated requests before discovery in the test program only. Missing mappings give unknown, which provides no evidence to waive a direct failure.

The host and guest matrix jobs record separate direct and relay return codes. Each requires relay exit 0 and a relayed=true success. A final job reads both logs and status files for the same attempt. Two direct successes require exit 0 and relayed=false. Paired FAIL no path results with exit 1 are excused only when at least one peer measured per-destination mapping. The summary then includes `direct: not possible (per-destination NAT)`. Unknown-only, endpoint-independent pairs, disagreement, absent evidence, other failures and abnormal exits remain red on direct failure. Selfrelay and SHA checks remain in place.

## Local checks

```bash
cmp .github/workflows/netcloud.yml tests/netcloud/netcloud.yml
python3 -I tests/netcloud/test-gate.py
python3 -I tests/ci/test-gates.py
mkdir -p ../logs/cloud
javac --release 8 -nowarn -cp work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls -d ../logs/cloud src/java/fr/testudo/spacecorsair/mod/*.java tests/netcloud/NetCloud.java
javac --release 8 -nowarn -cp ../logs/cloud -d ../logs/cloud tests/netcloud/MappingTest.java
java -cp ../logs/cloud fr.testudo.spacecorsair.mod.MappingTest
bash scripts/check.sh 60
bash scripts/test-jvm-paths.sh baseline
bash scripts/test-jvm-paths.sh
git diff --check 894179e4
```

Identical YAML, bash syntax checks, NAT GATE OK (15 paired log cases), CI GATES OK and MAPPING OK. The symmetric no-path fixture passed with the required summary. The same logs with both mappings endpoint-independent failed. A relay nonzero exit failed even with a success marker. Build 60 passed 27 programs, hull and pace checks, and disposable signing at 73,816,525 bytes. Committed smali, Java and fresh assembly passed 27/27 each. No hosted runs or live lobby traffic.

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
