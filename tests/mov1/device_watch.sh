#!/system/bin/sh
# On the device: sh watch.sh ui|media|shots|throttle TAG SECONDS PKG. Each sample carries the device time. Ends early on DIR/stop_TAG.
D=/data/local/tmp/mov; K=$1; TAG=$2; P=$4; end=$(( $(date +%s) + $3 )); i=0
if [ $K = throttle ]; then   # a slow phone: the media services run 0.7 s of every 1.7 s. Never left stopped.
  C="$(pidof mediaserver) $(pgrep -f 'swcode[c]') $(pgrep -f 'media.om[x]')"; trap 'kill -CONT $C' EXIT INT TERM HUP; echo "media $C"
  while [ $(date +%s) -lt $end ] && [ ! -f $D/stop_$TAG ]; do kill -STOP $C; sleep 1; kill -CONT $C; sleep 0.7; done
  exit
fi
while [ $(date +%s) -lt $end ] && [ ! -f $D/stop_$TAG ]; do
  i=$((i+1)); s=$(date +%s.%N)
  if [ $K = ui ]; then
    f=$D/w_${TAG}_$(printf %03d $i).xml; uiautomator dump $f >/dev/null 2>&1
    echo "$s $(date +%s.%N) $(basename $f) $([ -s $f ] && echo ok || echo none)" >> $D/ui_$TAG.idx
    sleep 1
  elif [ $K = shots ]; then   # raw pictures: a screen recording costs more than the movie itself
    f=$D/s_${TAG}_$(printf %03d $i).raw; screencap $f; echo "$s $(basename $f)" >> $D/shots_$TAG.idx; sleep 0.4
  else
    { echo "T $s pid=$(pidof $P)"
      ls -l /data/data/$P/cache | grep mission- | sed 's/^/CACHE /'
      dumpsys media.player > $D/mp.tmp 2>&1; sed 's/^/MP /' $D/mp.tmp
      dumpsys audio | grep -E 'AudioPlaybackConfiguration|state:started' | sed 's/^/AU /'
    } >> $D/media_$TAG.txt
    [ $i = 6 ] && dumpsys media.audio_flinger > $D/flinger_$TAG.txt 2>&1
    sleep 1.5
  fi
done
