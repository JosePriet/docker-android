# temporary part: what a well-behaved music app does around the movies (TESTMUSIC and MOV1 lines in logcat_live.txt)
snap() { { echo "== $1"; a shell "logcat -d -s TESTMUSIC:I | tail -1"; a shell "dumpsys audio | grep -A8 'Audio Focus stack'; dumpsys audio | grep 'AudioPlaybackConfiguration'"; } >> $OUT/sound.txt 2>&1; mark "snap $1"; shot "$1"; }
a install -r tests/mov1/music.apk 2>&1 | tail -1 >> $OUT/sound.txt
a shell am start-foreground-service -n fr.test.music/.Play >> $OUT/sound.txt 2>&1; sleep 4; snap before
XY="1066 33"   # Skip: 108x48 dp, top right, on 1140x540 at density 220
case $PART in
full)  fresh s1; pack_in; to_begin s1; snap s1_card
  mark "s1 begin"; a shell input tap $BEGIN; movie_open s1 20; sleep 2; snap s1_prelude
  wait_fight s1 90; sleep 4; snap s1_fight
  wait_loss s1; movie_open s1 60; sleep 3; snap s1_rescue; movie_closed s1 120; sleep 4; snap s1_after;;
skip)  fresh s2; pack_in; to_begin s2; mark "s2 begin"; a shell input tap $BEGIN; movie_open s2 20; sleep 3; snap s2_prelude
  mark "s2 skip"; a shell input tap $XY; movie_closed s2 10; sleep 3; snap s2_skipped; wait_fight s2 40
  wait_loss s2; movie_open s2 60; sleep 3; snap s2_rescue; mark "s2 skip2"; a shell input tap $XY; movie_closed s2 10; sleep 3; snap s2_after;;
home)  # leave DELAY s into the prelude, stay away AWAY s
  for v in "h1 3 5" "h2 1 2" "h3 6 12" "h4 3 1"; do set -- $v
    fresh $1; pack_in; to_begin $1; mark "$1 begin"; a shell input tap $BEGIN; movie_open $1 20; sleep $2; mark "$1 home"; a shell input keyevent KEYCODE_HOME
    sleep $3; snap $1_away; mark "$1 return"; start; sleep 3; snap $1_return; movie_closed $1 40; wait_fight $1 60; sleep 3; snap $1_fight
  done;;
esac
