# Sourced by tests/run.sh (STAGE=MOV1) after the install of the released v50 APK. Collects evidence only; check.py judges.
# Four parts: full (both movies to the end), skip (Skip on both), slides (no pack: timed slides), covers (angle images).
LG=$OUT/logcat_live.txt; T=/data/local/tmp; DD=/data/data/$PKG; MV=$T/mov; REC=""
mark() { t=$(a shell "log -t MOV1 '$1'; date +%s.%N" | tr -d '\r'); echo "$t $1" >> $OUT/mov1_marks.txt; log "mark $1"; }
pid() { timeout 5 adb shell pidof $PKG | tr -d '\r'; }
texts() { grep -o 'text="[^"]*"' $OUT/last.xml 2>/dev/null | grep -v 'text=""' | tr '\n' ' ' | cut -c1-600; }
page() { for k in $(seq 1 ${3:-20}); do dump $1; grep -qE "$2" $OUT/last.xml 2>/dev/null && return 0; sleep 2; done; shot $1; log "page $1: '$2' not seen; $(texts)"; return 1; }
start() { a shell monkey -p $PKG -c android.intent.category.LAUNCHER 1 >/dev/null; }
watch() { a shell "rm -f $MV/stop_$2"; timeout 300 adb shell "sh $MV/watch.sh $1 $2 $3 $PKG" >/dev/null 2>&1 & }
unwatch() { a shell "touch $MV/stop_$1"; }
record() { timeout 200 adb shell screenrecord --size 1140x540 --bit-rate 3000000 --time-limit $2 $MV/rec_$1.mp4 >/dev/null 2>&1 & REC=$!; }
stoprec() { a shell pkill -INT screenrecord; wait $REC 2>/dev/null; REC=""; }
prologue_done() { a shell cat $DD/shared_prefs/modqol.xml 2>/dev/null | grep -q 'v46_prologue_done" value="true"'; }
state() { { echo "== $1"; a shell "ls -l $DD/cache; cat $DD/shared_prefs/corsair_launch.xml; cat $DD/app_content/active.txt; dumpsys activity activities | grep -m1 -E 'mResumedActivity|topResumedActivity'"; echo "pid $(pid)"; } >> $OUT/mov1_state.txt 2>&1; }

pack_in() {   # as ModUpdate leaves it: app_content/packs/ID.zip and active.txt, owned by the app
  sum=$(sha256sum "$MOV1_PACK" | cut -d' ' -f1)
  timeout 90 adb push "$MOV1_PACK" $MV/pack.zip >/dev/null
  a shell "u=\$(stat -c %u $DD); c=\$(ls -Zd $DD | cut -d' ' -f1); mkdir -p $DD/app_content/packs && cp $MV/pack.zip $DD/app_content/packs/movies-57-1.zip && echo movies-57-1 $sum > $DD/app_content/active.txt && chown -R \$u:\$u $DD/app_content && chmod -R 771 $DD/app_content && chcon -R \$c $DD/app_content; ls -lZR $DD/app_content" | tee -a $OUT/mov1_pack.txt
}
fresh() {     # a new player: no save, no pack, no network, no test flag
  a shell am force-stop $PKG; a shell pm clear $PKG; a shell "rm -f $T/corsair_*"; mark "fresh $1"
}
to_begin() {  # splash > check > title > notices > the emergency card
  start; page $1_title 'text="START' 45 || return 1; shot $1_title; log "EVIDENCE $1 title: $(texts)"
  tap_text "^START" $1_start; page $1_notice 'NOTICE BOARD' 10 || return 1
  tap_text "^Continue( |$)" $1_enter; page $1_card 'text="Begin"' 15 || return 1; shot $1_card
  log "EVIDENCE $1 card: $(texts)"
  BEGIN=$(python3 tests/tap.py $OUT/last.xml "^Begin( |$)")
}
wait_fight() { for k in $(seq 1 $2); do prologue_done && { mark "$1 fight"; return 0; }; sleep 0.5; done; mark "$1 no fight"; return 1; }
wait_loss() { # the scripted loss kills the process; the game must come back by itself
  P0=$(pid); s=$(date +%s)
  while [ $(( $(date +%s) - s )) -lt 165 ]; do
    P1=$(pid); [ "$P1" != "$P0" ] && break
    e=$(( $(date +%s) - s )); [ $((e % 25)) -ge 23 ] && shot $1_fight_$e; sleep 0.7
  done
  mark "$1 lost pid $P0"
  for k in $(seq 1 20); do P1=$(pid); [ -n "$P1" ] && [ "$P1" != "$P0" ] && { mark "$1 restarted pid $P1"; return 0; }; sleep 0.5; done
  mark "$1 no restart"; start; sleep 3; return 1
}
ending() {    # the page after the rescue
  sleep 3; shot $1_after; dump $1_after; log "EVIDENCE $1 after rescue: $(texts)"; state "$1 after"; sleep 12; shot $1_after2; mark "$1 end"
}

