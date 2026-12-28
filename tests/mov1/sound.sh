# temporary part: what a well-behaved music app does around the movies (TESTMUSIC and MOV1 lines in logcat_live.txt)
snap() { { echo "== $1"; a shell "logcat -d -s TESTMUSIC:I | tail -1"; a shell "dumpsys audio | grep -A8 'Audio Focus stack'; dumpsys audio | grep 'AudioPlaybackConfiguration'"; } >> $OUT/sound.txt 2>&1; mark "snap $1"; shot "$1"; }
a install -r tests/mov1/music.apk 2>&1 | tail -1 >> $OUT/sound.txt
a shell am start-foreground-service -n fr.test.music/.Play >> $OUT/sound.txt 2>&1; sleep 4; snap before
fresh s1; pack_in; to_begin s1; snap s1_card
mark "s1 begin"; a shell input tap $BEGIN; movie_open s1 20; sleep 2; snap s1_prelude; dump s1_prelude; XY=$(python3 tests/tap.py $OUT/last.xml "^Skip( |$)"); log "Skip at '$XY'"
wait_fight s1 90; sleep 4; snap s1_fight
wait_loss s1; movie_open s1 60; sleep 3; snap s1_rescue; movie_closed s1 120; sleep 4; snap s1_after; need s1
fresh s2; pack_in; to_begin s2; mark "s2 begin"; a shell input tap $BEGIN; movie_open s2 20; sleep 3; snap s2_prelude; mark "s2 skip"; a shell input tap $XY; sleep 6; snap s2_skipped; need s2
fresh s3; pack_in; to_begin s3; mark "s3 begin"; a shell input tap $BEGIN; movie_open s3 20; sleep 3; mark "s3 home"; a shell input keyevent KEYCODE_HOME; sleep 5; snap s3_home; mark "s3 return"; start; sleep 5; snap s3_return; wait_fight s3 90; sleep 4; snap s3_fight; need s3
