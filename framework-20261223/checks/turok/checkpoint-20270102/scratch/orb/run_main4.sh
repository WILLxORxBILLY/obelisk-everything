#!/bin/sh
# Finest split of the main pair.  Piece j (modulus 4000 at dimension 3) = the union of its 10 sub-pieces at dimension 4
# (SPLIT4="s 10", s = 0..9), since the visiting order is fixed (checked on part 76: 100 sub-pieces give identical codes).
# Skips parts done in main2 and pieces done in main3; each finished sub-piece leaves a .done file.  4 at a time.
cd "$(dirname "$0")"
for i in $(seq 0 399); do for p in d6+d6+d6+d6+e7+e7 d4+d4+d4+d4+d8+d8+d10; do
  [ -f main2/$p.$i.done ] && continue
  for t in 0 1 2 3 4 5 6 7 8 9; do j=$((i+400*t)); [ -f main3/$p.$j.done ] && continue
    for s in 0 1 2 3 4 5 6 7 8 9; do [ -f main4/$p.$j.$s.done ] || echo "$p $j $s"; done; done
done; done | xargs -P 4 -n 3 sh -c 'SPLIT4="$2 10" ./dfs4 $0.frame $0.bin main4/$0.$1.$2.codes $1 4000 > main4/$0.$1.$2.json 2> main4/$0.$1.$2.err && touch main4/$0.$1.$2.done'
echo finished
