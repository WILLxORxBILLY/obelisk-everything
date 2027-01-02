#!/bin/sh
# try D with 4 gates for each direction a of hyperplane 109; stop at the first success
cd /tmp/claude-0/s/105217169109/scratchpad/mc
while read I A D; do
  r=$(timeout 150 python3 one.py 6 $D 4 d25_109_a$A.json || echo timeout)
  echo "a=$A index=$I: $r"
  case "$r" in SAT*) echo "FOUND $I $A"; exit 0;; esac
done < d109.txt
