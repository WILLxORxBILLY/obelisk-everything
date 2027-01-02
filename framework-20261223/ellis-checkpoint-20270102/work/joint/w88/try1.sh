#!/bin/bash
# all kinds of news, and time on the net itself. Side by side
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w88" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
lean -c kk.c kinds.lean < /dev/null > comp.log 2>&1 || { head -40 comp.log; exit 1; }
leanc -O3 kk.c -o kinds.bin || exit 1
ulimit -s unlimited
timeout 70 ./kinds.bin laws > laws.log 2>&1 &
(timeout 30 ./kinds.bin travel; timeout 30 ./kinds.bin rank) > travel.log 2>&1 &
timeout 80 node beat.mjs kinds > beatk.log 2>&1 &
timeout 80 node beat.mjs speed > beats.log 2>&1 &
wait
cat laws.log travel.log beatk.log beats.log | cut -c1-400
