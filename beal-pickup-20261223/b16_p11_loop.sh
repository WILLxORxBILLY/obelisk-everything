#!/bin/bash
# section 25: cycle the p = 11 symmetric sampler over lengths the symmetric law allows
for rnd in 1 2 3 4 5 6 7 8; do
  for m in $@; do python3 b16_p11_sample_sym.py $m 5 16 60 150 $((rnd*1000+m)) b16_p11_sample_sym.jsonl >> b16_p11_sample_sym.out 2>&1; done
done
