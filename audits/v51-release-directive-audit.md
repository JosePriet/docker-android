# v51 release directive audit (2026-12-29)

APK: space-corsair-mod-signed-v51.apk (built as space-corsair-mod-signed-v59.apk), sha256
573c7cc1464683375b241732109e4e5082b09cb6961465ad4f6f36b0d7ee0dd7, 74,488,352 bytes, version v51, versionCode 1059,
source 0c48debc.
DEV twin (private, never published): /mnt/project-files/space-corsair/private/space-corsair-v51-build59-DEV-PRIVATE.apk,
sha256 647e668288e358882e19c1ce716ada5a2328706fbc042e6202e13415f5639563, 74,488,420 bytes, src 0c48debc, smali identical
to the public APK (DEV-BUILD-OK).

Auditor: Claude subagent, read-only. ChatGPT Astra was not reachable and did not audit this release.
Rules: the directives in the #103 to #110 records and `v51-release-changes.md`.

| Round | Source | Verdict | Findings | Disposition |
|---|---|---|---|---|
| 1 | 22576f36 (build 58) | PASS WITH FINDINGS | Should-fix: "at least 3 s between any two police titan skills" not met. Minor: Leviathan text; #109 also covers CCEF titans; a class comment says lockdown 6 s | First two fixed on the owner's card (02:52 UTC). CCEF noted in the #109 record. Comment left (players don't see it) |
| 2 | 0c48debc (build 59) | PASS WITH FINDINGS | Gap met (3,000 ms smallest), text true in EN and ES, nothing in the diff the owner did not approve. Minor: the 58 to 59 patch fits only the public build 58; the 3 s run from start to start, so a 5 s lockdown overlaps the next skill; both co-op phones need build 59; the comment | Told to the owner with the release |

Both rounds were static reviews with a timing model. Emulator evidence is in the two-agent check.
