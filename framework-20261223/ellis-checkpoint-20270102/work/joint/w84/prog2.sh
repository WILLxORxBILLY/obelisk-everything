#!/bin/bash
# larger pasts, side by side
cd /tmp/claude-0/s/918595366302/scratchpad/joint/w84 || exit 1
ulimit -s unlimited
(time timeout 80 ./readers.bin gap 12) > w_gap3.log 2>&1 &
(time timeout 80 ./readers.bin gap 14) > w_gap4.log 2>&1 &
wait
cat w_gap3.log w_gap4.log
