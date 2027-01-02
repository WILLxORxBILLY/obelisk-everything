#!/bin/bash
# closed grids: does depth bring pieces again? And the old parts must not change
S=/tmp/claude-0/s/918595366302/scratchpad
cd "$S/joint/w85" || exit 1
export PATH="$S/lean/lean-4.15.0-linux/bin:$PATH"
perl -0p fix4.pl ../place/rows.lean > rows4.lean || exit 1
lean -c k4.c rows4.lean < /dev/null 2>&1 | grep -A6 error | head -30
leanc -O3 k4.c -o rows4.bin || exit 1
ulimit -s unlimited
(for n in 6 8 10 12 14; do ./rows4.bin closed 3 $n 20 3; done > c3.log) &
(for n in 6 8 10 12 14 16; do ./rows4.bin closed 3 $n 10 8; done > c8.log) &
(./rows4.bin room 3 12 20; ./rows4.bin room 1 10 20) > old.log &
wait
cat c3.log c8.log
grep -F -x -f old.log ../place/room.log | wc -l
