#!/bin/sh
# Finer split of the main pair.  Part i of modulus 400 (dimension-3 classes with visiting number = i mod 400) is the union of
# parts i+400t (t=0..9) of modulus 4000, since the visiting order is fixed.  Parts finished at modulus 400 (main2/*.done) are
# skipped; the rest run at modulus 4000 into main3/, each finished piece leaving a .done file.  4 pieces at a time.
cd "$(dirname "$0")"
for i in $(seq 0 399); do for p in d6+d6+d6+d6+e7+e7 d4+d4+d4+d4+d8+d8+d10; do
  [ -f main2/$p.$i.done ] && continue
  for t in 0 1 2 3 4 5 6 7 8 9; do j=$((i+400*t)); [ -f main3/$p.$j.done ] || echo "$p $j"; done
done; done | xargs -P 4 -n 2 sh -c './dfs $0.frame $0.bin main3/$0.$1.codes $1 4000 > main3/$0.$1.json 2> main3/$0.$1.err && touch main3/$0.$1.done'
echo finished
