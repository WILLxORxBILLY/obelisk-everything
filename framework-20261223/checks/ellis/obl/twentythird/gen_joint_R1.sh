#!/bin/bash
# Writes R1 (text only; obelisk-lang decides every judgment). Three sides, from the six start items of a cell (O1).
{ cat <<'X'
# R1. Three sides. Side i has xi and ji. The start: x1 - j1 - d - j2 - x2 in a row, and j3 at d. d is on all three sides.
model Six {
  port [x1, j1, d, j2, x2, j3]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 1, 0, 0, 0], [0, 1, 0, 1, 0, 1], [0, 0, 1, 0, 1, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0]]
}
n0 = other(j1, j1)
read zero = n0
X
n=0; fire(){ local p=$1; shift; for a in $@; do n=$((n+1)); echo "m$n = produce($p, $a)"; p=m$n; done; last=$p; }
echo "# firing makes x3, and the three edges jjx, jxj, xjj"
fire x1 j1 d j2 x2 j3 d j1 j2 d j3; x3=$last; fire x1 j1 d j2 x2; jjx=$last; fire j1 d j2 x2 j3 d j2; jxj=$last; fire x1 j1 d j2 j3 d j1; xjj=$last
see(){ local z=$(echo "$3" | sed 's/1/0/g'); echo "read w_$1_$2 = compare($1, $2)"; echo "read v_$1_$2 = [$3]"; echo "read g_$1_$2 = other(w_$1_$2, v_$1_$2)"; echo "read z_$1_$2 = [$z]"; echo "prove force(z_$1_$2, 0, g_$1_$2, 0)"; }
echo "# a record in which sides 1 and 2 share: d, x3 and jjx are silent to each other"
echo "case kept = [d, $x3, $jjx]"; for p in d $x3 $jjx; do see $p kept "0, 0, 0"; done
echo "# d with x3 taken off is xx on sides 1 and 2, and jjx with x3 taken off is jj. Neither is seen on side 3."
echo "xx = other(d, $x3)"; echo "jj = other($jjx, $x3)"; echo "case third = [$x3, j3]"; see xx third "0, 0"; see jj third "0, 0"
echo "case first = [x1, j1]"; echo "case second = [x2, j2]"; see xx first "0, 1"; see xx second "0, 1"; see jj first "1, 0"; see jj second "1, 0"
echo "# a record in which all three share: d and the three edges are silent to each other, and the loop is the place"
echo "case ghz = [d, $jjx, $jxj, $xjj]"; for p in d $jjx $jxj $xjj; do see $p ghz "0, 0, 0, 0"; done
echo "loop = other(other($jjx, $jxj), $xjj)"; echo "h = other(loop, d)"; echo "read rh = h"; echo "prove force(zero, 0, rh, 0)"
} > R1_three_sides.obl
