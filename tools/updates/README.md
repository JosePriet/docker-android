# In-game updates: publishing (v45+)

The game checks `releases/download/channel-stable/manifest.txt` + `manifest.sig` once a day on Wi-Fi and on
"Check now" (flight menu, Updates). Everything it downloads is listed there with sha-256, and the list is signed with
`/mnt/project-files/space-corsair/keys/content-sign.pem` (ECDSA P-256; public half baked into ModUpdate.PUB).
Never commit the private key. Losing it means a new APK with a new public key.

Two kinds of update:
- Content pack (no reinstall): art, sound effects, Spanish text. Applied at the next game start.
- Game update (code): a `.scp` patch from each recent release to the new APK (v44 -> v45 build 52 was 6.5 MB of 91.7 MB),
  then one Install tap. Falls back to the full APK.

## Content pack
1. Put the changed files in a folder with the APK layout: `modart/<name>.webp`, `modsfx/<name>.ogg`, `lang/es.json`
   (only the new or changed keys). Lossless WebP only, as in work/modart.
2. `python3 -I tools/updates/pack_build.py DIR updates/channel-stable/content-52-1.zip --id content-52-1 --build 52 [--remove modart/old]`
   The build number must be the installed APK's (versionCode - 1000). Packs for a build chain in manifest order;
   a later pack wins. A new APK build starts a new chain (its APK already holds everything).
3. Add the pack to the spec (below), bump `seq`, sign, commit `updates/channel-stable/` to `releases`.
4. Also add the same files to the repo (work/modart, i18n, the constants and generated data) so the next APK carries them.

