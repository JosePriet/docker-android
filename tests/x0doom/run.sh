#!/bin/bash
# v90 emulator check (branch-only, not for merge): X-0 doomsday cone + destroys enemies, asteroids, a mine and a wreck piece.
# Evidence: logcat "ModTest v90doom place/result", screenshots mid-fire (beam frozen by corsair_doomhold), video frames.
. tests/x0doom/lib.sh
PKG=fr.testudo.spacecorsair; APK=tests/x0doom/sc.apk; T=/data/local/tmp; LG=$OUT/logcat_live.txt
timeout 20 adb root >/dev/null 2>&1; sleep 3; timeout 30 adb wait-for-device
log install; timeout 240 adb install -r $APK > $OUT/install.txt 2>&1; cat $OUT/install.txt
a shell dumpsys package $PKG | grep -E "versionName|versionCode" >> $OUT/install.txt
a shell "touch $T/corsair_nodialog $T/corsair_noprologue && echo 34 > $T/corsair_level && chmod 644 $T/corsair_* && ls -l $T/" | tee $OUT/flags.txt
a logcat -c; adb logcat -v time > $LG 2>&1 & LC=$!
frames
log "launch"; a shell monkey -p $PKG -c android.intent.category.LAUNCHER 1 >/dev/null
sleep 15; need launch; shot launch
back 3; shot after_back
log "gift"; a shell am start -n $PKG/.activity.BuyInapp_ >/dev/null; sleep 5; need buyinapp
for i in 1 2 3 4 5; do a shell input swipe 1000 900 1000 200 300; sleep 1; done
tap_text "id/txtGift" giftbox && { sleep 2; a shell input text CORSAIRDEV; sleep 1; a shell input keyevent KEYCODE_BACK; sleep 1; tap_text "id/btnGift" giftbtn; sleep 3; shot gift; }
back 3
a shell "echo hullDev > $T/corsair_page && chmod 644 $T/corsair_page"
a shell am start -n $PKG/.activity.ShipsActivity_ >/dev/null; sleep 7
dump fp; log "X-0 page found=$(grep -c 'text="DEV Prototype X-0"' $OUT/last.xml)"
noexit; use_ready dev; sleep 10; noexit; need fly; shot fly_x0
a shell "rm -f $T/corsair_page"
dv() { grep "ModTest.*v90doom" $LG | sed 's/^.*): //'; }
for round in 1 2; do
  # round 1: beam frozen mid-fire for screenshots of the cone; round 2: normal shot
  [ $round = 1 ] && a shell "touch $T/corsair_doomhold && chmod 644 $T/corsair_doomhold"
  a shell "touch $T/corsair_doomtest && chmod 644 $T/corsair_doomtest"; sleep 2
  for k in 1 2 3 4 5 6; do sleep 1; shot r${round}_fire_$k; done
  dump r${round}_fire
  a shell "rm -f $T/corsair_doomhold"
  for w in $(seq 1 20); do sleep 2; [ "$(dv | grep -c result)" -ge $round ] && break; done
  shot r${round}_after
  a shell "rm -f $T/corsair_doomtest"
  log "EVIDENCE round $round: $(dv | tail -2 | tr '\n' ' ')"
  sleep 14   # X-0 test cooldown 12 s
done
dv > $OUT/v90doom.txt
grep -E "ModTest|CorsairMod|FATAL|AndroidRuntime|VerifyError|ModFault" $LG > $OUT/v90_events.txt
finish
grep -q "result .* PASS" $OUT/v90doom.txt && [ "$(grep -c 'result .* PASS' $OUT/v90doom.txt)" -ge 2 ] && exit 0
exit 1
