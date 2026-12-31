#!/bin/bash
# the worst case of SHORTS.md: each wave has the one mix of its two shapes that does most harm in all later cuts. Needs steps.bin and kin/gap10 (run_kin.sh). Three rounds of about a minute; the last prints the growth, and all six classes must agree
ulimit -s unlimited
v=$(awk -f value.awk kin/gap10 2>/dev/null | sed 's/far://')
for round in 1 2 3; do for i in 1 2 3 4; do ./steps.bin "even:300|$v" 3 even 0 0 33 100 kin $i 30 > worst_$i & done; wait; r=$(cat worst_? | awk -v OLD="$v" -f worth.awk); echo "$r"; v=${r%% *}; done
