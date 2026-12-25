#!/bin/bash
# Fast in-engine battle test / test range driver (dev only; game must be on the test profile and in space).
#   sc_battle.sh boss <faction|index> <level> [timeout_s]   -> waits for result.json, prints it, exit 0 on win
#   sc_battle.sh dummy <faction|index> <level>              -> immortal target for the damage meter
#   sc_battle.sh cmd "<raw command>"                        -> reset | meter on|off | dump | clear | timeout N
# Use with queue.py for crash-safe batches: one sc_battle.sh line per job.
PKG=${PKG:-fr.testudo.spacecorsair}
D=/sdcard/Android/data/$PKG/files/testkit
OUT=${OUT:-out/testkit}; mkdir -p "$OUT"
send() { adb shell "mkdir -p $D && echo '$1' >> $D/cmd"; }
case "$1" in
  boss)
    adb shell "rm -f $D/result.json"
    send "timeout ${4:-180}"; send "boss $2 $3"
    for i in $(seq 1 $(( ${4:-180} + 30 ))); do
      sleep 1
      r=$(adb shell "cat $D/result.json 2>/dev/null" | tr -d '\r')
      if [ -n "$r" ]; then
        echo "$r" | tee "$OUT/boss_$2_L$3_$(date +%s).json"
        echo "$r" | grep -q '"result":"win"' && exit 0 || exit 1
      fi
    done
    echo "no result (game not in space, not on test profile, or crashed)"; adb logcat -d -s ModTestKit | tail -20; exit 2 ;;
  dummy) send "dummy $2 $3" ;;
  cmd) send "$2" ;;
  *) sed -n 2,7p "$0"; exit 2 ;;
esac
