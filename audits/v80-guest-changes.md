# v80 guest shift energy · B1

Based on sc-mod-workspace 629936b5. The first positive host total was becoming the guest baseline, losing that entire batch.

- ModDimension.java now credits the increase from zero exactly once. Reset clears both counters, the hit throttle, shift state and send timers. The host queues a zero before its first positive total on the reliable, ordered MSG_DIM stream. The receiver handles a decrease immediately so a zero followed by the previous total before the next tick still counts. Ineligible frames consume reports without banking them.
- ModLan.java passes the reader's connection generation to the shift receiver. A disconnect invalidates it and each begin, including a quiet rejoin, initializes a fresh generation. No packet layout change.
- Regenerated ModDimension.smali, ModLan.smali and ModLan$7.smali (reader) with the repository dx and baksmali tools. Extended work/dtest VDim.java and made failures exit nonzero.

Both Java and assembled smali passed VDIM VALUES-OK and V49 VALUES-OK. Totals 1, 2, 2, 4 credited 1, 2, 2, 4. Also passed pending and late reports across reconnect, equal first total on a new link, coalesced zero and new total, lower host restart, duplicate and ineligible cases. V49 includes loopback. No physical two-phone session or signed build.

## Reproduction

From the branch root, use an empty temporary directory. The local JDK 21 compiler used source and target 8 because its Java 8 release symbols were unavailable. This tests bytecode but does not enforce the full Java 8 API surface.

```bash
set -euo pipefail
m=fr/testudo/spacecorsair/mod
o=$(mktemp -d)
cp=tools/android-4.1.1.4.jar:work/stubcls
mkdir -p "$o"/{classes,tests}
javac -source 8 -target 8 -nowarn -cp "work/game_v168.jar:$cp" -d "$o/classes" src/java/$m/*.java
java -cp "$(cat tools/cp.txt)" org.jf.smali.Main a -a 15 work/smali -o "$o/game.dex"
java -cp 'tools/d2j/*' com.googlecode.dex2jar.tools.Dex2jarCmd -f -o "$o/game.jar" "$o/game.dex"
tests=($m/{VDim,V49}.java)
for game in "$o/classes:work/game_v168.jar" "$o/game.jar"; do
  javac -source 8 -target 8 -nowarn -cp "$game:$cp" -d "$o/tests" "${tests[@]/#/work/dtest/}"
  for t in "${tests[@]}"; do
    c=${t%.java}
    java -Xverify:all -cp "$o/tests:$game:$cp" "${c//\//.}" > "$o/log"
    tail -1 "$o/log"
    if grep -E 'FAIL|^VERIFY|^init-other' "$o/log"; then exit 1; fi
    if [[ $c != V17b ]]; then grep -Eq 'VALUES-OK|VERIFY-OK|B2 AI OK' "$o/log"; fi
  done
done
```
