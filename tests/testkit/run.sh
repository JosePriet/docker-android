#!/bin/bash
# Emulator proof for the dev test kit (ModTestKit + tools/testkit/sc_battle.sh). Run from the repo root by
# .github/workflows/testkit.yml:  bash tests/testkit/run.sh <apk>
# First start on the main profile, then the game's own pending-switch path to the TEST profile, then the kit is driven
# through the unrooted adb shell, exactly as on a phone. Evidence in out/; exit 0 only when every check passed.
APK=${1:?apk}
PKG=fr.testudo.spacecorsair
OUT=out; mkdir -p $OUT/results
T=/data/local/tmp; PROF=/data/data/$PKG/app_corsair_profiles
LG=$OUT/logcat_live.txt; : > $LG; LC=
FAILS=0; T0=$(date +%s)
log() { echo "[$(( $(date +%s) - T0 ))s] $*" | tee -a $OUT/progress.txt; }
a() { timeout 25 adb "$@"; }
pass() { log "PASS $*"; }
fail() { log "FAIL $*"; FAILS=$((FAILS+1)); }
n=0
shot() { n=$((n+1)); f=$(printf "%s/%02d_%s.png" $OUT $n "$1"); timeout 30 adb exec-out screencap -p > "$f"; [ -s "$f" ] || rm -f "$f"; log "shot $1 $([ -f "$f" ] && echo ok || echo FAILED)"; }
dump() { rm -f $OUT/last.xml; timeout 15 adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1 && timeout 10 adb pull /sdcard/ui.xml $OUT/last.xml >/dev/null 2>&1; }
tap_text() { dump; [ -f $OUT/last.xml ] || return 1; xy=$(python3 tests/tap.py $OUT/last.xml "$1"); [ -n "$xy" ] && { log "tap '$1' at $xy"; a shell input tap $xy; }; }
noexit() { dump; grep -q "exit the game" $OUT/last.xml 2>/dev/null && { log "cancel exit prompt"; tap_text "^Cancel"; sleep 2; }; }
launch() { log "launch"; a shell monkey -p $PKG -c android.intent.category.LAUNCHER 1 >/dev/null; }
startlog() { adb logcat -v time "$@" >> $LG 2>&1 & LC=$!; }
put() { a shell "rm -f $T/$1; echo $2 > $T/$1; chmod 644 $T/$1"; }
marks() { grep -c "ModTestKit.*$1" $LG; }
# waitmark REGEX COUNT_BEFORE SECONDS: a new ModTestKit line matching REGEX
waitmark() { for _ in $(seq 1 $3); do [ "$(marks "$1")" -gt "$2" ] && return 0; sleep 1; done; return 1; }

finish() {
  a shell "rm -f $T/corsair_*"
  timeout 30 adb logcat -d -b crash > $OUT/crash.txt 2>&1
  sleep 2; kill $LC 2>/dev/null
  grep "ModTestKit" $LG > $OUT/modtestkit.txt
  grep -E "FATAL EXCEPTION|AndroidRuntime|VerifyError|NoSuchMethod|NoSuchField|ClassNotFound|ANR in|Fatal signal" $LG > $OUT/errors.txt
  if grep -q "FATAL EXCEPTION\|VerifyError\|ANR in $PKG" $OUT/errors.txt || grep -q "Process: $PKG" $OUT/crash.txt; then fail "crash or ANR, see errors.txt / crash.txt"; else pass "no crash"; fi
  rm -f $OUT/last.xml
  log "RESULT $([ $FAILS = 0 ] && echo TESTKIT-OK || echo "TESTKIT-FAIL $FAILS")"
  [ $FAILS = 0 ]; exit
}
die() { fail "$*"; shot died; finish; }

