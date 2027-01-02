#!/bin/bash
# Writes C1 (text only; obelisk-lang decides every judgment).
n=(x a r1 r2 p1 p2 b); rows=""
for i in 0 1 2 3 4 5 6; do r=""; for j in 0 1 2 3 4 5 6; do d=$(( i-j )); if [ $d = 1 ] || [ $d = -1 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
P="turn(r1, turn(r2, p1))"
{ echo "# C1. A link a - b is cut twice. First it takes in p1, p2. Then its first third takes in r1, r2. All wait from the start."
  echo "# A thing x is at a and is turned by a. news = x before, x after. Who on that link reads the act?"
  echo "# Before any cut: b, read through all that wait. After the first cut: p1, read through r1 and r2, and not p2. After the second: r1, and not r2 and not p1. It is one each time."
  echo "model Twice {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case news = [x, turn(a, x)]"; echo "read none = [0, 0]"; echo "read heard = [0, 1]"
  i=1; for pair in "turn(r1, turn(r2, turn(p1, turn(p2, b))))|heard" "$P|heard" "p2|none" "r1|heard" "r2|none" "p1|none"; do
    echo "read d$i = other(compare(${pair%|*}, news), ${pair#*|})"; echo "prove force(none, 0, d$i, 0)"; i=$((i+1)); done
} > C1_cut_twice.obl
