#!/bin/bash
for K in 5 6 7 8 10; do
  for m in 34 41 24 26 31 33 38 40 45 47 52 54 23 30; do
    timeout 900 python3 b16_joint_highs.py $m $K $((2*K+2)) 600
  done
done