kit() { OUT=$OUT/results timeout 40 bash tools/testkit/sc_battle.sh "$@" >> $OUT/sc_battle.txt 2>&1; }
# getdump TAG: the meter as out/results/dump_TAG.json
getdump() {
  OUT=$OUT/results timeout 40 bash tools/testkit/sc_battle.sh cmd dump > $OUT/results/dump_$1.json 2>> $OUT/sc_battle.txt
  log "dump $1: $(cat $OUT/results/dump_$1.json)"; [ -s $OUT/results/dump_$1.json ]
}
# json FILE EXPR: true when the python expression over j holds (malformed or missing JSON = false)
json() { python3 -I -c 'import json,sys
j=json.load(open(sys.argv[1]))
sys.exit(0 if eval(sys.argv[2],{"j":j}) else 1)' "$1" "$2" 2>/dev/null; }
# Targets spawn to the right (+x) of the ship and the turrets fire where the right stick points; the ship stays put.
attack() { # DRAG_TO SECONDS
  a shell input motionevent DOWN 1930 862; sleep 0.2; a shell input motionevent MOVE ${1:-2060 862}; sleep ${2:-6}
}
# inspace: a ship that drifted into the station is docked and takes no commands; leave the station screen
inspace() {
  for _ in 1 2 3; do
    a shell dumpsys activity activities | grep -m1 -E 'mResumedActivity|topResumedActivity' | grep -q StationActivity || return 0
    log "docked: leaving the station"; a shell input keyevent KEYCODE_BACK; sleep 4; noexit
  done
}
cease() { a shell input motionevent UP 2060 862; }

# ---- install, first start on the main profile
timeout 20 adb root >/dev/null 2>&1; sleep 3; timeout 60 adb wait-for-device
log "install $APK"; timeout 240 adb install -r "$APK" > $OUT/install.txt 2>&1
a shell dumpsys package $PKG | grep -E "versionName|versionCode" >> $OUT/install.txt; cat $OUT/install.txt
grep -q versionName $OUT/install.txt || die "install"
# emulator-only switches: no dialogs, no prologue, no update prompt (dead channel)
a shell "touch $T/corsair_nodialog $T/corsair_noprologue; chmod 644 $T/corsair_*"
put corsair_upd_url http://127.0.0.1:9/
a logcat -c; startlog
launch; sleep 30; shot main_first
[ -n "$(a shell pidof $PKG)" ] || die "game not running after the first start"
a shell input keyevent KEYCODE_BACK; sleep 3; noexit; sleep 8; shot main_flight
kit cmd "meter on" && fail "kit ran on the normal save" || pass "kit silent on the normal save"

# ---- TEST profile: same marker ModTestMode.switchTo writes; the game does the swap at its next start
a shell input keyevent KEYCODE_HOME; sleep 5; a shell am force-stop $PKG; sleep 2
a shell "mkdir -p $PROF; echo -n test > $PROF/pending; chown -R \$(stat -c %u:%g /data/data/$PKG) $PROF; chmod 600 $PROF/pending; chcon \$(stat -c %C $PROF) $PROF/pending; ls -laZ $PROF" | tee $OUT/profile_marker.txt
launch; sleep 30; a shell input keyevent KEYCODE_BACK; sleep 3; noexit; sleep 5; shot test_flight
P=$(a shell "cat $PROF/active" | tr -d '\r'); [ "$P" = test ] && pass "test profile active" || die "test profile not active (active='$P')"

# a strong hull when its page opens (every hull is owned on this profile); otherwise the starter ship fights
put corsair_page hullThrone; a shell am start -n $PKG/.activity.ShipsActivity_ >/dev/null; sleep 7; dump
if grep -q 'text="Crimson Throne"' $OUT/last.xml 2>/dev/null; then
  noexit; for _ in $(seq 1 14); do dump; grep -qi 'text="use this ship"' $OUT/last.xml && break; sleep 3; done
  tap_text "^(Use|USE)" && log "hull Crimson Throne"; sleep 8; noexit
else log "hull: starter (page not found)"; a shell input keyevent KEYCODE_BACK; sleep 3; noexit; fi
put corsair_weapon modArtilleryL15; sleep 3

# ---- from here the plain adb shell, as on a phone
kill $LC 2>/dev/null; timeout 20 adb unroot >/dev/null 2>&1; sleep 4; timeout 60 adb wait-for-device; startlog -T 1
log "adb user: $(a shell id -un | tr -d '\r')"
ok=; for _ in 1 2 3 4; do kit cmd "reset" && { ok=1; break; }; sleep 5; done
[ $ok ] && pass "command read" || die "command not read through the adb shell (see sc_battle.txt)"

put corsair_reaver god   # the player cannot die while the meter is measured (Reaver hull)

# ---- doomsday reach: Crimson Throne's nova against a flagship and against ordinary hulls, all inside the ring.
# Before the turret test: gun recoil and the flagship's drones push the ship away from its target, sometimes into the station.
# firenova: tap for 24 s: the button counts down 20 s after a hull change and hides during slow frames, so one tap can get
# lost. Taps while it charges, fires or cools down do nothing (ModTitan.request).
firenova() { for _ in $(seq 1 12); do a shell input tap 1073 866; sleep 2; done; }
nova() { # TAG COMMAND
  inspace; b=$(marks "spawned"); kit cmd "$2"; waitmark "spawned" $b 15 || { fail "nova $1: no target"; return; }
  firenova; shot nova_$1; sleep 12   # charge and fire: 5.5 s of game time, up to 4x that on a slow runner
  getdump nova_$1 || { fail "nova $1: no dump"; return; }
  log "nova $1: $(python3 -I -c 'import json,sys; j=json.load(open(sys.argv[1])); print({k:j[k] for k in ("hull","shield","hits","oneShots","maxDoomPct")})' $OUT/results/dump_nova_$1.json)"
}
recharge() { kit cmd "speed 4"; sleep 75; kit cmd "speed 1"; }   # 75 s of game time
nova frigate "dummy frigate 1 20 500"
recharge
nova flagship "dummy 0 20 500"
recharge
nova capital "dummy capital 1 20 500"
recharge
nova calm "dummy titan 0 20 500"   # the same flagship, not hostile: 85% less (owner 2026-12-28)
json $OUT/results/dump_nova_calm.json '1.4<=j["maxDoomPct"]<=1.6' && pass "nova takes 1.5% of a neutral flagship" || fail "nova share of a neutral flagship is not 1.5%"
kit cmd clear
json $OUT/results/dump_nova_frigate.json 'j["oneShots"]>0' && pass "doomsday kills count on a dummy" || fail "doomsday kills not counted"
for t in flagship capital; do   # the nova's cap on both is 10% of the hull, all of it for a target inside the ring from the start
  json $OUT/results/dump_nova_$t.json '9.9<=j["maxDoomPct"]<=10.1' && pass "nova takes its full 10% of a $t" || fail "nova share of a $t is not 10%"
done

# ---- 1 and 4: dummies (flagship, then by class), damage meter, dump
DEALT=0; json $OUT/results/dump_nova_frigate.json 'j["hull"]>0 and j["hits"]>0' && DEALT=1
range() { # TAG LABEL_WORD COMMAND...
  tag=$1; word=$2; shift 2
  inspace; b=$(marks "spawned"); kit "$@"
  waitmark "spawned" $b 15 && pass "$tag spawned: $(grep 'ModTestKit.*spawned' $LG | tail -1 | sed 's/.*spawned//')" || { fail "$tag did not spawn"; shot no_$tag; return; }
  b=$(marks "cmd meter on"); kit cmd "meter on"; sleep 2; shot ${tag}_meter
  for dir in "2060 862" "2052 912" "2052 812"; do
    attack "$dir" 8; shot ${tag}_fire; cease
    getdump $tag || { fail "$tag dump.json missing"; return; }
    json $OUT/results/dump_$tag.json 'j["hull"]+j["shield"]>0 and j["hits"]>0' && { DEALT=1; break; }
  done
  json $OUT/results/dump_$tag.json "'$word' in j['label'] and all(k in j for k in ('seconds','wallSeconds','speed','hull','shield','taken','hits','byFamily'))" \
    && pass "$tag dump" || fail "$tag dump content"
}
range class_dummy cruiser cmd "dummy cruiser 0 20 500"
range dummy dummy cmd "dummy 0 20 1100"
for _ in 1 2 3 4; do dump; [ -f $OUT/last.xml ] && break; done
grep -q 'DPS ' $OUT/last.xml 2>/dev/null && pass "overlay on screen" || log "WARN overlay text not in the UI tree (check the *_meter shots)"
grep -h . $OUT/results/dump_dummy.json $OUT/results/dump_class_dummy.json | grep -q '"hits":[1-9]' || log "WARN the turrets hit no dummy (aim)"
[ $DEALT = 1 ] && pass "meter counts player damage" || fail "no player damage counted on any dummy"
b=$(marks "cmd clear"); kit cmd "clear"; waitmark "cmd clear" $b 10; a shell "rm -f $T/corsair_reaver"; sleep 3; shot cleared

# ---- a fight that is won: the nova kills a frigate
recharge; inspace
OUT=$OUT/results/win timeout 150 bash tools/testkit/sc_battle.sh boss frigate reaver 1 60 > $OUT/results/win.txt 2>&1 & FP=$!
sleep 6; firenova; shot win_fight; wait $FP; rc=$?
log "win fight exit $rc: $(grep '^{' $OUT/results/win.txt)"
[ $rc = 0 ] && pass "a won fight reports win" || fail "no win reported"

# ---- 2 and 3: a boss fight to its result, then one at speed 4
fight() { # TAG SPEED
  inspace; log "fight $1"
  OUT=$OUT/results/$1 timeout 260 bash tools/testkit/sc_battle.sh boss 0 1 90 $2 > $OUT/results/$1.txt 2>&1 & FP=$!
  sleep 8; shot $1_start; k=0
  while kill -0 $FP 2>/dev/null; do attack "2060 862" 8; cease; k=$((k+1)); [ $k = 2 ] && shot $1_mid; done
  wait $FP; rc=$?; shot $1_end
  grep '^{' $OUT/results/$1.txt | tail -1 > $OUT/results/$1.json
  log "fight $1 exit $rc: $(cat $OUT/results/$1.json)"
  json $OUT/results/$1.json 'j["result"] in ("win","loss","timeout") and j["wallSeconds"]>0' && pass "$1 finished" || fail "$1 has no valid result"
}
fight boss 1
b=$(marks "speed 4"); kit cmd "speed 4"
# the command echo ("cmd speed 4") also matches, so two new lines are needed
waitmark "speed 4" $((b+1)) 15 && pass "speed 4 accepted" || fail "speed 4 not acknowledged"
fight boss_x4 4
log "achieved speed: x1 $(grep -o '"speed":[0-9.]*' $OUT/results/boss.json) / x4 $(grep -o '"speed":[0-9.]*' $OUT/results/boss_x4.json)"
kit cmd "speed 1"; sleep 2
finish
