# v49 release: final two-agent check (2026-12-16)

APK: space-corsair-mod-signed-v56.apk (staged as space-corsair-mod-signed-v49.apk), v49, versionCode 1056, source 87bbbee5,
sha256 c37e34a16ad051fff67ad39eece873c9ba136255001dbdc5eda3c31e4e9cb25d, 74,431,008 bytes.
Scope: everything in the release (4fc71707..87bbbee5: #89, #90, #91), the APK, stages-5, wrecks-56-1, patches v46/v47/v48 -> v49.
Agents: verifier and cross-check, Sonnet 5.5, low effort, read-only, one after the other.

## Verifier: PASS, no blockers
1. APK hash = .build record; size < 90,000,000; source_sha 87bbbee5; v49 / 1056; build log BUILD-OK with VX0 and VDoom run.
2. No `corsair_dev` key and no `*_stage<N>*` art in the APK.
3. stages-5.zip = pack.txt (build 0) + the 8 dev_prototype_stage* files, byte-identical to work/packart_stages/modart;
   wrecks-56-1.zip = build 56 + the 4 Crimson Throne atlases.
4. Each .scp applied to its old APK (independent SCP1 applier) reproduces the v49 APK byte for byte (v46, v47, v48).
5. X-0 code gated by ModX0.isDev; Leviathan/Throne lance geometry unchanged (noseY/beamHalfAt return the old values for
   non-DEV kinds); co-op PvP/proxy/ally targets keep the fixed damage; test switch needs a /data/local/tmp flag file.
Minor: stage-pack-absent path not run (diff gates stage art to the dev hull); lethal doomsday on uncapped enemies should be
felt in game (owner request #89).

## Cross-check: PASS, no blockers
1. ModTitan.doomHit (771-815): capitals/flagships, police titans, ModBoss bosses, titan class and Ennemis of class CAPITAL+ take
   the % cap path (CCEF halved; each slice capped so it never kills outright); only the rest reach lethal(). Player, LAN proxy
   and allies keep the old fixed damage; finish() only after a hit that landed and never on invincible targets. This settles
   the verifier's boss question.
2. DEV twin cannot be staged: dev-build.sh refuses an in-repo output dir; VerifyApk.java:79 rejects dev/private names;
   .gitignore covers space-corsair-mod-signed-v*.apk and records; hooks block DEV publishing.
3. Per-frame cost for normal players: ModX0.drawOver returns at once for non-dev hulls; over() returns after one hull lookup.
Minor (not changed for this release): `*.apk` in .gitignore as defence in depth; over() could return before reading the clock.

Result: PASS for release.
