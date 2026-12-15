# v75b Crimson Throne wrecks from the new base (2026-12-15)

Follow-up to v75 (PR 45, new Crimson Throne base). The old wrecks still showed the old recoloured-Spartan design. Art only. No two-agent check (art, owner rule 2026-11-21).

Source: GPT `gpt-results/29-crimson-throne-wrecks/crimson_throne/wreck_crimson_throne_{v1,v2,v3,debris}.png` (branch `claude/project-thread-pshhji`, commit 44b71790), 1024 px, drawn from the v75 base.

| # | Change | Asked |
|---|---|---|
| 1 | `python3 -I scripts/wreck_pack.py crimson_throne 1024 <dir>`: v1 2 pieces, v2 4 pieces, v3 5 pieces, debris sheet. Writes `work/packart/modart/wreck_crimson_throne_v1..v3/_debris.webp` (lossless), `work/wreckdata.json`, `ModWreckData.java` (only the crimson_throne entry changes). | yes |

Wreck rule (owner 2026-12-01: no clean linear slices): v1 = bow-to-midship collapse with blown holes, stern block torn off; v3 = torn, irregular pieces. v2 breaks into four bow-to-stern bands. Its edges are ragged, with exposed frames, wires and blown holes, so they are not clean cuts, but the band stacking still reads as horizontal slices. That is the owner's call: keep v2, or drop it to v1 and v3.

Checks: `MODVER_NAME=v47-test bash scripts/check.sh 54` PASS. APK 73,344,821 bytes (wrecks are in the asset pack, not the APK). Release note: the next release must publish a new wrecks pack (the art-N/wrecks pack id must rise) or players keep the old Throne wrecks.
Needs in-game check: wreck break-up on the phone.
