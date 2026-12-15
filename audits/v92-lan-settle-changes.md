# LAN loot maintenance

The first commit replays #73 (`189cc585`) on `ead3528b` without a merge.
Review the second commit for the maintenance change. It retains the ModLan
entry points, session guards, lock, sector check, queue limits and counters.
ModLanLoot owns the payload encoder, enemy factory cache, guest roll and
weak ownership map. The stock roll still precedes the mod roll. Only a
completed roll advances killsIn. No prices, drop tables or wire fields changed.

ModFault now handles loot fallbacks, guest label drawing and the LAN gameplay
paths that previously printed raw exceptions. The fallback decisions remain
in place. Normal timeouts, rethrows and dismissed Android dialogs remain
outside gameplay reporting.

## Local checks

- `bash scripts/check.sh 60` passed 27 programs, PACE-OK and v1/v2 checks
  with a disposable key. The certificate pin was restored and the key removed.
- `bash scripts/test-jvm-paths.sh baseline` passed 27/27. The same command
  without baseline passed 27/27 for Java and 27/27 for reassembled smali.
- Assembled each commit's work/smali with smali API 15 and converted the
  DEX with tools/d2j. Used the extra suite classpath in
  `audits/v89-split-changes.md` and added `tests/net/LootParity.java`.
  Both runs of WireParity printed
  `8d4fe03dbe9716aee3bdac46ee3f066df9b60248e883870f46ba3680fcb74511`.
  BatchSession, BatchHooks and BatchLoot printed 123, 55 and 513 cases.
  Each pair of outputs compared byte for byte with cmp.
- LootParity printed LOOT PARITY OK on both builds. It checks the five
  excluded host cases, one MSG_KILL with all payload fields, solo suppression
  and guest pickup ownership through the session hooks.
- `bash tests/net/test-log-limit.sh "$cp"` printed TRACE OK on both builds
  for 3,200 attempts and the ten-second boundary.

Local OpenJDK 21 lacks ct.sym and the javac and jar launchers. Temporary
launchers ran the JDK modules with source and target 8. This does not check
the Java 8 API surface. Two unrelated FloatBuffer descriptor changes in
ModFx and ModFx$Sprite were excluded before testing the committed snapshots.
No hosted, device or production signing run was performed.
