#!/bin/sh
cd /tmp/claude-0/s/105217169109/scratchpad/mc
while read I A D; do
  r=$(timeout 90 python3 one.py 6 $D 3 d25_1_a$A.json || echo timeout)
  echo "a=$A index=$I: $r"
  case "$r" in SAT*) echo "FOUND $I $A";; esac
done < d1.txt
