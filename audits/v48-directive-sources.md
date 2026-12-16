# v48 directive sources (owner rules the v48 release is audited against)

Compiled 2026-12-16 from the project's working notes for the v48 directive audit. Rules only. CLAUDE.md, AGENTS.md,
docs/RELEASES.md and audits/*-directive-audit.md hold the rest.

## Process rules
- Scope: do exactly what TASK.md / the owner asked; no unrequested balance retunes, features, silent unrelated fixes or
  substituted techniques. Every change is listed in audits/<ver>-changes.md tagged asked / not asked / fix.
- Two-agent check (one verifier, one cross-check) only for big code changes, the final pre-release check of everything in
  the release, and any change to Claude tooling or workflow. Skipped for art, docs, proposals, packaging, small fixes.
- Directive audit once per release, covering everything in it. Release audits name the APK SHA-256.
- Model by task: Opus for coding; Sonnet for docs, audits, prompts, packaging, subagent verification; Haiku for lookups.
- ChatGPT/Gemini do art, lore, long text; Claude does code, integration, builds, tests, releases. Simple EN->ES strings
  are translated by the Claude thread that owns them. New player-facing text needs EN and ES.
- Free tools only (no paid APIs). ChatGPT: never Add credits / Upgrade / Reset usage; Downloads folder read/copy only.
- Merges only after the owner's OK (owner taps the merge card). Publishing needs the owner's word.
- FEATURE FREEZE (2026-12-02): after the in-flight work (8 ability features, wrecks, redos), visuals only; no new features
  until the owner has tested at least one week. Exceptions: the 6 held-back hulls (2026-12-08); Ironclad vent animation
  unfrozen 2026-12-14; owner-approved Astra game-review fixes (2026-12-15, all 20 cards "Start").
- Backburner idea, do NOT build: shield destroys/redirects non-physical shots.

## Build and release rules
- APK under 90,000,000 bytes; art not needed in the APK ships as downloadable asset packs; code falls back when a pack
  image is missing. Each pack archive below 100 MiB; packs may only add files (changed files need a new pack id).
- Lossless WebP only; GPT 1254 px art downscaled once to 1024 (LANCZOS); never lossy, never further downscaled.
- Release = bump release/VERSION on `releases`; update-channel seq must rise. Next wrecks pack must re-ship the seven
  wrecks-54-1 files; Throne wreck work (PRs #46/#63/#71) and stages per #62 go out with this release.
- Keep version numbers low; emulator run last, right before release. Release signer pinned (scripts/release-cert.sha256).
- Approval file apk/space-corsair-mod-signed-<ver>.apk.build.approval: version, version_code, source_sha, apk_sha256,
  emulator=PASS, cross_review=PASS, directive_audit=PASS, owner=PASS.
- Test mode is an owner-requested hidden feature of the public APK (v40, 2026-11-03: 10 taps on the "Cheater"
  achievement, separate profile; owner phone-tested it). Test-only tools (perf recorder, flag files under
  /data/local/tmp) must stay unreachable on a normal phone outside test mode. The DEV build is never released.

## Game design rules (from owner decisions)
- Fancy effects only on battleship / titan / capital; s4 effects are a fainter s5; smaller classes get less death effect.
- Turrets: extra slot at s4 and s5. Base ship = form I; only s2-s5 stage art. Ironclad sub-turret mounts = 45% of a slot.
- Wrecks: no clean linear slices; collapsed-in, blown holes, torn but attached sections. Battleship gets v1-v3 + debris.
- Reaver palette: rust/brick at s1-s2 deepening to Secret Reaver s5 deep blood red by s5 on every Reaver ship.
- Doomsday caps (% target HP, titans / bosses-capitals-flagships): alien titan 15/20, Spartan titan 10/15, other titans
  7/10; others 100k dmg/s. Titan/flagship damage 3x. Police use the sector owner's guns, exempt from weapon-fit
  bonuses/penalties, escalate one class per wave up to titan. CCEF sweeps in sectors level 20+.
- Phoenix Lance: Legendary, Spartan HQ, s5 only; mounted = single turret.
- Monolith: old s5 is now s4 (wings/aura at s4); new mechanical-phoenix s5 with burn aura.
- Comet faces down (nose = image bottom); nose = sensor/beacon spire.
- Visual defaults kept: MP slow-frame window shows without pause; big-death flash dimmed.
- Lore: Varn = corporate harvester cartel; Frontier (Warden) = player-driven bounty-hunter faction, secondary police.

## Art decisions for v48 (owner 2026-12-16)
- Ship the Dec 14 GPT batch: Comet s2-s5 (round 6 + final top cleanup), Mantis/Verdant s5 GPT wing splits (right wing =
  mirror), Foundry Sentinel stripped base + s1-s5, Phoenix Lance icon. Monolith s4 split not used (drawn on the old
  white s4, not the gold s4 in the game).
