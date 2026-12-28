# Sourced by tests/run.sh (STAGE=MOV1) after the install of the v51 candidate. Collects evidence only; check.py judges.
# Parts: full (both movies to the end), quiet (the same without UI and service dumps), skip (Skip on both, with a screen
# recording of the cold start, the hand-over to the fight and the restart), covers (angle images), slow (rescue movie with
# a starved decoder), slides (no pack: timed slides), back (Home during the prelude), home (Home during the hand-over), early
# (Skip right after Begin), frozen (the media services stop for 12 s,
# frozen0 while the movie opens, frozendec the decoders alone), old1 new1 old2 new2 (hand-over after Skip in the
# released v50 and the candidate on the same runner). All hand-overs after Skip are recorded.
LG=$OUT/logcat_live.txt; T=/data/local/tmp; DD=/data/data/$PKG; MV=$T/mov
# as in run.sh, but never the tree of an earlier page when uiautomator fails
dump() { rm -f $OUT/last.xml; timeout 12 adb shell "rm -f /sdcard/ui.xml; uiautomator dump /sdcard/ui.xml" >/dev/null 2>&1 && timeout 10 adb pull /sdcard/ui.xml "$OUT/ui_$1.xml" >/dev/null 2>&1 && cp "$OUT/ui_$1.xml" $OUT/last.xml; }
mark() { t=$(a shell "log -t MOV1 '$1'; date +%s.%N" | tr -d '\r'); echo "$t $1" >> $OUT/mov1_marks.txt; log "mark $1"; }
pid() { timeout 5 adb shell pidof $PKG | tr -d '\r'; }
texts() { grep -o 'text="[^"]*"' $OUT/last.xml 2>/dev/null | grep -v 'text=""' | tr '\n' ' ' | cut -c1-600; }
page() { for k in $(seq 1 ${3:-20}); do dump $1; grep -qE "$2" $OUT/last.xml 2>/dev/null && return 0; sleep 2; done; shot $1; log "page $1: '$2' not seen; $(texts)"; return 1; }
start() { a shell monkey -p $PKG -c android.intent.category.LAUNCHER 1 >/dev/null; }
watch() { a shell "rm -f $MV/stop_$2"; timeout 300 adb shell "sh $MV/watch.sh $1 $2 $3 $PKG" >/dev/null 2>&1 & }
rec() { timeout 200 adb shell "screenrecord --size 1140x540 --bit-rate 6000000 --time-limit 175 $MV/rec_$1.mp4" >/dev/null 2>&1 & }   # one frame per screen change, so nothing short is missed
unrec() { a shell "pkill -2 screenrecord"; sleep 3; }
movie_open() { for k in $(seq 1 $2); do a shell "ls $DD/cache" | grep -q mission- && { mark "$1 movie open"; return 0; }; sleep 0.3; done; mark "$1 no movie"; return 1; }
movie_closed() { for k in $(seq 1 $2); do a shell "ls $DD/cache" | grep -q mission- || { mark "$1 movie closed"; return 0; }; sleep 0.7; done; mark "$1 movie still open"; return 1; }
unwatch() { a shell "touch $MV/stop_$1"; }
prologue_done() { a shell cat $DD/shared_prefs/modqol.xml 2>/dev/null | grep -q 'v46_prologue_done" value="true"'; }
state() { { echo "== $1"; a shell "ls -l $DD/cache; cat $DD/shared_prefs/corsair_launch.xml; cat $DD/app_content/active.txt; dumpsys activity activities | grep -m1 -E 'mResumedActivity|topResumedActivity'"; echo "pid $(pid)"; } >> $OUT/mov1_state.txt 2>&1; }

