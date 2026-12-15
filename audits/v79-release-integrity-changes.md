# v79 · P0-B · Release APK verification

Base `releases` at `f6b0a845e6ac1d2339e286adae63d9d225b70c2a`. This change leaves the version, player notes, historical APKs and update channel alone.

## Upload gate

- The workflow checks out the pinned verifier JAR from game commit `629936b5c160e0805b4479dac7cd3b175d21d332` and checks its SHA-256 before use. The release job runs `scripts/verify-release.sh` before the upload action. Missing files are fatal.
- Given `release/VERSION` equal to `v47`, the required inputs would be `apk/space-corsair-mod-signed-v47.apk` and its adjacent `.apk.build` record from P0-A. The gate copies the APK once, verifies that copy, tests the ZIP, then moves the same bytes to the upload name and generates SHA256SUMS. The action receives VERSION only after verification.
- `scripts/VerifyApk.java` and `scripts/release-cert.sha256` match the game verifier and pin byte for byte. The verifier requires valid Android v1 and v2 signatures and one expected certificate. It checks the signed manifest package, exact mod version label and numeric versionCode, rejects debug/test-only packages, checks the strict decimal size limit and compares every computed field with the record, including both APK and DEX SHA-256. The source SHA must be 40 lowercase hex digits. It is provenance metadata, not independent proof of source contents.
- Unknown asset paths and private, test or debug asset names fail. Six specific public v47 art and sound filenames containing “dev” remain allowed. A new asset directory or format needs review in both verifier copies. Filename checks cannot classify arbitrary data disguised as allowed art.

## Reproduce locally

From this branch, with the game checkout alongside it as `../buildfix`, run the following. No production key, release worktree writes, network or upload is used by the test.

```bash
bash -n scripts/verify-release.sh
bash -n scripts/test-release-integrity.sh
cmp scripts/VerifyApk.java ../buildfix/src/VerifyApk.java
cmp scripts/release-cert.sha256 ../buildfix/scripts/release-cert.sha256
bash scripts/test-release-integrity.sh ../buildfix/tools/uber-apk-signer-1.3.0.jar
```

All returned 0, ending in `RELEASE INTEGRITY OK`. Local Java was OpenJDK 21 with the compiler module invoked through a scratch javac launcher. The workflow YAML also parsed with PyYAML. The verification step precedes the upload and its two named inputs match the generated files.

| Input in the disposable test directory | Result |
| --- | --- |
| Public v47, 73,290,365 bytes, temporary record made from known values | Verified, byte comparison and `sha256sum -c SHA256SUMS` passed |
| Missing record or wrong APK digest, DEX digest, verified flag, versionCode or recorded size | All six exited 1 |
| VERSION, filename and record changed to v48 while the signed manifest still says v47 | Exit 1, version mismatch |
| Exactly 90,000,000 bytes | Exit 1 before signature checks |
| ZIP entry added after signing or unexpected certificate pin | Both exited 1 |
| Re-signed fixture with dummy `assets/corsair_dev.key` or `assets/modart/test_sprite.webp`, matching temporary pin and record | Both exited 1 on asset policy |

Each rejection left no upload copy, SHA256SUMS or exported VERSION. Public v47 APK SHA-256 was `cc7bb2bac4c1944bc5c9aae2df76c518246774a5d034fe451bc99af5be12d556`. Certificate SHA-256 was `19f4639fe35f87c1f6a717a585330f796b9caeba51b066a923d958fcee6eb620`.

An additional cross-branch check ran `bash scripts/verify-release.sh "$jar"` in a temporary copy with the P0-A disposable pin, the newly built v47-test APK renamed for its release label, its generated record and VERSION set to v47-test. The output matched the original APK byte for byte.

**Rollout** — Existing v47 predates build records. A manual re-run for it will fail on the missing record. The synthetic record is confined to the regression test. Stage the next release with the P0-A script before changing VERSION. Hosted Actions, production signing and publication were not run.
