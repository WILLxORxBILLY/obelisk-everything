#!/bin/bash
# usage: b16_hunt_queue.sh m K_from K_to   (stops at the first partner found)
m=$1
for K in $(seq $2 $3); do
  timeout 7000 python3 b16_hunt_pipeline.py $m $K 12 90 > /dev/null 2>> b16_hunt_m${m}.err
  if [ -f b16_hunt_found_m${m}.json ]; then break; fi
done
