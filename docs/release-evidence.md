# Release evidence

For the next release, copy the reviewed `src/VerifyApk.java` to
`scripts/VerifyApk.java` on the releases branch before staging. Its existing
`scripts/verify-release.sh` compiles this file and passes the original record
path. The staging script checks that both verifier sources match.

Keep the build record. Beside it create `<apk>.build.approval` as a Java
properties file. Copy the exact `version`, `version_code`, `source_sha` and
`apk_sha256` lines from the build record. For each completed check, add the
corresponding key with a value of `PASS`, a space and the actual reference.

| Key | Reference |
|---|---|
| emulator | Run or artifact for that APK |
| cross_review | Final two-agent check |
| directive_audit | Release directive audit |
| owner | Owner approval record |

Use public-safe references and omit private correspondence. Each reference
is an attestation. Reviewers must verify its contents. The gate checks presence,
outcome and binding to the same candidate. It cannot authenticate people.
A new build needs matching evidence. Signing creates no approval. Staging
copies the evidence alongside the APK and record. Only the publication
workflow publishes the release after the separate VERSION step.
