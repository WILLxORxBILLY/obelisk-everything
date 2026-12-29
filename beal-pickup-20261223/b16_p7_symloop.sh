#!/bin/bash
for rnd in 1 2 3 4 5 6 7 8 9 10; do
  for m in "$@"; do python3 b16_p7_sample_sym.py $m 6 40 60 200 $((rnd*1000+m)) b16_p7_sample_sym.jsonl >> b16_p7_sample_sym.out 2>&1; done
done
