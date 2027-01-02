#!/bin/bash
ulimit -s unlimited; cd "$(dirname "$0")"; T="4,4,4,99,0,0,1 / 4,4,4,99,0,0,2 4,2,2,1,0,0,1 4,2,2,1,0,0,2 4,4,2,1,1,0,1 12,2,2,1,0,0,1"
for w in 7 1099 8; do ./cheap.bin all$w $w $T > cost/c$w; done; echo done > cost/done
