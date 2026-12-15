# v80 · Sparse forms and generated police art

Parent `629936b5c160e0805b4479dac7cd3b175d21d332` on sc-mod-workspace.

- ModV35 resolves the highest installed numbered form at or below a requested stage. A missing enemy variant inherits the nearest earlier choice only if no normal form exists at that stage. Dedicated hostile and police sources retain their priority. The ship tree and fitting screens already use shownArt. PlayerShip.getDrawableObject calls Mod.frame, so the selected sprite also supplies ModLive's masks and ModParts geometry.
- ModRefitScreen previews only a higher, distinct installed form and labels the current visual form. It no longer promises a change every second refit. The stage track, costs, turrets, drone counts and attack scaling keep using actual progression. Split Monolith, Hornet, Mantis and Verdant rendering follows the visual form.
- ModArt includes a SHA-256 of the resolved source names and bytes in generated PNG keys. Louver composites include the hull, wrecks include the delta and flagship. Unknown inputs bypass caching. Old per-image versions are pruned after a successful cache write. Hashing runs during decode. Pack changes take effect on the next launch.

## Evidence

Run from a game checkout with a full JDK. The baseline command uses the unmodified parent's matching JVM tests. The candidate command compiles Java against a JAR assembled from committed smali, then separately dexes the mod, overlays its disassembly onto a scratch copy of that smali, reassembles and runs the suite again. No tracked smali was regenerated.

```bash
harness="$PWD/scripts/test-jvm-paths.sh"
# In the clean parent checkout
bash "$harness" baseline
# In the candidate checkout
bash scripts/test-jvm-paths.sh
git diff --check 629936b
```

All three paths passed 26/26 with `-Xverify:all`. The first baseline run hit a loopback connection refusal in V49 at line 142. Its unchanged rerun passed. Both candidate runs passed V60U including 32 subsets of the five stage numbers, five hulls and six requests (960 cases per path). The fixture uses the real pack listing with simulated Android texture availability. The retained cache file was missed after replacing same-name stage-5 bytes. Replacing a glow source also changed its key.

| Requested 0 through 5 | No stages | Partial, omit s5 | Full |
| --- | --- | --- | --- |
| Crimson Throne | 000000 | 011144 | 011145 |
| Comet | 000000 | 011111 | 011115 |
| Raptor | 000000 | 011333 | 011335 |
| Albatros | 000000 | 012344 | 012344 |
| Monolith | 000000 | 012344 | 012345 |

OpenJDK 21 here lacks Java 8 release symbols and tool launchers. Scratch javac and jar launchers used the JDK modules and substituted `-source 8 -target 8` for `--release 8`. Java 8 API compatibility, handset rendering, Android bitmap decoding and production signing still need the full toolchain. No emulator or hosted job ran.
