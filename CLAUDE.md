# Space Corsair mod: working rules

Mechanical rules are enforced by hooks (`.claude/hooks/sc_hooks.py`; active in every project thread via `/mnt/project-files/claude-hooks/`): no binaries or whole reads of files >256 KB, build output and long diffs trimmed to a log, keys never in git, every publish path (release.sh, any push to `releases` that changes release/VERSION) needs `audits/<ver>-*changes.md`, `<ver>-*two-agent-check.md` and `<ver>-*directive-audit.md` naming the APK's SHA-256 (no bypass; `-test` versions exempt), `gh release`/API/MCP writes to releases blocked, smali patches never re-run, lossless WebP only, publishing / wrangler deploy need the owner's word, DEV APK never released, `releases` pushes need release/VERSION + update-channel seq bumps, subagents must name a model, no deletes in the owner's Downloads, inline sed -i/python file rewrites blocked (use Edit), two-agent reminder on big code changes, long-thread alert (90 active minutes or 3 MB; logged to `/mnt/project-files/claude-hooks/alerts/long-threads.md`). Tests: `python3 .claude/hooks/test_sc_hooks.py`. A blocked call says why; `SC_HOOK_OK=1 <cmd>` passes the soft ones when the exception is legitimate.

## Project
Android game mod (Space Corsair 1.5.1). Java mod code is compiled, dexed and merged into the patched game smali, then the APK is rebuilt and signed.
- `src/java/fr/testudo/spacecorsair/mod/*.java`: mod code (Java 8, against `work/game_v168.jar`).
- `src/patch/hooks*.py`: smali patches, already applied to `work/smali` (logged in `work/HOOKS_APPLIED.txt`). A new patch = a new script, run once, logged.
- `work/modart/`: shipped art, lossless WebP only (`scripts/losslessify.py`). Never downscale or lossily compress art.
- APK under 90,000,000 bytes (owner 2026-12-01; build.sh and release.sh fail at or above it). Visual art the game does not need in the APK is a downloaded asset pack: refit stages in `work/packart_stages/modart/`, wrecks and extra effects in `work/packart/modart/` (tools/updates/README.md "Asset pack"). Code must fall back when a pack image is missing.
- `i18n/`: Spanish (`i18n/lang/build_es_json.py` rebuilds `es_full.json`). New player-facing text needs EN and ES.
- `incoming/`: ChatGPT art and data not yet integrated. `emulator-tests/`: CI test flow (branch `emulator-tests`).
- Signing key `work/key.p12` (not in git; owner keeps no copy; copy at `/mnt/project-files/space-corsair/keys/key.p12`; password `android`).
- `server/rendezvous/`: internet lobby (Cloudflare Worker + Durable Object, live at sc-rendezvous.spacecs-coop.workers.dev; owner page /admin uses keys/admin.key; `python3 scripts/sc_reports.py` downloads CSVs). Tests: `node test/registry.test.mjs` (REGISTRY OK). Credentials only in `/mnt/project-files/space-corsair/keys/`.
- `work/smali/fr/testudo/spacecorsair/mod/`: built mod smali, committed with each build (build.sh refreshes it, and `i18n/lang/es_full.json`, only after a fully verified build).
- Release signer pin: `scripts/release-cert.sha256` (v47 certificate). `src/Sign.java` and `src/VerifyApk.java` reject any other signer, a failed verification, a wrong version or an APK at or over the size limit; each signed APK gets a `<apk>.build` record (source SHA, DEX and APK SHA-256, size, signer).

## Branches and versions (updated 2026-12-15)
- `sc-mod-workspace`: work branch; every update branches from it and merges back after the owner's OK. Last release and what is merged since: `docs/RELEASES.md`.
- Two builds: public, and private DEV (`DEV_KEY_FILE=<key> bash build.sh`; key /mnt/project-files/space-corsair/keys/dev.key). The DEV APK can never be staged.
- `releases`: GitHub Release workflow (`.github/workflows/release.yml`), publishes on a release/VERSION change. Links: releases/download/<ver>/space-corsair-mod.apk.
- Use the workspace workflows for REL7 and NetCloud. `emulator-tests` holds legacy scenarios and `emulator-results` holds evidence. A historical branch run cannot certify the candidate.
- `claude/project-thread-qs9twg`: titan damage-test harness; not merged by design (test code only).
- `master`: unused, 52 commits apart from `sc-mod-workspace`; nothing deleted (owner 2026-11-17).

