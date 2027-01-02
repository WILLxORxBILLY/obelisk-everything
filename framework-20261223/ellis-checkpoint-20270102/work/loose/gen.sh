#!/bin/bash
# Writes V1 (text only; obelisk-lang decides every judgment).
n=(); for i in $(seq 0 7); do n+=("p$((i&1))$((i>>1&1))$((i>>2&1))"); done
rows=""; for i in $(seq 0 7); do r=""; for j in $(seq 0 7); do d=$((i^j)); if [ $d = 1 ] || [ $d = 2 ] || [ $d = 4 ]; then v=1; else v=0; fi; r+="${r:+,}$v"; done; rows+="${rows:+, }[$r]"; done
{ echo "# V1. The five cells of a cube can be read from the comparison. Its eight places fall into two sets of four. In each set all are silent to each other: that is the middle cell."
  echo "# Each place of the other set is other to three of these four: with them it makes a corner cell. It is silent to the fourth, the one across the whole cube. So no cell needs that link."
  echo "model Cube {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case middle = [p000, p110, p101, p011]"; echo "read none = [0, 0, 0, 0]"
  k=0; for x in p000 p110 p101 p011; do k=$((k+1)); echo "read m$k = compare($x, middle)"; echo "prove force(none, 0, m$k, 0)"; done
  k=0; for x in "p111 0,1,1,1" "p001 1,0,1,1" "p010 1,1,0,1" "p100 1,1,1,0"; do set -- $x; k=$((k+1)); echo "read w$k = [$(echo $2 | sed 's/,/, /g')]"; echo "read c$k = other(compare($1, middle), w$k)"; echo "prove force(none, 0, c$k, 0)"; done
} > V1_five_cells.obl
