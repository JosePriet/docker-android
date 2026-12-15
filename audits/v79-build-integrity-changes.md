# v79 · P0-A · Build, signature and test integrity

Base `sc-mod-workspace` at `629936b5c160e0805b4479dac7cd3b175d21d332`. No hooks reapplied. No release, worktree staging or deployment.

## What changed

- **B9** — One build at a time per checkout. After locking, `build.sh` invalidates the target build number's two APK copies and records. A private `out/.candidate.*` directory holds fresh classes, DEX, disassembly, the stock smali copy with the mod subtree replaced, the assembled game, tests, dictionary, resources and APKs. No producer status is hidden by a filter. Failure removes the run and its candidate. Successful builds keep the root and `out/` copies with adjacent `.apk.build` files. The checked-in mod smali (`work/smali/fr/testudo/spacecorsair/mod/`) and `i18n/lang/es_full.json` are refreshed from the run only after every check and the signature pass, so a failed build never touches them (Claude review fix: CLAUDE.md requires these snapshots to be committed with each build).
- **B10** — The tracked `work/Sign.class` was removed. Each run compiles `src/Sign.java` and `src/VerifyApk.java` into its own work directory. A negative verification, absent v1/v2 signature, unexpected signer, package, version or size fails before promotion. Sign deletes incomplete output. The script also compares the packaged DEX, resources and manifest byte for byte. The strict bound is 90,000,000 decimal bytes, exclusive.
- The record contains the checkout HEAD, SHA-256 of the actual packaged DEX and APK, byte count, version name and code, signer digest and verification result. HEAD identifies the checkout commit. It does not capture uncommitted edits or attest to the build host. Use a clean checkout for production.
- **B11** — Scanned the entire dtest tree. All 24 Java files containing FAIL now exit nonzero on failure, including V42 and nested tests. VCCEF already exited correctly. The JVM suite uses freshly compiled tests and `-Xverify:all`. The `scripts/check.sh --markers` gate runs before signing and requires V42 VALUES-OK. A failed economy check also blocks promotion.
- `scripts/release.sh` rechecks an APK snapshot against the public pin, manifest, record, size and public asset policy before touching a releases checkout. It stages the APK and record together and reports “staged”. Build number and release label may differ, e.g. build 54 maps to versionCode 1054 while the public label is v47. A private DEV APK is still buildable locally and is ineligible for staging.

## Reproduction and results

Run from the game checkout. The integration test uses a local clone of the committed tree, a disposable PKCS12 fixture and a temporary test pin. It points staging at a nonexistent checkout. It cannot push to a release branch.

```bash
git grep -n -e 'FAIL' -- 'work/dtest/*.java'
for f in build.sh scripts/{check,release,test-build-integrity}.sh; do bash -n "$f"; done
MODVER_NAME=v47-test bash scripts/check.sh 54
bash scripts/test-build-integrity.sh
```

The ordinary build ran 26 programs and passed all markers, PACE-OK, Spanish dictionary generation (1,570 entries), manifest update and unsigned ZIP integrity (1,132 entries). It exited 1 on the missing `work/key.p12` with no candidate. The documented external key path was also absent. No production signing was attempted with a substitute pin.

| Disposable clone case | Observed result |
| --- | --- |
| dx wrapper returns 73 | check.sh returned 73 |
| smali assembler wrapper returns 74 | check.sh returned 74 |
| Change the V42 expected unlocked class at zero from -1 to 99 | V42 VALUES-FAIL 1, check.sh returned 1 |
| Remove V42 VALUES-OK from a passing log | Marker check returned 1 |
| Restore V42, build with the disposable signer and its temporary pin | BUILD-OK, root and out APKs and records matched |
| Direct Sign with the disposable signer and public pin | Exit 1, unexpected certificate, no signed file or record |
| Staging with valid fixture | Verified, then stopped at missing releases checkout with exit 2 |
| Wrong version, missing record, verified=false, wrong signer, exactly 90,000,000 bytes | Staging returned 1 for each |

The final regression run ended in `BUILD INTEGRITY OK` (exit 0). Its disposable build 54 was 73,771,469 bytes. The generated record contained APK SHA-256 `31f8fd74830e1de2b85db71dd861c6b3ad2dea7fdb131faee9e9b6e55406fce7` and DEX SHA-256 `e5dffc17f9b16a9cbc669da5ef6b223653da4c7de9a9ee2579abceb738eaa15e`. These identify that individual run. The test generates a new key each time and does not assume deterministic binaries.

Before each of the first three tests the harness puts real old APK bytes in both signed paths and the unsigned path, seeds both old DEX paths and a prior smali file and writes stale records. Each case asserts no BUILD-OK, no leftover run directory, no signed copy and no record. Legacy intermediate files in work are never inputs to the new conversion or assembly steps.