### More pack contents (build 53+, content updates phase 2)
- `music/<raw name>.ogg`: replaces a music track; the name is the stock `res/raw` entry (e.g. `music/loop_space1.ogg`; the 7 tracks MusicManager.initMusic loads).
- `lang/en.json`: English text fixes, `{"old English": "new English"}` (applies where the mod text goes through ModLang.tr).
- `data/tune.txt`: balance numbers, `key=value` lines (`#` comments). Keys are `ModTune.KEYS`; each has a min/max at its
  read site (values outside are clamped, unknown keys refused by pack_build.py and ignored by the game). Examples:
  `capital.dmg_mult=3.0` (flagship/titan shot x), `police.dmg_bonus=1.25`, `police.hull_bonus=1.25`,
  `police_titan.stat_mult=1.2`, `police_titan.over_pass=0.3`, `aegis.drones_min=2`, `aegis.drones_max=5`, `aegis.respawn_s=10`,
  `hold.police_lo=0.4` / `hold.police_hi=0.65` / `hold.flag_lo=0.5` / `hold.flag_hi=0.8` (fractions of gun range),
  `events.first_s=90`, `events.gap_min_s=240`, `events.gap_max_s=360`, `events.distress_pay=6000`, `events.bounty_pay=12000`,
  `chain.window_s=6`, `chain.step=0.1`, `chain.cap=1.5`, `ccef.speed=1.35`, `ccef.dmg_taken=0.5`, `ccef.player_dmg=1.15`,
  `ccef.warp_in_s=20`, `ccef.survive_s=120`, `ccef.warp_mult=1.5`, `ccef.reward_credits=10000000`,
  `kretari.regen_pct=0.008` (Brood-Mother regen per s, fraction of max hull; 0..0.05), `kretari.max_stacks=4` (1..8),
  `kretari.stack_s=3` (0.5..10), `kretari.stack_cut=0.25` (regen cut per scorch stack; 0..1).
  v62 elite police / CCEF: `police.size_frigate=1.15` (0.5-2), `police.size_destroyer=1.1` (0.5-2), `ccef.size_small=1.35` (0.5-2.5),
  `police.tether_slow=0.7` (0.1-1), `police.tether_s=2.5` (0.5-10), `police.tether_cd_s=15` (3-120), `ccef.dash_mult=2` (1-4),
  `ccef.dash_s=0.6` (0.1-3), `ccef.dash_cd_s=10` (2-120).
  v64 Resolute emitters: `resolute.dr=0.15` (0-0.9), `resolute.trig_hull=0.05` (0.001-1), `resolute.trig_shield=0.2` (0.001-1),
  `resolute.window_s=3` (0.5-10), `resolute.soak_s=8` (1-30), `resolute.fire_s=5` (1-30), `resolute.cd_s=20` (1-300),
  `resolute.police_cd_s=40` (1-300), `resolute.big_cut=0.5` (0-1), `resolute.police_dr=0.7` (0-1), `resolute.police_cap=0.4` (0-5),
  Reaver blood drain: `reaver.combat_s=3.5` (0.5..20), `reaver.ramp_s=10` (0.5..120), `reaver.drain_lo=0.02` / `reaver.drain_hi=0.04`
  (hull per s; 0..0.2), `reaver.bonus_lo=0.05` / `reaver.bonus_hi=0.25` (0..2), `reaver.floor=0.35` (0..1), `reaver.heal_cap=0.05`
  (heal per s, fraction of max hull; 0..1), `reaver.enemy_mult=0.33` (enemy lifesteal, heal cap, bonus; 0..1),
  `reaver.steal_s1=0.15` .. `reaver.steal_s5=0.35` (0..1).
  v65 Spartan drone boats: `drones.mantis_s3=0.4` / `drones.mantis_s4=0.55` / `drones.mantis_s5=0.45` (share of one turret's
  damage per feather; 0-5), `drones.mantis_hull=0.09` (per feather, share of the ship's hull; 0.001-1), `drones.mantis_repair_s=6`
  (0.5-60), `drones.verdant_range=2500` (200-10000), `drones.verdant_radius=500` (50-3000), `drones.verdant_push=700` (0-5000),
  `drones.verdant_dps_s=4` (seconds of gun damage per blast; 0-60), `drones.verdant_big_pct=0.015` (0-1), `drones.verdant_hull=0.15`
  (0.001-1), `drones.verdant_regrow_s=11` / `drones.verdant_down_s=7` (0.5-120), `drones.verdant_s1=0.4` .. `drones.verdant_s5=1`
  (0-5), `drones.refit_hull=0.5` (0-5) / `drones.refit_time=0.15` (0-0.9) at refit level 10, `drones.memory_s=5` (0.5-60),
  `drones.sub_hit=0.34` (Sanctum / Ironclad sub-turret hit, share of a drone's hull; 0.01-1).
  v68 Ironclad armour: `ironclad.armour=1.5` (player armour, share of hull; 0..5), `ironclad.enemy_armour=0.75` (0..5),
  `ironclad.split=0.75` (share of a hit on armour; 0..1), `ironclad.speed=0.35` (speed at no armour; 0..2),
  `ironclad.gun_share=0.05` (sub-turret share of owner DPS; 0..1), `ironclad.drone_hit=0.34` (0..1), `ironclad.brood_cut=0.75` (0..1),
  `ironclad.range=900` (100..5000), `ironclad.missile_s=1.5` / `ironclad.gun_s=1` (0.1..30), `ironclad.repair_s=10000` /
  `ironclad.repair_m=20000` / `ironclad.repair_l=30000` (repair base by class; 0..1000000), `ironclad.repair_cap=30000`.
  v66 Helion cloak: `helion.arm_s=1.5` (0-30), `helion.search_s=4` (0-60), `helion.refill_s=3` (0-60), `helion.cloak_s=8` /
  `helion.visible_s=6` (0.5-120), `helion.spot=500` (0-5000), `helion.big_dr=0.1` (0-0.9), `helion.own_alpha=0.35` (0.05-1),
  `helion.partner_alpha=0.5` (0-1), `helion.speed_s1=0.05` .. `_s5=0.25` (0-2), `helion.flight_s1=0.1` .. `_s5=0.3` (0-5),
  `helion.dmg_s1=0.2` .. `_s5=0.35` (0-5).
  v67 Kre'tari dimension shift: `dimension.fill_s=40` (1..600), `dimension.hit_add=0.01` (0..1), `dimension.dur_s=15` (1..120),
  `dimension.cut_pct=0.05` (0.005..1), `dimension.cut_s=1` (0..60), `dimension.combat_s=3.5` (0.5..20), `dimension.speed=0.35` (0..3),
  `dimension.shield_regen=0.75` (0..5), `dimension.dmg=0.3` (0..3), `dimension.taken=0.35` (0..0.95), `dimension.brood_at=0.5` (0..1),
  `dimension.brood_regen=0.5` (0..1).
- `data/text.json`: mission, lore, faction and reputation tables, `{"ModFactionData.COMMANDER_LINE.2": "...", "ModV30Data.BOSS_EN.1.0": "..."}`.
  One element of an existing array per key (index from 0, same type as the element; numbers as strings). Allowed classes:
  ModFactionData, ModV30Data, ModRepData; KEYS, SITE_SECTOR, SITE_HULLS, SECRET_SHIP and SECRET_WEAPON are locked.
  Text is changeable only where the built-in value has a space (titles, briefings, lore): single words are lookup keys.
  Numbers only in plain number arrays (e.g. ModV30Data.SITE_COUNTS), never inside mission/contract rows. Arrays never grow.
  The game logs and skips a refused entry; pack_build.py only checks the key shape.

- `loading/sequence.json` (v50, build-specific pack): loading-screen slides for the boot and preload pages
  (codex/onboarding/LOADING-SLIDES.md). Template: `codex/onboarding/loading/sequence.json` (26 slides: 11 scenes from the
  covers, 10 ship renders from the covers' `_angle1` files, 5 tips). Art paths may point to `covers/<name>.webp` (shared
  with covers/index.json, no second copy) or `loading/<name>.webp` (new slide art, lossless WebP). Rows the game refuses
  are skipped one by one (bad id, unknown type/faction, missing file or language, seconds outside 3-15, `owned`/`stage5`
  without `ship`). No valid row = the built-in boot art. Ship the file in the same pack as the art it names.

### Storage on the phone
At each start the game deletes: the rebuilt game update (`apk/`, about 90 MB) once that build runs or after 7 days;
packs made for another game build (after a game update) and the chains that used them; unfinished downloads older than
7 days. Packs neither the active nor the previous chain uses are deleted when a new chain is set. Built-in sound
effects are read straight from the APK (no copy in the cache).

## Asset pack (build 0: every game build)
Owner rule 2026-11-30 / 12-01: the APK stays at or under 90 MB, and visual art the game does not need in the APK is
downloaded instead. build.sh fails above 90,000,000 bytes and warns above 85,000,000.
Two asset packs, one folder each (neither ships in the APK; step 4 above does not apply to them):
- `work/packart/modart/`: hand-drawn wrecks (scripts/wreck_pack.py) and the v59 effect art (shots, impacts, rings,
  boom/debris sheets, nebula layers). Pack id `art-N` (about 6 MB now, about 40 MB with all wrecks).
- `work/packart_stages/modart/`: every refit-stage image (`*_stage<N>*`, 250 files, 69 MB on 2026-12-08). Pack id `stages-N`.
  build.sh refuses a `*_stage<N>*` file in work/modart, so new stage art from GPT goes here.
- What stays in the APK: base (form I) hulls and their glow masks, flagships, stations, turrets, icons, UI and the
  stock-replacement effects, so the game is complete offline before anything is downloaded.
- `python3 -I tools/updates/pack_build.py work/packart updates/channel-stable/art-1.zip --id art-1 --build 0`
- `python3 -I tools/updates/pack_build.py work/packart_stages updates/channel-stable/stages-1.zip --id stages-1 --build 0`
- Publish both packs in the channel update that goes out with the first release built from this rule; a release
  without them shows every ship at form I and the stock-quality effects until the packs are on the channel.
- Fallbacks without the packs: stage art -> the base hull (ModV35.stageArt/playerArt/skin, Hornet/Monolith/Mantis/
  Verdant/Leviathan stage-5 parts and effects skip); police art generated from the base hull instead of stage 5
  (ModArt.genFile keeps the two cache copies apart); effect art -> stock effects; wrecks -> the generic break-up.
- Multiplayer: the join check hashes the pack chain, so both players need the same packs.
- Spec entry as above with `"build": 0`. Phones on any build put it in their chain and keep it across game updates
  (no re-download). It may only ADD modart/ files the APK does not ship, and never removes anything (pack_build.py and
  ModContent.validate refuse otherwise). A newer set = a new id (wrecks-2) and the old id in `revoked`.
- The game must work without it (the code falls back to built-in art).
- After a game update, ModContent.prune deletes the old-build content packs and clears the chains that used them, but
  keeps asset packs (build 0) and their place in the chain, so downloaded art stays on without a visit to Updates.

## Game update
1. Build and release the APK as usual (scripts/release.sh, release/VERSION).
2. For each of the last three released APKs: `python3 -I tools/updates/scp_make.py OLD.apk NEW.apk updates/channel-stable/patch-<old>-<new>.scp`
   (OLD = the exact released file; download it from its release).
3. Spec `apk` = the new release (url = its releases/download link), `patches` = those files. Bump `seq`, sign, commit.

## Spec and signing
`updates/spec-stable.json` on `releases`:
```json
{"seq": 1,
 "apk": {"version": "v45", "build": 52, "path": "apk/space-corsair-mod-signed-v45.apk",
         "url": "https://github.com/JosePriet/docker-android/releases/download/v45/space-corsair-mod.apk"},
 "patches": [{"path": "updates/channel-stable/patch-v44-v45.scp", "url": "https://github.com/JosePriet/docker-android/releases/download/channel-stable/patch-v44-v45.scp"}],
 "packs": [{"path": "updates/channel-stable/content-52-1.zip", "url": "https://github.com/JosePriet/docker-android/releases/download/channel-stable/content-52-1.zip",
            "id": "content-52-1", "build": 52, "en": "New Hornet art", "es": "Nuevo arte del Hornet"}],
 "revoked": []}
```
`python3 -I tools/updates/manifest_sign.py updates/spec-stable.json /mnt/project-files/space-corsair/keys/content-sign.pem updates/channel-stable`
writes and self-checks manifest.txt + manifest.sig. `seq` must rise every publish (phones ignore an older list).
Install `tools/updates/channel-workflow.yml` as `.github/workflows/channel.yml`
and `tools/updates/channel_publish.py` as `scripts/channel_publish.py` together
on `releases`. Keep payload names immutable. The publisher verifies the signed
list and remote APK, uploads missing payloads, reads each back and compares
size and SHA-256. It then switches the signature followed by the manifest.
A reader between those two writes rejects the mismatched pair. Retry the same
job to complete an interrupted switch. Test offline with
`python3 -I scripts/test-channel-order.py`.

## Rollback
- Bad pack: add its id to `revoked`, bump seq, sign, publish: phones drop it at the next check.
- On the phone: Updates > "Undo last update" or "Use built-in content only". A pack chain that dies before 45 s three
  starts in a row is turned off by itself.
- A bad APK cannot be downgraded (Android refuses a lower versionCode): ship a new build number.

## Multiplayer
The join check hashes the APK plus the active pack chain, so both players need the same APK and the same packs.

## Hull layer check (review p2-assets, 2026-12-15)
`pack_build.py` refuses any pack with `modart/` while `scripts/hull_assets.py` fails: every hull image's glow masks,
ModFxData hotspots, ModParts rows, wreck record/atlas files and stage forms are tied to it in
`records/hull-assets.lock.json`. After a deliberate redraw, regenerate the layers (or look and accept), then
`python3 -I scripts/hull_assets.py --write` and commit the lock with the art. Self-test: `bash scripts/test-hull-assets.sh`.

### Revisioned wrecks after v47

Keep existing v47 channel entries for legacy clients, including wrecks-54-1.
Append a fresh common pack with tagged names and a build-specific Crimson Throne
overlay. Substitute the actual target build and unique IDs for this local example.

```sh
python3 -I scripts/wreck_revisions.py
python3 -I tools/updates/pack_build.py work/packart out/art-N.zip --id art-N --build 0
python3 -I tools/updates/pack_build.py work/packart out/wrecks-60-1.zip --id wrecks-60-1 --build 60 --wreck-overlay
```

The common archive includes the current Albatros and Monolith layouts. The
overlay carries only the three Throne variants and debris. The APK asks for
exact names derived from the layout and encoded WebP. Missing names use generic
breakup. Never rename a tagged file to the bare legacy name. After a deliberate
redraw run wreck_pack.py on the matching source, inspect the generated table
and refresh the hull lock. Run scripts/test-wreck-packs.sh before publishing.
