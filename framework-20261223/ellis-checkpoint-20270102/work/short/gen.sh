#!/bin/bash
# Writes O1 (text only; obelisk-lang decides every judgment). A whole cell from six start items: a place d, its three edges j1, j2, j3, and the places x1, x2 at the far ends of two of them.
{ cat <<'X'
# O1. The start: x1 - j1 - d - j2 - x2 in a row, and j3 at d. A dash = other. Nothing else is supplied.
model Six {
  port [x1, j1, d, j2, x2, j3]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 1, 0, 0, 0], [0, 1, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0]]
}
n0 = other(j1, j1)
read zero = n0
X
n=0; fire(){ local p=$1; shift; for a in $@; do n=$((n+1)); echo "m$n = produce($p, $a)"; p=m$n; done; last=$p; }
echo "# firing makes the fourth place and the other three edges"
fire x1 j1 d j2 x2 j3 d j1 j2 d j3; x3=$last; fire x1 j1 d j2 x2; e12=$last; fire j1 d j2 x2 j3 d j2; e13=$last; fire x1 j1 d j2 j3 d j1; e23=$last
see(){ echo "read w_$1 = compare($1, places)"; echo "read v_$1 = [$2]"; echo "read g_$1 = other(w_$1, v_$1)"; echo "prove force(none, 0, g_$1, 0)"; }
echo "# four places, silent to each other"
echo "case places = [d, x1, x2, $x3]"; echo "read none = [0, 0, 0, 0]"; for p in d x1 x2 $x3; do see $p "0, 0, 0, 0"; done
echo "# six edges, one for each pair of places"
see j1 "1, 1, 0, 0"; see j2 "1, 0, 1, 0"; see j3 "1, 0, 0, 1"; see $e12 "0, 1, 1, 0"; see $e13 "0, 1, 0, 1"; see $e23 "0, 0, 1, 1"
echo "# the law: each loop is the place opposite"
k=0; for t in "$e12 $e13 $e23 d" "j2 j3 $e23 x1" "j1 j3 $e13 x2" "j1 j2 $e12 $x3"; do set -- $t; echo "l$k = other(other($1, $2), $3)"; echo "h$k = other(l$k, $4)"; echo "read r$k = h$k"; echo "prove force(zero, 0, r$k, 0)"; k=$((k+1)); done
echo "# the step: two opposite edges fire, and the place d goes to a corner"
echo "z = produce(j1, $e23)"; echo "t = turn(z, d)"; echo "s = other(other(j1, $e12), $e13)"; echo "u = other(t, s)"; echo "read ru = u"; echo "prove force(zero, 0, ru, 0)"
} > O1_one_start.obl
