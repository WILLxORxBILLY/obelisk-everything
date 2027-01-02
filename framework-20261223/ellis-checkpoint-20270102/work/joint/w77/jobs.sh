#!/bin/bash
# three workers over the list of slices
ulimit -s unlimited
for p in 0 1 2; do ./maps.bin 8 $p 3 l8b 37 8 > l8b/log$p & done; wait
list=""; for s in 0 4 7 12 16 19; do for r in 250 200 300 150 100; do list="$list l8:13:$s:$r"; done; done; for s in 0 7 12 19; do for r in 250 200 150; do list="$list l8b:37:$s:$r"; done; done
printf "%s\n" $list | xargs -P 3 -I{} bash -c 'IFS=: read d y s r <<< "{}"; ./slice.bin $d 8 $y $s $r > tab/${d}_${s}_$r'
echo done > tab/done