## Commands
- Build + checks: `MODVER_NAME=v48 bash scripts/check.sh 55` (build number, shown name). Runs `build.sh` in a fresh `out/.candidate.*` dir (javac, dex, smali, JVM `-Xverify:all` tests V17 V30 V34 V35 V37W V42 V44S V49 ..., economy pace check, Spanish locale, version stamp, signing, signer pin); any failed step exits nonzero and leaves no APK; prints PASS/FAIL; log `out/build-v<version>.log`; exit code preserved. About 35 s. Regression test of the build itself: `bash scripts/test-build-integrity.sh`.
- Emulator checks require the actual APK version, exit status and scenario markers. REL7 checks the v46 to v47 upgrade. See `docs/RELEASES.md` for outstanding checks.
- Release: `scripts/release.sh v<version> <apk> "<notes>"` (needs a worktree of `releases`; the APK must be built with `MODVER_NAME=v<version>` and keep its `.build` record) stages the APK and record, then bump `release/VERSION`; the release workflow re-verifies both before upload. Before it: final two-agent check (`audits/<ver>-*two-agent-check.md`) and the directive audit done on that exact APK, with its `sha256sum` in `audits/<ver>-*directive-audit.md`; the hooks refuse both steps otherwise.
- DEV twin (owner 2026-12-16, EVERY release): after the public APK is built, from the same release source commit run `bash scripts/dev-build.sh v<version> <build> <public.apk>` (dev key, release signer pin, size < 90 MB, `assets/corsair_dev.key` present, smali identical to the public APK; dx output is not byte-reproducible so classes.dex is not compared). Output goes to `/mnt/project-files/space-corsair/private/`, never into git, a release, the update channel or the owner's PC. Put its SHA-256 in the release's directive audit. Deliver it to the owner's phone as a file attached in the release thread (owner uses the phone only). It is a mandatory line in the release progress checklist.

## Working rules
- Start with the relevant files; grep before reading; widen only when needed or asked.
- Reuse existing scripts and patterns; no new frameworks. Stay in scope. Plan briefly with the owner for complex or uncertain work; make small clear fixes directly.
- Run the relevant checks, fix failures, report actual results; full logs stay in `out/`. If two fixes fail, reassess the cause first.
- Two-agent check (one subagent verifies, a second cross-checks) only for big code changes and the final pre-release check of everything in the release. Skip it for art, docs, proposals, packaging and small fixes (owner 2026-11-21).
- Directive audit once per release, covering everything in it (not per patch); the release's changes file lists everything in it (owner 2026-11-21).
- Models (owner 2026-11-21): Opus 5.5 for coding; Sonnet 5.5 for docs, audits, prompts, packaging and subagent verification; Haiku 5.5 for lookups and simple searches. Pass `model` to subagents accordingly. A hook cannot pick a thread's model; the coordinator sets it at thread start.
- Don't keep threads alive long on simple tasks; tell the owner when one runs long (audit threads excepted).
- Subagents: at most one at a time beside the main agent, distinct substantial work, narrow scope, concise result, low effort.
- Replies: concise (changes, checks, remaining issues), end with a check list.
- ChatGPT does art, lore, translations and long text; Claude does code, integration, builds, tests, releases.
- Before ending an unfinished session: update `HANDOFF.md`. Current task: `TASK.md`.
- Owner requests should follow: "Update TASK.md for this change: [...]. Include these acceptance criteria: [...]. Implement it, run the relevant checks, and report the result." Remind the owner when a request lacks it.
- Global Assault and Corsair Nova are on the back burner unless asked.

## Usage budget
- One session per update: start fresh from `HANDOFF.md` + `TASK.md`; never continue a long session (every turn re-sends the whole context).
- No recurring routines or self check-ins; GitHub Actions runs are fine (they do not use Claude usage).

## Needs in-game testing (cannot be proven by the build)
Visuals, balance, AI behaviour (bosses, flagship skills), wreck physics, loot feel, Spanish text fitting the screen. Emulator run, then the owner's phone.

## External tools and forks (checked 2026-10-20; clones in /home/user)
- Pinned in `tools/` (upgrade only for a concrete bug): smali/baksmali 2.5.2 (fork 3.0.10), dex2jar 2.4.6, uber-apk-signer 1.3.0.
- jadx: read-only decompile (`jadx -d <out> <apk>`), never rebuild from it.
- Apktool: fallback only for manifest/resource edits `src/rebuild.py` / `es/arsc.py` cannot do.
- AssetRipper, Il2CppDumper: Unity tools for Global Assault (on hold); Space Corsair has no Unity or native code.
- `/home/user/josepriet`: eve-ships/eve-stls are EVE Online (CCP) models, reference only, never ship. spaceship-2d (public domain) and gamedev-free-resources are usable references; art stays ChatGPT's job.
- Android emulator QA plugin needs a local adb/emulator (not here); emulator tests run in GitHub Actions.
- Internet play check (two emulators, two runners): branch `claude/project-thread-9bas6i`, `.github/workflows/netgame.yml` + `tests/netgame/run.sh` (host/guest and hostr/guestr = relay only). APK at tests/netgame/sc.apk, push; results in tests/netgame/results/runN/.
- In-game update channel: releases branch `updates/spec-stable.json` -> `tools/updates/manifest_sign.py` -> updates/channel-stable/ (seq must rise; apk = the new release).
