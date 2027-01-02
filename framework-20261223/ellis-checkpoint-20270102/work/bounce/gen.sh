#!/bin/bash
# Writes X1 (text only; obelisk-lang decides every judgment).
n=(a p1 p2 b q1 q2 c r1 r2 d s1 s2); rows=""
for i in $(seq 0 11); do r=""; for j in $(seq 0 11); do d=$(( (i-j+12) % 12 )); if [ $d = 1 ] || [ $d = 11 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
{ echo "# X1. The upper face of a seam cube. Its four links have taken in pairs: a - p1 - p2 - b - q1 - q2 - c - r1 - r2 - d - s1 - s2 - a."
  echo "# From below, the coarse part reads the four old places. Each is a new end turned by its pair: b turned by p2 and p1, and so round. They still read as the old square: other to the next, silent across."
  echo "model Face {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  A="turn(s1, turn(s2, a))"; B="turn(p1, turn(p2, b))"; C="turn(q1, turn(q2, c))"; D="turn(r1, turn(r2, d))"
  echo "case old = [$A, $B, $C, $D]"; echo "read none = [0, 0, 0, 0]"; echo "read even = [0, 1, 0, 1]"; echo "read odd = [1, 0, 1, 0]"
  echo "read d1 = other(compare($A, old), even)"; echo "prove force(none, 0, d1, 0)"
  echo "read d2 = other(compare($B, old), odd)"; echo "prove force(none, 0, d2, 0)"
  echo "read d3 = other(compare($C, old), even)"; echo "prove force(none, 0, d3, 0)"
  echo "read d4 = other(compare($D, old), odd)"; echo "prove force(none, 0, d4, 0)"
} > X1_seam_face.obl