pack_in() {   # [build] as ModUpdate leaves it: app_content/packs/ID.zip and active.txt, owned by the app
  B=${1:-58}; F=${MOV1_PACK/58/$B}; sum=$(sha256sum "$F" | cut -d' ' -f1)
  timeout 90 adb push "$F" $MV/pack.zip >/dev/null
  a shell "u=\$(stat -c %u $DD); c=\$(ls -Zd $DD | cut -d' ' -f1); mkdir -p $DD/app_content/packs && cp $MV/pack.zip $DD/app_content/packs/movies-$B-1.zip && echo movies-$B-1 $sum > $DD/app_content/active.txt && chown -R \$u:\$u $DD/app_content && chmod -R 771 $DD/app_content && chcon -R \$c $DD/app_content; ls -lZR $DD/app_content" | tee -a $OUT/mov1_pack.txt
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
  P0=$(pid); s=$(date +%s); ask=1; next=10
  while [ $(( $(date +%s) - s )) -lt 320 ]; do
    P1=$(pid); [ "$P1" != "$P0" ] && break
    e=$(( $(date +%s) - s ))
    if [ $e -ge $next ]; then   # the slow emulator raises the game's own "Slow frames" window, which pauses the fight: answer it once
      if [ $ask = 1 ]; then tap_text "^Don.t ask again( |$)" $1_slow && ask=0; next=$((e + 6)); else shot $1_fight_$e; next=$((e + 40)); fi
    fi
    sleep 0.4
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
  watch shots $1_prelude 60; watch media $1_prelude 60; watch ui $1_prelude 60; sleep 1
  mark "$1 begin"; a shell input tap $BEGIN
  wait_fight $1 90; sleep 8; unwatch $1_prelude; shot $1_fight; state "$1 fight"; left $1_prelude
  a shell dumpsys media.metrics > $OUT/mov1_metrics_$1_prelude.txt 2>&1
  wait_loss $1; watch shots $1_recovery 120; watch media $1_recovery 120; watch ui $1_recovery 120
  for k in $(seq 1 60); do sleep 1; [ "$(a shell "ls $MV/ui_$1_recovery.idx >/dev/null 2>&1 && grep -l 'Skip' $MV/w_$1_recovery_*.xml 2>/dev/null | wc -l" | tr -d '\r')" -ge 1 ] 2>/dev/null && break; done
  mark "$1 rescue seen"; if [ $1 = slides ]; then sleep 28; else movie_closed $1 120; sleep 4; fi; unwatch $1_recovery; sleep 4; left $1_recovery; ending $1
}
quiet() {     # both movies again with pictures only: the UI and service dumps slow the emulator down
  to_begin quiet || return 1
  watch shots quiet_prelude 60; sleep 1; mark "quiet begin"; a shell input tap $BEGIN
  wait_fight quiet 90; sleep 8; unwatch quiet_prelude; a shell dumpsys media.metrics > $OUT/mov1_metrics_quiet_prelude.txt 2>&1
  wait_loss quiet; watch shots quiet_recovery 120; movie_open quiet 60; movie_closed quiet 120; sleep 6; unwatch quiet_recovery
  a shell dumpsys media.metrics > $OUT/mov1_metrics_quiet.txt 2>&1; ending quiet
}
skipped() {
  rec launch; sleep 2; mark "skip cold start"
  to_begin skip || { unrec; return 1; }
  # the button's place comes from the full part: a dump takes seconds, and the tap must fall inside the 13.5 s
  a shell "cat $MV/w_full_prelude_*.xml" > $OUT/skip_button.xml; XY=$(python3 tests/tap.py $OUT/skip_button.xml "^Skip( |$)"); log "Skip at '$XY'"
  watch media skip_prelude 40; sleep 1; mark "skip begin"; a shell input tap $BEGIN
  sleep 4; shot skip_prelude
  mark "skip tap1"; a shell input tap $XY; wait_fight skip 40; sleep 12; unrec; left skip_prelude; shot skip_fight; unwatch skip_prelude
  ( sleep 62; rec loss; wait ) &
  wait_loss skip; watch media skip_recovery 100
  page skip_rescue 'text="Skip"' 15; mark "skip rescue seen"; sleep 1; shot skip_rescue; XY=$(python3 tests/tap.py $OUT/last.xml "^Skip( |$)"); log "Skip at '$XY'"
  mark "skip tap2"; a shell input tap $XY; sleep 5; unrec; unwatch skip_recovery; left skip_recovery; ending skip
}
slow() {      # the rescue on a slow phone: the page must follow the movie, not the clock
  to_begin slow || return 1
  a shell input tap $BEGIN; sleep 4; a shell input tap $XY; wait_fight slow 40; wait_loss slow
  watch shots slow_recovery 150; movie_open slow 60 || { unwatch slow_recovery; return 1; }
  sleep 1.5; watch throttle slow_throttle 120; mark "slow throttle"
  movie_closed slow 110; unwatch slow_throttle; sleep 6; unwatch slow_recovery; ending slow
}
back() {      # Home during the prelude, then back into the game
  to_begin back || return 1
  watch shots back_prelude 90; sleep 1; mark "back begin"; a shell input tap $BEGIN; movie_open back 20; sleep 4
  mark "back home"; a shell input keyevent KEYCODE_HOME; sleep 6; mark "back return"; start
  wait_fight back 90; sleep 20; unwatch back_prelude; shot back_fight; left back; mark "back end"
}
frozen() {    # PART DELAY SERVICES: the media services stop for 12 s: after 4 s the timed slides must take over at once
  to_begin $1 || return 1
  watch shots $1_prelude 90; sleep 1; mark "$1 begin"; a shell input tap $BEGIN; movie_open $1 20; sleep $2
  # three thread dumps (/data/anr) show what a page that hangs is waiting for
  a shell "rm -rf /data/anr/*; kill -STOP $3"; mark "$1 stop"; for k in 1 2 3; do sleep 3; a shell "kill -3 \$(pidof $PKG)"; done; sleep 3
  left $1_still; a shell "kill -CONT $3"; mark "$1 go on"; a shell "cat /data/anr/*" > $OUT/mov1_threads_$1.txt 2>&1
  wait_fight $1 90; sleep 8; unwatch $1_prelude; shot $1_fight; left $1; mark "$1 end"
}
DEC='$(pgrep -f swcode[c]) $(pgrep -f media.om[x])'; MEDIA='$(pidof mediaserver) '$DEC
left() { a shell "echo $1: files \$(ls $DD/cache | grep -c mission-) threads \$(cat /proc/\$(pidof $PKG)/task/*/comm | grep -c story-movie)" >> $OUT/mov1_left.txt; }   # what a closed movie leaves behind
home() {      # PART DELAY: Home DELAY seconds after Skip: during the warp, on the dark page or some seconds into the fight
  to_begin $1 || return 1
  rec $1; sleep 2; mark "$1 begin"; a shell input tap $BEGIN; sleep 3; mark "$1 skip"
  a shell "input tap $XY; sleep $2; input keyevent KEYCODE_HOME"; mark "$1 home"; sleep 5; mark "$1 return"; start
  wait_fight $1 40; sleep 22; unrec; shot $1_fight; left $1; mark "$1 end"
}
early() {     # Skip while the movie is being copied or prepared
  to_begin $1 || return 1
  rec $1; sleep 2; mark "$1 begin"; a shell "input tap $BEGIN; input tap $XY; sleep 0.2; input tap $XY"
  wait_fight $1 40; sleep 12; unrec; shot $1_fight; left $1; mark "$1 end"
}
compare() {   # PART APK BUILD
  a uninstall $PKG >/dev/null; timeout 240 adb install -r $2 2>&1 | tail -1 >> $OUT/mov1_state.txt; fresh $1; pack_in $3; to_begin $1 || return 1
  rec $1; sleep 2; mark "$1 begin"; a shell input tap $BEGIN; sleep 4; mark "$1 skip"; a shell input tap $XY; wait_fight $1 90; sleep 12; unrec
}
covers() {    # every hull through the emulator-only gift switch, then the cover picker with two angle images installed
  a shell "touch $T/corsair_titans; chmod 644 $T/corsair_titans"
  a shell am start -n $PKG/.activity.BuyInapp_ >/dev/null; sleep 5
  for i in 1 2 3 4 5; do a shell input swipe 520 450 520 100 300; sleep 1; done
  tap_text "id/txtGift" giftbox && { sleep 2; a shell input text CORSAIRDEV; sleep 1; a shell input keyevent KEYCODE_BACK; sleep 1; tap_text "id/btnGift" giftbtn; sleep 2; shot gift; }
  a shell input keyevent KEYCODE_BACK; sleep 12; shot gift_flight   # the code is redeemed by the running game, not the store page
  a shell am force-stop $PKG; a shell "rm -f $T/corsair_titans"; sleep 2; start
  page covers_title 'text="START' 45 || return 1
  tap_text "^Change cover( |$)" covers_open; page covers_1 '(Use cover|In use|No covers)' 10; sleep 3; dump covers_1; shot covers_1; log "EVIDENCE cover 1: $(texts)"
  tap_text "^Next( |$)" covers_next; sleep 5; dump covers_2; shot covers_2; log "EVIDENCE cover 2: $(texts)"
  tap_text "^Use cover( |$)" covers_use; page covers_title2 'text="START' 6; sleep 2; shot covers_title2; mark "covers end"
}

