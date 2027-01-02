#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment).
n=(x a p1 p2 b); rows=""
for i in 0 1 2 3 4; do r=""; for j in 0 1 2 3 4; do d=$(( i-j )); if [ $d = 1 ] || [ $d = -1 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
new="turn(p1, turn(p2, b))"
{ echo "# S1. A cut takes itself back. The link a - b takes in the pair p1, p2: b is now read as b turned by p2 and p1."
  echo "# 1: the cut is something, b reads otherwise to a, p1, p2 and itself. 2: the two turns again, the last first, give b as before, to all. 3: in the other order they do not. 4: the pair is still there and reads as before."
  echo "model Back {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case all = [x, a, p1, p2, b]"; echo "read none = [0, 0, 0, 0, 0]"; echo "read was = [0, 0, 0, 1, 0]"; echo "read cut = [0, 1, 1, 0, 1]"; echo "read half = [0, 0, 1, 1, 1]"; echo "read pair = [0, 1, 0, 1, 0]"
  echo "read d1 = other(compare($new, all), cut)"; echo "prove force(none, 0, d1, 0)"
  echo "read d2 = other(compare(turn(p2, turn(p1, $new)), all), was)"; echo "prove force(none, 0, d2, 0)"
  echo "read d3 = other(compare(turn(p1, turn(p2, $new)), all), half)"; echo "prove force(none, 0, d3, 0)"
  echo "read d4 = other(compare(p1, all), pair)"; echo "prove force(none, 0, d4, 0)"
} > S1_cut_back.obl
