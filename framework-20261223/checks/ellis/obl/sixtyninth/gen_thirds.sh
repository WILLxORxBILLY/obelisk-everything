#!/bin/bash
# Writes W1 (text only; obelisk-lang decides every judgment).
n=(); for i in $(seq 0 7); do n+=("p$((i&1))$((i>>1&1))$((i>>2&1))"); done; n+=(z x)
rows=""; for i in $(seq 0 9); do r=""; for j in $(seq 0 9); do v=0
  if [ $i -lt 8 ] && [ $j -lt 8 ]; then d=$((i^j)); if [ $d = 1 ] || [ $d = 2 ] || [ $d = 4 ]; then v=1; fi; fi
  case "$i,$j" in 0,8|8,0|1,8|8,1|8,9|9,8) v=1;; esac; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
{ echo "# W1. A pair goes in on one link of a cube, by two acts. b = p000 and c = p100 are linked. z and x are spare. z is other to b, c and x, and x to z only."
  echo "# c is turned by z and then by x. The new end is no longer other to b, but to x. So there is the row b - z - x - c'. All six other places read c' as they read c."
  echo "model Cube {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case rest = [p010, p110, p001, p101, p011, p111]"; echo "case row = [p000, z, x]"; echo "read none6 = [0, 0, 0, 0, 0, 0]"; echo "read none3 = [0, 0, 0]"
  echo "# the six others: before and after"
  echo "read before = compare(p100, rest)"; echo "read after = compare(turn(x, turn(z, p100)), rest)"; echo "read d1 = other(before, after)"; echo "prove force(none6, 0, d1, 0)"
  echo "# the new end: silent to b and z, other to x"
  echo "read end = [0, 0, 1]"; echo "read d2 = other(compare(turn(x, turn(z, p100)), row), end)"; echo "prove force(none3, 0, d2, 0)"
  echo "# z is next to b and x, x is next to z"
  echo "read zr = [1, 0, 1]"; echo "read d3 = other(compare(z, row), zr)"; echo "prove force(none3, 0, d3, 0)"
  echo "read xr = [0, 1, 0]"; echo "read d4 = other(compare(x, row), xr)"; echo "prove force(none3, 0, d4, 0)"
  echo "# z and x are silent to all six others"
  echo "read d5 = compare(z, rest)"; echo "prove force(none6, 0, d5, 0)"; echo "read d6 = compare(x, rest)"; echo "prove force(none6, 0, d6, 0)"
} > W1_pair_on_a_cube.obl
