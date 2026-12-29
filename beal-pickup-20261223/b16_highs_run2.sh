#!/bin/bash
for K in 6 7 8 10 12; do
  for m in 34 41 24 31 26 33 40 47 23 30; do
    timeout 1300 python3 b16_joint_highs.py $m $K $((2*K+2)) 1200
  done
done
