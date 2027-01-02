#!/bin/bash
# Writes U1, U2 and U3 (text only; obelisk-lang decides every judgment).
n=(); for i in $(seq 0 7); do n+=("p$((i&1))$((i>>1&1))$((i>>2&1))"); done
rows=""; for i in $(seq 0 7); do r=""; for j in $(seq 0 7); do d=$((i^j)); if [ $d = 1 ] || [ $d = 2 ] || [ $d = 4 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
{ echo "# U1. Places are items that stay. Places next to each other are other. At each place p of a cube four edges of a box begin: to the three places next to it, and to p itself one tick on."
  echo "# The comparison reads 1, 1, 1 and 0. So it tells the tick from the links, at every place."
  echo "model Cube {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "read want = [1, 1, 1, 0]"; echo "read none = [0, 0, 0, 0]"
  for i in $(seq 0 7); do echo "case e$i = [${n[$((i^1))]}, ${n[$((i^2))]}, ${n[$((i^4))]}, ${n[$i]}]"; echo "read r$i = other(compare(${n[$i]}, e$i), want)"; echo "prove force(none, 0, r$i, 0)"; done
} > U1_tick_is_told.obl
cat > U2_all_alike.obl <<'O'
# U2. The box with four edges alike. Its four edges, one after the other, go from p over a, b and c back to p itself. The places a, b, c are other places.
# Each of the four edges joins two that are other: no edge is a tick. Only all four together join a place to itself.
model Ring {
  port [p, a, b, c]
  compare = [[0,1,0,1], [1,0,1,0], [0,1,0,1], [1,0,1,0]]
}
case ring = [p, a, b, c]
read even = [0, 1, 0, 1]
read odd = [1, 0, 1, 0]
read none = [0, 0, 0, 0]
read d1 = other(compare(p, ring), even)
read d2 = other(compare(a, ring), odd)
read d3 = other(compare(b, ring), even)
read d4 = other(compare(c, ring), odd)
prove force(none, 0, d1, 0)
prove force(none, 0, d2, 0)
prove force(none, 0, d3, 0)
prove force(none, 0, d4, 0)
O
{ echo "# U3. The diagonals of a cube join two places that are silent to each other, and so the comparison of the two ends reads 0, as for a tick. But some third place tells the two ends apart: it is other to the one and silent to the other. Nothing does that for a place and itself."
  sed -n '/^model/,/^}/p' U1_tick_is_told.obl
  echo "read want = [1, 0]"; echo "read none = [0, 0]"; k=0
  for i in $(seq 0 7); do for d in 3 5 6 7; do j=$((i^d)); if [ $j -gt $i ]; then k=$((k+1)); case $d in 3) w=$((i^4));; 5) w=$((i^2));; *) w=$((i^1));; esac
    echo "case d$k = [${n[$i]}, ${n[$j]}]"; echo "read r$k = other(compare(${n[$w]}, d$k), want)"; echo "prove force(none, 0, r$k, 0)"; fi; done; done
} > U3_ends_told.obl
