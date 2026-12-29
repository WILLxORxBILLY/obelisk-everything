#!/bin/bash
# section 23: joint search over the open lengths, several window sizes
for K in 5 6 7 8; do
  for m in 34 41 24 31 38 45 52 26 33 40 47 54 23 30; do
    e=$((2*K + 2))
    timeout 700 python3 b16_joint.py $m $K $e 300 $K
  done
done
