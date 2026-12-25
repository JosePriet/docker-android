#!/bin/bash
# Battle test / test range driver (dev only; the game must be on the test profile, in space, not in co-op).
#   sc_battle.sh boss  [class] <faction|index> <level> [timeout_s] [speed]  -> waits for the result; exit 0 win, 1 not won, 2 no result
#   sc_battle.sh dummy [class] <faction|index> <level>                      -> immortal target for the damage meter
#   sc_battle.sh cmd "<raw command>"                                        -> reset | meter on|off | dump | clear | speed <1-4>
# class: frigate destroyer cruiser battlecruiser battleship capital titan; none = the faction's flagship.
# One line per job in a queue.py file gives crash-safe batches.
PKG=${PKG:-fr.testudo.spacecorsair}
D=/sdcard/Android/data/$PKG/files/testkit
OUT=${OUT:-out/testkit}
# All commands of a call land in one file, moved into place at once, so the game never reads half of it.
send() { printf '%s\n' "$@" | adb shell "mkdir -p $D && cat > $D/cmd.tmp && mv $D/cmd.tmp $D/cmd"; }
usage() { sed -n 2,7p "$0"; exit 2; }

mode=$1; shift || usage
case "$mode" in
  cmd) [ $# = 1 ] || usage; send "$1" || exit 2 ;;
  boss|dummy)
    who=()
    case "$1" in frigate|destroyer|cruiser|battlecruiser|battleship|capital|titan) who=("$1"); shift ;; esac
    [ $# -ge 2 ] || usage
    who+=("$1" "$2")
    if [ "$mode" = dummy ]; then send "dummy ${who[*]}" || exit 2; exit 0; fi
    limit=${3:-180}
    adb shell "rm -f $D/result.json" || exit 2
    send "timeout $limit" "speed ${4:-1}" "boss ${who[*]}" || exit 2
    mkdir -p "$OUT"
    end=$((SECONDS + limit + 60))      # game time can run slower than the wall clock on an emulator
    while [ $SECONDS -lt $end ]; do
      sleep 1
      r=$(adb shell "cat $D/result.json 2>/dev/null" </dev/null | tr -d '\r')
      [ -n "$r" ] || continue
      echo "$r" | tee "$OUT/$(date +%s)_$(IFS=_; echo "${who[*]}").json"
      [[ $r == *'"result":"win"'* ]] && exit 0
      [[ $r == *'"result":"error"'* ]] && exit 2
      exit 1
    done
    echo "no result: game not in space, not on the test profile, or crashed" >&2
    adb logcat -d -s ModTestKit | tail -20 >&2
    exit 2 ;;
  *) usage ;;
esac
