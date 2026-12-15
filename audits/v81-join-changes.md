# v81 co-op join mismatch text (review card p3-join)

Owner triage 2026-12-15, Astra game review: "co-op join error should say which packs differ".

## Change
- Host (`ModLan.hello`): after the FILES refusal byte it now also writes its content chain key (`ModContent.chainKey`, "id:sha16,..."; "" = built-in or safe mode).
- Guest (`join`, `joinNet`, `tryRejoin`): on FILES it reads that key with a bounded read (400 chars, 3 s timeout). An older host that sends nothing, or a malformed key, gives null and the old text.
- `ModLan.filesText(host, mine)`:
  - same key on both phones: "Same version and the same content updates, but the APK files differ..."
  - same newest pack name, different files: "...content update files differ (both show X). Reinstall updates..."
  - otherwise: "...content updates differ. Host: X. You: Y. Both phones need the same updates (menu, Updates)."
  - either side unreadable / older host: unchanged old text.
- Pack names pass through `clean()` and are capped at 40 chars.

## Compatibility
- VERSION is checked before FILES, so both phones already run the same mod version when FILES is sent; mixed old/new only happens across APK rebuilds of the same version.
- Older guest + new host: the guest reads one byte and closes; the extra string is never read.
- New guest + older host: the host closes after the byte; the guest's read hits EOF and falls back.

## Strings
- `i18n/gpt/v81_join_es.json` (4 keys, Claude ES), loaded by `build_es_json.py`; `es_full.json` regenerated.

## Checks
- `bash scripts/check.sh 60`: PASS.
- V49: 10 new cases (loopback FILES with key, older host, pure text cases, name cleaning). Existing host-side FILES case still passes.
