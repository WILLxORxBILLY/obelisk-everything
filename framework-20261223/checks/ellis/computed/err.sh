#!/bin/bash
# growth, and how far it can be off: each third of the waves left out in turn
for f in "$@"; do n=$(wc -l < kin/$f); t=$((n/40)); g=$(awk -f kin.awk kin/$f | tail -1 | sed 's/growth \([0-9.]*\);.*/\1/'); l=""
for p in $(seq 0 $((t-1))); do x=$(awk -v p=$p '{if(int((NR-1)/40)!=p)print}' kin/$f | awk -f kin.awk | tail -1 | sed 's/growth \([0-9.]*\);.*/\1/'); l="$l $x"; done
echo "$f $n $g $l" | awk '{s=0; k=NF-3; for(i=4;i<=NF;i++)s+=($i-$3)^2; printf "%s: %d waves, growth %.2f +- %.2f\n",$1,$2,$3,(k>1)?sqrt(s*(k-1)/k):0}'; done
