#!/bin/bash
# Writes M1 (text only; obelisk-lang decides every judgment).
n=(x a p1 p2 b); rows=""
for i in 0 1 2 3 4; do r=""; for j in 0 1 2 3 4; do d=$(( i-j )); if [ $d = 1 ] || [ $d = -1 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
{ echo "# M1. A link a - b whose pair p1, p2 waits. A thing x is at a, and before the cut it is turned by a."
  echo "# Does the waiting pair know of that? news = x before, x after. p1 reads the act. p2 and b do not. The old place, b turned by p2 and p1, reads it too, as a neighbour of a must."
  echo "model Wait {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case news = [x, turn(a, x)]"; echo "read none = [0, 0]"; echo "read heard = [0, 1]"
  echo "read d1 = other(compare(p1, news), heard)"; echo "prove force(none, 0, d1, 0)"
  echo "read d2 = other(compare(p2, news), none)"; echo "prove force(none, 0, d2, 0)"
  echo "read d3 = other(compare(b, news), none)"; echo "prove force(none, 0, d3, 0)"
  echo "read d4 = other(compare(turn(p1, turn(p2, b)), news), heard)"; echo "prove force(none, 0, d4, 0)"
} > M1_waiting_pair.obl
