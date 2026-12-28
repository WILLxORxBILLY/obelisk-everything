#!/bin/bash
# Writes N1 (text only; obelisk-lang decides every judgment). The step of a whole cell. The cell is the one of T1.
{ cat <<'X'
# N1. The cell: places d, x1, x2, x3 and edges j1, j2, j3 (from d) and e12, e13, e23.
model Three {
  port [j1, x1, j2, x2, j3, x3]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 1, 0]]
}
n0 = other(j1, j1)
read zero = n0
d = other(other(x1, x2), x3)
y1 = produce(j1, x1)
y2 = produce(j2, x2)
y3 = produce(j3, x3)
k1 = produce(d, y1)
k2 = produce(d, y2)
e12 = produce(k1, y2)
e13 = produce(k1, y3)
e23 = produce(k2, y3)
# opposite edges fire
z1 = produce(j1, e23)
z2 = produce(j2, e13)
z3 = produce(j3, e12)
z4 = other(other(z1, z2), z3)
# the corners: the three edges that meet at a place
s0 = other(other(j1, j2), j3)
s1 = other(other(j1, e12), e13)
s2 = other(other(j2, e12), e23)
s3 = other(other(j3, e13), e23)
X
same(){ echo "$1 = other($2, $3)"; echo "read r_$1 = $1"; echo "prove force(zero, 0, r_$1, 0)"; }
echo "# the step takes the four places to the four corners"
for t in "d s1" "x1 s0" "x2 s3" "x3 s2"; do set -- $t; echo "t_$1 = turn(z1, $1)"; same a_$1 t_$1 $2; done
echo "# it exchanges the two edges that fired, and leaves the other four"
for t in "j1 e23" "e23 j1" "j2 j2" "j3 j3" "e12 e12" "e13 e13"; do set -- $t; echo "t_$1 = turn(z1, $1)"; same b_$1 t_$1 $2; done
echo "# whichever pair fires, the corner at d comes out"
echo "g2 = turn(z2, x2)"; same h2 g2 s0; echo "g3 = turn(z3, x3)"; same h3 g3 s0
echo "# the same step leads back"
for p in d j1; do echo "bb_$p = turn(z1, t_$p)"; same c_$p bb_$p $p; done
echo "# the twelve have three rows: faces, across, corners"
echo "case twelve = [d, x1, x2, x3, z1, z2, z3, z4, s0, s1, s2, s3]"; echo "read zeros = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"
for p in d x1 x2 x3 z1 z2 z3 z4 s0 s1 s2 s3; do echo "read w_$p = compare($p, twelve)"; done
for t in "x1 d" "x2 d" "x3 d" "z2 z1" "z3 z1" "z4 z1" "s1 s0" "s2 s0" "s3 s0"; do set -- $t; echo "read v_$1 = other(w_$1, w_$2)"; echo "prove force(zeros, 0, v_$1, 0)"; done
for t in "d z1" "d s0" "z1 s0"; do set -- $t; echo "read v_${1}_$2 = other(w_$1, w_$2)"; echo "refute force(zeros, 0, v_${1}_$2, 0)"; done
echo "# a wall (d) and the step (z1), three rounds: back. Two rounds: not back."
for p in d j1; do q=$p; for n in 1 2 3; do echo "o${n}_$p = turn(z1, $q)"; echo "q${n}_$p = turn(d, o${n}_$p)"; q=q${n}_$p; done; same m_$p q3_$p $p; done
echo "f2 = other(q2_j1, j1)"; echo "read r_f2 = f2"; echo "refute force(zero, 0, r_f2, 0)"
} > N1_step.obl
