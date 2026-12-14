#!/bin/zsh
# Captures the website's screenshots from a demo build. Usage: shoot.sh <Hostwatch Demo.app> <out folder> [shot …]
APP=$1; OUT=$2; shift 2
S=${0:a:h}; W=$S/demo; D=~/Documents/hostwatch-tools/demo-video; mkdir -p $W $OUT
start() { local scene=$1; shift; local envs=(); for e in "$@"; do envs+=(--env "$e"); done
  rm -rf $W/data; [ "$HIST" = 1 ] && python3 $S/demo-history.py $W/data >/dev/null
  open -n "$APP" $envs --args --demo $W/data $scene
  for i in {1..20}; do swift $D/winid.swift "Hostwatch Demo" > $W/wins.txt 2>/dev/null; [ -s $W/wins.txt ] && break; sleep 1; done
  sleep ${WAIT:-8}
  osascript -e 'tell application "System Events" to set frontmost of (first process whose bundle identifier is "tech.hostwatch.demo") to true' >/dev/null 2>&1
  sleep 1.5; swift $D/winid.swift "Hostwatch Demo" > $W/wins.txt; }
stop() { pkill -f "Hostwatch Demo.app/Contents/MacOS/Hostwatch"; sleep 1.5; }
main() { awk '$4 == 0' $W/wins.txt | sort -k2 -n -r | head -1; }
second() { awk '$4 == 0 && !($2 == 1280 && $3 == 780)' $W/wins.txt | sort -k2 -n -r | head -1; }
panel() { awk '$4 != 0' $W/wins.txt | sort -k2 -n -r | head -1; }
byid() { local w=($($2)); [ -n "$w" ] || { echo "no window for $1"; return; }; screencapture -x -l$w[1] $OUT/$1.png; echo "captured $1 ($w[2]x$w[3])"; }
region() { local w=($($2)); [ -n "$w" ] || { echo "no window for $1"; return; }
  screencapture -x -R$((w[5] - $3)),$((w[6] - $3)),$((w[2] + 2 * $3)),$((w[3] + 2 * $3)) $OUT/$1.png; echo "captured $1"; }
for shot in ${@:-events running patterns network map-sent protection protected-files story-events time-travel story watch hud firewall}; do
  HIST=0
  case $shot in
    events)          start events;                                byid events main ;;
    running)         WAIT=10 start running;                       byid running main ;;
    patterns)        start patterns;                              byid patterns main ;;
    network)         start map;                                   byid network main ;;
    map-sent)        start map HOSTWATCH_DEMO_MEASURE=sent;       byid map-sent main ;;
    protection)      start protection;                            byid protection main ;;
    protected-files) start protection HOSTWATCH_DEMO_PAGE=files;  byid protected-files main ;;
    story-events)    start storytime;                             byid story-events main ;;
    time-travel)     HIST=1 start events; osascript $S/keys.applescript 1 >/dev/null; sleep 4
                     swift $D/winid.swift "Hostwatch Demo" > $W/wins.txt; byid time-travel main ;;
    story)           start stories;                               byid story second ;;
    watch)           WAIT=12 start watch;                         byid watch second ;;
    hud)             start hud;                                   byid hud panel ;;
    firewall)        start firewall;                              byid firewall panel ;;
  esac
  stop
done
