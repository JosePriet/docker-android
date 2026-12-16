# DEV build every release: process change (2026-12-16)

Owner: every release also gets a private DEV build, owner-only, delivered to the phone, never published; part of the release progress.

Changes:
- `scripts/dev-build.sh <vNN> <build> [public.apk]`: builds from the current clean checkout with `DEV_KEY_FILE` (dev key), checks `assets/corsair_dev.key` present, size < 90 MB, release signer pin (via build.sh Sign), baksmali diff against the public APK (dx is not byte-reproducible: three builds of 772a5a38 gave three different classes.dex hashes, identical smali), refuses PRIVATE_DIR inside the repo, never runs git add.
- CLAUDE.md Commands and docs/RELEASES.md: DEV twin is a mandatory release step; SHA-256 goes in the directive audit; delivery by file attachment in the release thread.
- No build, hook, workflow or game code changed.

Evidence: v48 build 55 from 772a5a38 (public v48 source c369913d plus audits): signer 19f4639f..., 74,418,788 bytes, smali identical to the public v48 APK, DEV SHA-256 `1fe410df4df7cf6356e48818d3d4149d7f315c42f878d979bceb88cb0efbdd0a`.
Not done: ChatGPT route (not needed, see PR).

## Two-agent check (verifier + cross-check, 2026-12-16)
Findings fixed: build.sh clobbers out/ and root copies (apk + .build) of the same build number, so the script now backs them up and restores them, and works on a private copy of the public APK (public APK argument now required); SIGPIPE false negatives from `unzip -l | grep -q` replaced by `unzip -Z1` into a variable; clean check now covers work/smali and es_full.json, which are restored after the run. Cross-check: hooks do not block `bash scripts/dev-build.sh ...`; release.sh already denies DEV/private paths; .gitignore covers out/ and *.apk. Retest at 772a5a38 with the public APK placed at out/: public APK and sentinel .build intact, smali identical, DEV-BUILD-OK. Note: classes.dex hashes differ between builds of the same source, so each DEV twin has its own SHA-256 (the attached v48 twin is 1fe410df...).
