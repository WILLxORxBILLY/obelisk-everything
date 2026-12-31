#!/bin/bash
# Writes K1 (text only; obelisk-lang decides every judgment).
{ echo "# K1. What makes a body one kind: the table of who is other to whom. The body is u, v, w. u and v are silent to each other, and both are other to w. p comes from outside and is other to u and v."
  echo "# 1 to 3: p turns all three. Each part reads the other parts as before. 4: p turns u only. Then u reads v, w and its old self as other: the table is broken."
  echo "model Kind {"; echo "  port [p, u, v, w]"; echo "  compare = [[0,1,1,0], [1,0,0,1], [1,0,0,1], [0,1,1,0]]"; echo "}"
  echo "case old = [u, v, w]"; echo "case hit = [turn(p, u), turn(p, v), turn(p, w)]"
  echo "read none = [0, 0, 0]"; echo "read ends = [0, 0, 1]"; echo "read mid = [1, 1, 0]"; echo "read broken = [1, 1, 1]"
  i=1; for x in "turn(p, u), hit|ends" "turn(p, v), hit|ends" "turn(p, w), hit|mid" "turn(p, u), old|broken"; do
    echo "read d$i = other(compare(${x%|*}), ${x#*|})"; echo "prove force(none, 0, d$i, 0)"; i=$((i+1)); done
} > K1_kind.obl
