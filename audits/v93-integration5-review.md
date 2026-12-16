# Integration5 cross-check

Reviewed `182b8f43814610e14b24c1ce5bb2ae52eaf941ad` against `ead3528b`
and PRs #71, #74, #72, #73, #75 through #84 in that order. Locations below
refer to the reviewed head. The fixes change desktop test binaries and
documentation only.

## Findings

| Location | What happened | Correction |
|---|---|---|
| `V49.java:147,176,425` and `V49.java:319,339` | Merge `6052525` took the #80 Java edits but retained #73's class. Direct runs still slept for 400 ms and connected once. The two anonymous thread classes pointed at lines 323 and 343. | Recompiled V49 and its $4 and $5 classes with the bounded listener retry and #73 fault tests together. |
| `V60U.java:391,398,437` | The same merge retained #74's class with an unsynchronized counter updated after the response. A direct run could finish reading before the count changed. | Recompiled V60U with both the signed size ceiling cases and the atomic count published before the write. |
| `work/dtest/V42.java:47` and the files below | Seventeen older tracked classes already differed on the base. They lack explicit failure exits from the build integrity changes. Forcing V42.bad to 1 before main produced VALUES-FAIL 1 with exit 0 on the old class and exit 1 on the rebuilt class. The normal build recompiles its tests. | Refreshed the 17 binaries. All 55 tracked test classes now match a clean compilation byte for byte. |
| `docs/RELEASES.md:55,57,68,80` | The base snapshot still called for the Throne correction, stopped at #75 and omitted the approval file and verifier parity required by `scripts/release.sh:26,29,41`. | Distinguished the integrated candidate from the workspace and the two deployment branches. Added #76 through #84, the #85 and #86 handoffs and the evidence step. |

Test source locations without a directory are under
`work/dtest/fr/testudo/spacecorsair/mod/`. The older exit sites are
`work/dtest/V1661.java:2`, `work/dtest/V30.java:11`, `work/dtest/V34.java:57`,
`work/dtest/V35.java:52`, `work/dtest/V37W.java:27`, `work/dtest/V42.java:47`,
`VDim.java:78`, `VDrone.java:56`, `VElite.java:42`, `VFx2.java:37`,
`VHeli.java:52`, `VIron.java:68`, `VKret.java:85`, `VParts.java:53`,
`VReav.java:99`, `VReso.java:57` and `VVent.java:71`. VDim already throws
an assertion on that path. The binary mismatch alone does not imply a false
pass for every test.

## Independent checks

- Replayed the PR diffs in a temporary Git index from the workspace base.
  For #71 the base already had the new art and layout, so the table was
  compared directly with the PR head. Applied #80's V60U edits without
  surrounding context where #74 had added tests. Used only #84's last
  commit because #73 was already applied. All 63 distinct paths outside
  smali and classes matched the reviewed tree, including six shared Java files.
- `ModLan.java:246,1134,2283` retains the pack comparison and delegates loot.
  The only enemy factory lookup and roll bodies are in `ModLanLoot.java:35,56`.
  Against #75, the only queue and journal Java differences were three
  ModFault calls from #73. All 133 smali paths changed since the base
  matched the isolated rebuild.
- The three release port files on #85 and all four runner export files
  on #86 matched the corresponding integrated inputs and export. Checked
  the stable manifest at releases `cfc94709` for v47, build 54, sequence 3.
  No hosted job, staging push or release was requested or run.

## Reproduction and results

Used the disposable signing setup and commands in
`audits/v91-review-closure.md` on the integrated checkout, with the build
in a separate worktree. Ran the committed-smali baseline before modifying
test binaries. For the independent class comparison from the repo root:

```bash
set -euo pipefail
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o "$d/game.dex"
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$d/game.jar" "$d/game.dex"
cp="$d/game.jar:tools/android-4.1.1.4.jar:work/stubcls"
mapfile -t sources < <(git ls-files 'work/dtest/*.class' | grep -v '\$' | sed 's/\.class$/.java/')
javac -nowarn -cp "$cp" -d "$d" "${sources[@]}"
while read -r f; do cmp "$f" "$d/${f#work/dtest/}"; done < <(git ls-files 'work/dtest/*.class')
```

- `bash scripts/check.sh 60` passed 27 programs, PACE-OK and disposable
  v1/v2 verification at 73,820,621 bytes. Restored the original pin and
  removed the key. `bash scripts/test-jvm-paths.sh baseline` passed 27/27.
  `bash scripts/test-jvm-paths.sh` passed Java and reassembled smali 27/27 each.
  `bash scripts/test-build-integrity.sh` passed the negative builds and staging fixtures.
- Wreck revisions 143, hull lock 128 layered images, wreck packaging, hull
  negative fixtures, channel order, CI gates, runner export, paired NAT
  gate, three simulation tests, translation checks and registry tests passed.
- On the assembled game, WireParity produced
  `8d4fe03dbe9716aee3bdac46ee3f066df9b60248e883870f46ba3680fcb74511`.
  BatchSession 123, BatchHooks 55, BatchLoot 513, frame parity 256 pairs
  and 64 radar scenarios passed. LootParity, PackMismatch, MappingTest,
  log limiting, 56 hails, audio isolation (34 of 35 with one missing),
  art, rules, refactors, calibration, 5,000 event replays and 1,000,000 input
  cases passed.
- The direct desktop run used the repository's Android fixtures ahead of
  the SDK stubs and the tracked binaries first, compiling V44S from source.
  One run hit a refused loopback connection at `V49.java:176`. The unchanged
  39-program run then passed, as did four further V49/V60U pairs. Cause
  unconfirmed. No gameplay or timeout change was made.
- The host's OpenJDK 21 has the compiler and jar modules but lacks their
  launchers and ct.sym. Temporary launchers used source and target 8 for
  game Java, without Java 8 API enforcement. The isolated rebuild differed
  only in two FloatBuffer.position return descriptors in unchanged ModFx
  and ModFx$Sprite. Kept the committed Java 8 descriptors. Test classes
  were compiled with the default JDK 21 target as in the original tree.
