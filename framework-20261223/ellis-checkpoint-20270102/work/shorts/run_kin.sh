#!/bin/bash
# the family tables of SHORTS.md: name, way, cells (first, slide, salt), tick of the cut in hundredths. ./steps.bin = steps.lean compiled; writes kin/NAME
ulimit -s unlimited; mkdir -p kin
job() { ./steps.bin $2 3 $3 33 $4 kin $5 40 | grep kin >> kin/$1; }
export -f job
for part in 1 2 3; do for x in "acts1 acts even_0_0 100" "acts15 acts even_0_0 150" "acts2 acts even_0_0 200" "acts25 acts even_0_0 250" "acts3 acts even_0_0 300" "acts5 acts even_0_0 500" "undo1 undo even_0_0 100" "even1_10 even:100 even_0_0 100" "even2_10 even:200 even_0_0 100" "gap10 even:300 even_0_0 100" "gap20 even:300 even_0_0 200" "gap_slid even:300 even_120_4 100" "gap_odd even:300 odd_60_9 100" "even4_10 even:400 even_0_0 100" "far10 far:2,3,14,71,242,676 even_0_0 100"; do echo $x $part; done; done | xargs -P 4 -L 1 bash -c 'job $0 $1 "${2//_/ }" $3 $4'
