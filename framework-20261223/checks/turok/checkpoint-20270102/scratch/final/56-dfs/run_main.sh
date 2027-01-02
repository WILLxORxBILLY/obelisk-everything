#!/bin/sh
# Main pair, each pattern split into 400 parts by the classes at dimension 3; each finished part leaves a .done file, so
# a restart resumes with the unfinished parts.  4 parts at a time; the two patterns alternate.
cd "$(dirname "$0")"
M=400
for i in $(seq 0 $((M-1))); do for p in d6+d6+d6+d6+e7+e7 d4+d4+d4+d4+d8+d8+d10; do
  [ -f main2/$p.$i.done ] || echo "$p $i"; done; done | xargs -P 4 -n 2 sh -c './dfs $0.frame $0.bin main2/$0.$1.codes $1 '$M' > main2/$0.$1.json 2> main2/$0.$1.err && touch main2/$0.$1.done'
echo finished
