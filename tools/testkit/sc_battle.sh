#!/bin/bash
# Battle test / test range driver (dev only; the game must be on the test profile, in space, not in co-op).
#   sc_battle.sh boss  [class] <faction|index> <level> [timeout_s] [speed]  -> waits for the result; exit 0 win, 1 not won, 2 no result
#   sc_battle.sh dummy [class] <faction|index> <level>                      -> immortal target for the damage meter
#   sc_battle.sh cmd "<raw command>"                                        -> reset | meter on|off | dump (printed) | clear | speed <1-4>
# class: frigate destroyer cruiser battlecruiser battleship capital titan; none = the faction's flagship.
# One line per job in a queue.py file gives crash-safe batches.
F=/data/local/tmp/corsair_testkit
OUT=${OUT:-out/testkit}
ID=$(date +%s)_$$
answer() { adb logcat -d -v raw -s ModTestKit </dev/null | tr -d '\r' | grep -E "^($1) $ID( |$)" | tail -1 | cut -d' ' -f3-; }
# All commands of a call land in one file, moved into place at once. The game runs an id once and says so; the file is
# always removed again, so nothing is left behind to run later.
send() {
  printf '%s\n' "$ID" "$@" | adb shell "cat > $F.tmp && chmod 644 $F.tmp && mv $F.tmp $F" || return 1
  local ok=1
  for _ in $(seq 1 20); do
    adb logcat -d -v raw -s ModTestKit </dev/null | tr -d '\r' | grep -qx "claimed $ID" && { ok=0; break; }
    sleep 0.5
  done
  adb shell "rm -f $F" </dev/null
  [ $ok = 0 ] || echo "command not picked up: game not in space or not on the test profile" >&2
  return $ok
}
usage() { sed -n 2,7p "$0"; exit 2; }

mode=$1; shift || usage
case "$mode" in
  cmd)
    [ $# = 1 ] || usage
    send "$1" || exit 2
    sleep 0.5; answer "dump|error" | grep . || true ;;
  boss|dummy)
    who=()
    case "$1" in frigate|destroyer|cruiser|battlecruiser|battleship|capital|titan) who=("$1"); shift ;; esac
    [ $# -ge 2 ] || usage
    who+=("$1" "$2")
    if [ "$mode" = dummy ]; then send "dummy ${who[*]}" || exit 2; sleep 0.5; answer error | grep . && exit 2; exit 0; fi
    limit=${3:-180}
    send "timeout $limit" "speed ${4:-1}" "boss ${who[*]}" || exit 2
    mkdir -p "$OUT"
    end=$((SECONDS + limit + 60))      # game time can run slower than the wall clock on an emulator
    while [ $SECONDS -lt $end ]; do
      sleep 1
      r=$(answer "result|error")
      [ -n "$r" ] || continue
      echo "$r" | tee "$OUT/$(date +%s)_$(IFS=_; echo "${who[*]}").json"
      [[ $r == *'"result":"win"'* ]] && exit 0
      [[ $r == *'"result":"error"'* ]] && exit 2
      exit 1
    done
    echo "no result: the game crashed, was closed or was paused" >&2
    ID=${ID}c; send clear
    adb logcat -d -s ModTestKit | tail -20 >&2
    exit 2 ;;
  *) usage ;;
esac
