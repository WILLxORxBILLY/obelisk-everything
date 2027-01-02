#!/bin/sh
# usage: dscan2.sh LISTFILE LOG: try D with 4 gates for each direction in LISTFILE (300 s each); record every success
cd /tmp/claude-0/s/105217169109/scratchpad/mc
while read I A D; do
  r=$(timeout 300 python3 one.py 6 $D 4 d25_109_a$A.json || echo timeout)
  echo "a=$A index=$I: $r" >> $2
done < $1
echo done >> $2
