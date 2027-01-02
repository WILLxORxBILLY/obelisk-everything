#!/bin/bash
# Writes T1 (text only; obelisk-lang decides every judgment). Three charge planes, each with j and x.
{ cat <<'X'
# T1. Three charge planes and one joint item. The start: j and x on each plane, and d = x on all three.
model Three {
  port [j1, x1, j2, x2, j3, x3]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 1, 0]]
}
n0 = other(j1, j1)
read zero = n0
# the four places: d, and x on each plane. They are silent to each other and add to nothing.
d = other(other(x1, x2), x3)
case places = [d, x1, x2, x3]
read none = [0, 0, 0, 0]
all = other(other(d, x1), other(x2, x3))
read rall = all
prove force(zero, 0, rall, 0)
X
for p in d x1 x2 x3; do echo "read s_$p = compare($p, places)"; echo "prove force(none, 0, s_$p, 0)"; done
echo "# six edges. Three are in the start. The other three are made by firing (produce), from d and the start."
echo "y1 = produce(j1, x1)"; echo "y2 = produce(j2, x2)"; echo "y3 = produce(j3, x3)"
echo "k1 = produce(d, y1)"; echo "k2 = produce(d, y2)"; echo "e12 = produce(k1, y2)"; echo "e13 = produce(k1, y3)"; echo "e23 = produce(k2, y3)"
i=0; for t in "j1 1100" "j2 1010" "j3 1001" "e12 0110" "e13 0101" "e23 0011"; do set -- $t; echo "read c_$1 = compare($1, places)"; echo "read w_$1 = [${2:0:1}, ${2:1:1}, ${2:2:1}, ${2:3:1}]"; echo "read g_$1 = other(c_$1, w_$1)"; echo "prove force(none, 0, g_$1, 0)"; done
echo "# edges that meet are silent to each other; opposite edges are other"
echo "case edges = [j1, j2, j3, e12, e13, e23]"; echo "read six = [0, 0, 0, 0, 0, 0]"
for t in "j1 000001" "j2 000010" "j3 000100" "e12 001000" "e13 010000" "e23 100000"; do set -- $t; w=$2; echo "read m_$1 = compare($1, edges)"; echo "read v_$1 = [${w:0:1}, ${w:1:1}, ${w:2:1}, ${w:3:1}, ${w:4:1}, ${w:5:1}]"; echo "read h_$1 = other(m_$1, v_$1)"; echo "prove force(six, 0, h_$1, 0)"; done
echo "# each triangle adds up to the place opposite"
for t in "t0 e12 e13 e23 d" "t1 j2 j3 e23 x1" "t2 j1 j3 e13 x2" "t3 j1 j2 e12 x3"; do set -- $t; echo "$1 = other(other($2, $3), $4)"; echo "z_$1 = other($1, $5)"; echo "read l_$1 = z_$1"; echo "prove force(zero, 0, l_$1, 0)"; done
echo "# each place is the sum of its three loops"
for t in "d t1 t2 t3" "x1 t0 t2 t3" "x2 t0 t1 t3" "x3 t0 t1 t2"; do set -- $t; echo "a_$1 = other(other($2, $3), $4)"; echo "b_$1 = other(a_$1, $1)"; echo "read f_$1 = b_$1"; echo "prove force(zero, 0, f_$1, 0)"; done
} > T1_three_planes.obl
