#!/bin/bash
# usage: b16_hunt_queue2.sh m K_first start_in_first K_last  (resumes K_first at a list index, then full K's)
m=$1; K0=$2; s0=$3; K1=$4
timeout 20000 python3 b16_hunt_pipeline.py $m $K0 12 90 3000 $s0 > /dev/null 2>> b16_hunt_m${m}.err
for K in $(seq $((K0 + 1)) $K1); do
  [ -f b16_hunt_found_m${m}.json ] && break
  timeout 20000 python3 b16_hunt_pipeline.py $m $K 12 90 > /dev/null 2>> b16_hunt_m${m}.err
done