## Certificate evidence

From the game checkout with the releases checkout at `../releasebase`, these commands produced the same certificate SHA-256, `19f4639fe35f87c1f6a717a585330f796b9caeba51b066a923d958fcee6eb620`. The historical APK passed v1, v2 and v3 verification. The APK certificate is distinct from the content manifest signing key.

```bash
openssl x509 -in work/cert.pem -outform DER | sha256sum
java -cp tools/uber-apk-signer-1.3.0.jar com.android.apksigner.ApkSignerTool verify --verbose --print-certs ../releasebase/apk/space-corsair-mod-signed-v47.apk
```

## Review rerun

The two independent review paths each passed 26/26 programs, including the review's 25 and V17. The production build exercises a third path, rebuilding the mod DEX from source and then assembling and checking the combined DEX. Save this block as a temporary Bash script and run from the checkout root to repeat the first two paths.

```bash
set -euo pipefail
MOD=fr/testudo/spacecorsair/mod
RUN=$(mktemp -d)
trap 'rm -rf "$RUN"' EXIT
W=$RUN/work
mkdir -p "$W/modcls" "$W/dtest"
javac --release 8 -nowarn -cp work/game_v168.jar:tools/android-4.1.1.4.jar:work/stubcls -d "$W/modcls" src/java/"$MOD"/*.java
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o "$W/classes.dex"
java -cp "tools/d2j/*" com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$W/game.jar" "$W/classes.dex"
sha256sum "$W/classes.dex"
for pass in java smali; do
  rm -rf "$W/dtest"; mkdir "$W/dtest"
  TEST_CP="$W/game.jar:$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls"
  if [[ $pass == java ]]; then TEST_CP="$W/modcls:$TEST_CP"; fi
  sed -n '/^tests=(/,/^bash scripts\/check.sh --markers/p' build.sh >"$RUN/run.sh"
  if [[ $pass == java ]]; then
    ln -s "$PWD/tools" "$RUN/tools"
    ln -s "$PWD/work/modart" "$W/modart"
    ln -s "$PWD/work/packart_stages" "$W/packart_stages"
  fi
  source "$RUN/run.sh"
  echo "$pass PASS $(grep -c '^Running ' "$RUN/jvm.log")"
done
```

**Toolchain limitation** — This environment had OpenJDK 21 and its compiler and archiver modules, with no javac or jar launchers or Java 8 release symbols. Scratch launchers called `java -m jdk.compiler/com.sun.tools.javac.Main` and `java -m jdk.jartool/sun.tools.jar.Main`. The compiler launcher translated `--release 8` to `-source 8 -target 8`, as in the review. This checks bytecode targeting but cannot enforce the Java 8 API surface. No launcher changes are part of the commit. Rerun on a full JDK for that check.

### Other local checks

```bash
sed 's/for fork in 1 2 3/for fork in 1/' codex/tools/b2-08/run.sh | bash
(cd server/rendezvous && set -e && for t in test/*.mjs; do echo "$t"; node "$t"; done)
```

All four local rendezvous tests passed, including REGISTRY OK and 16,000 simulated scenarios with 224,003 requests. FrameParity passed 256 frame pairs and 64 radar scenarios. FrameBench completed one desktop JVM fork per mode. No handset performance conclusions follow from those timings.

Both temporary build-0 packs passed ModContent.validate for build 54. The wrecks and effects ZIP contained 258 files at 104,617,460 bytes and the stages ZIP contained 293 at 104,564,182 bytes. These stay outside the APK. Reproduce in a separate Bash process from the checkout root.

```bash
set -euo pipefail
D=$(mktemp -d)
trap 'rm -rf "$D"' EXIT
python3 -I tools/updates/pack_build.py work/packart "$D/wrecks-1.zip" --id wrecks-1 --build 0
python3 -I tools/updates/pack_build.py work/packart_stages "$D/stages-1.zip" --id stages-1 --build 0
cat >"$D/CheckPacks.java" <<'JAVA'
package fr.testudo.spacecorsair.mod;
public class CheckPacks {
    public static void main(String[] args) {
        for(String id:args){
            java.io.File f=new java.io.File(id+".zip");
            String bad=ModContent.validate(f,id,54,ModContent.API);
            if(bad!=null) throw new AssertionError(bad);
            System.out.println(id+" OK "+f.length());
        }
    }
}
JAVA
cp="$D:$PWD/work/game_v168.jar:$PWD/tools/android-4.1.1.4.jar:$PWD/work/stubcls"
javac --release 8 -nowarn -cp "$cp" -d "$D" src/java/fr/testudo/spacecorsair/mod/*.java "$D/CheckPacks.java"
(cd "$D" && java -Xverify:all -cp "$cp" fr.testudo.spacecorsair.mod.CheckPacks wrecks-1 stages-1)
```
