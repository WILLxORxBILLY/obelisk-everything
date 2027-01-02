#!/bin/bash
ulimit -s unlimited; cd "$(dirname "$0")"
for a in 0 2 9; do for b in 0 1 2 9; do for c in 0 1 2 9; do echo 1$a$b$c; done; done; done | xargs -P 3 -I{} bash -c './who.bin {} 1 > map/m{} 2>&1'
echo done > map/done