[ -s "$MOV1_PACK" ] || { log "no pack: $MOV1_PACK"; return; }

a shell "rm -rf $MV; mkdir -p $MV; chmod 777 $MV"; timeout 25 adb push tests/mov1/device_watch.sh $MV/watch.sh >/dev/null
a shell "svc power stayon true; settings put system screen_off_timeout 1800000; svc wifi disable; svc data disable"
# half the size at the same dp layout: software GL has to draw the game behind the movie
a shell "wm size 540x1140; wm density 220"; sleep 6; a shell wm size > $OUT/mov1_size.txt
fresh full; pack_in; watched full; need full
a shell dumpsys media.metrics > $OUT/mov1_metrics_full.txt 2>&1
fresh quiet; pack_in; quiet; need quiet
fresh skip; pack_in; skipped; need skip; covers; need covers
fresh slow; pack_in; slow; need slow
fresh slides; watched slides; need slides
fresh back; pack_in; back; need back
fresh frozen; pack_in; frozen frozen 3 "$MEDIA"; need frozen
fresh frozen0; pack_in; frozen frozen0 0 "$MEDIA"; need frozen
fresh frozendec; pack_in; frozen frozendec 3 "$DEC"; need frozen
fresh home; pack_in; home home 0.5; need home
fresh home0; pack_in; home home0 0; need home
fresh flight; pack_in; home flight 8; need home
fresh early; pack_in; early early; need early
compare new1 $APK 58; compare old1 tests/apks/space-corsair-v50.apk 57
# what v50 does with the same taps
fresh oldearly; pack_in 57; early oldearly; fresh oldhome; pack_in 57; home oldhome 0.5; fresh oldflight; pack_in 57; home oldflight 8
compare new2 $APK 58; compare old2 tests/apks/space-corsair-v50.apk 57; need compare
a shell dumpsys media.metrics > $OUT/mov1_metrics.txt 2>&1
a shell "ls /data/local/tmp" > $OUT/flags.txt
timeout 400 adb pull $MV $OUT/mov1 > $OUT/pull.txt 2>&1; rm -f $OUT/mov1/pack.zip
log "scenario MOV1 complete"