watched() {   # both sequences to their own end, tag full (movies) or slides (fallback)
  to_begin $1 || return 1
  record $1_prelude 60; sleep 1.5; watch media $1_prelude 60; watch ui $1_prelude 60
  mark "$1 begin"; a shell input tap $BEGIN
  wait_fight $1 90; sleep 2; unwatch $1_prelude; shot $1_fight; state "$1 fight"; sleep 3; stoprec
  record $1_recovery 180; watch media $1_recovery 200
  wait_loss $1; watch ui $1_recovery 60
  for k in $(seq 1 60); do sleep 1; [ "$(a shell "ls $MV/ui_$1_recovery.idx >/dev/null 2>&1 && grep -l 'Skip' $MV/w_$1_recovery_*.xml 2>/dev/null | wc -l" | tr -d '\r')" -ge 1 ] 2>/dev/null && break; done
  mark "$1 rescue seen"; sleep 26; unwatch $1_recovery; sleep 4; stoprec; ending $1
}
skipped() {
  to_begin skip || return 1
  record skip_prelude 40; sleep 1; watch media skip_prelude 40; mark "skip begin"; a shell input tap $BEGIN
  sleep 2.5; dump skip_prelude; shot skip_prelude; XY=$(python3 tests/tap.py $OUT/last.xml "^Skip( |$)"); log "Skip at '$XY'"
  mark "skip tap1"; a shell input tap $XY; wait_fight skip 40; sleep 2; shot skip_fight; unwatch skip_prelude; stoprec
  record skip_recovery 180; watch media skip_recovery 200; wait_loss skip
  page skip_rescue 'text="Skip"' 15; mark "skip rescue seen"; sleep 1; shot skip_rescue; XY=$(python3 tests/tap.py $OUT/last.xml "^Skip( |$)"); log "Skip at '$XY'"
  mark "skip tap2"; a shell input tap $XY; sleep 5; unwatch skip_recovery; dump skip_after; stoprec; ending skip
}
covers() {    # every hull through the emulator-only gift switch, then the cover picker with two angle images installed
  a shell "touch $T/corsair_titans; chmod 644 $T/corsair_titans"
  a shell am start -n $PKG/.activity.BuyInapp_ >/dev/null; sleep 5
  for i in 1 2 3 4 5; do a shell input swipe 1000 900 1000 200 300; sleep 1; done
  tap_text "id/txtGift" giftbox && { sleep 2; a shell input text CORSAIRDEV; sleep 1; a shell input keyevent KEYCODE_BACK; sleep 1; tap_text "id/btnGift" giftbtn; sleep 6; shot gift; }
  a shell am force-stop $PKG; a shell "rm -f $T/corsair_titans"; sleep 2; start
  page covers_title 'text="START' 45 || return 1
  tap_text "^Change cover( |$)" covers_open; page covers_1 '(Use cover|In use|No covers)' 10; sleep 3; dump covers_1; shot covers_1; log "EVIDENCE cover 1: $(texts)"
  tap_text "^Next( |$)" covers_next; sleep 5; dump covers_2; shot covers_2; log "EVIDENCE cover 2: $(texts)"
  tap_text "^Use cover( |$)" covers_use; page covers_title2 'text="START' 6; sleep 2; shot covers_title2; mark "covers end"
}

[ -s "$MOV1_PACK" ] || { log "no pack: $MOV1_PACK"; return; }

a shell "rm -rf $MV; mkdir -p $MV; chmod 777 $MV"; timeout 25 adb push tests/mov1/device_watch.sh $MV/watch.sh >/dev/null
a shell "svc power stayon true; settings put system screen_off_timeout 1800000; svc wifi disable; svc data disable"; sleep 3
fresh full; pack_in; watched full; need full
a shell dumpsys media.metrics > $OUT/mov1_metrics_full.txt 2>&1
fresh skip; pack_in; skipped; need skip; covers; need covers
fresh slides; watched slides; need slides
a shell dumpsys media.metrics > $OUT/mov1_metrics.txt 2>&1
a shell "ls /data/local/tmp" > $OUT/flags.txt
timeout 200 adb pull $MV $OUT/mov1 > $OUT/pull.txt 2>&1; rm -f $OUT/mov1/pack.zip
log "scenario MOV1 complete"
