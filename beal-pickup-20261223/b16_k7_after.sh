#!/bin/bash
while pgrep -f "b16_complete_jobs" > /dev/null || pgrep -f "b16_joint_highs.py 40 6" > /dev/null; do sleep 30; done
for m in 23 24 26 30 33 34 40 47; do echo "$m 7 44 44"; done | xargs -P 4 -L 1 sh -c 'timeout 3700 python3 b16_joint_highs.py $0 $1 $2 3600 $3 >> b16_complete.out 2>&1'
