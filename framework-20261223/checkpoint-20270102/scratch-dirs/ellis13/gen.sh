#!/bin/bash
# Writes M1 (text only; obelisk-lang decides every judgment). Two cells that share a triangle. The first cell is the one of T1.
{ cat <<'X'
# M1. Two cells. The first: places d, x1, x2, x3 and edges j1, j2, j3 (from d) and e12, e13, e23. They share the triangle x1 x2 x3.
model Three {
  port [j1, x1, j2, x2, j3, x3]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 1, 0]]
}
n0 = other(j1, j1)
read zero = n0
d = other(other(x1, x2), x3)
case places = [d, x1, x2, x3]
read none = [0, 0, 0, 0]
y1 = produce(j1, x1)
y2 = produce(j2, x2)
y3 = produce(j3, x3)
k1 = produce(d, y1)
k2 = produce(d, y2)
e12 = produce(k1, y2)
e13 = produce(k1, y3)
e23 = produce(k2, y3)
# the edges of the second cell are made by firing: the place d with each edge at d
f1 = produce(d, j1)
f2 = produce(d, j2)
f3 = produce(d, j3)
X
same(){ echo "$1 = other($2, $3)"; echo "read r_$1 = $1"; echo "prove force(zero, 0, r_$1, 0)"; }
echo "# they join the same places"
for i in 1 2 3; do echo "read a$i = compare(j$i, places)"; echo "read b$i = compare(f$i, places)"; echo "read c$i = other(a$i, b$i)"; echo "prove force(none, 0, c$i, 0)"; done
echo "# they are silent to the edges that they meet in the second cell"
echo "case m1 = [f2, f3, e12, e13]"; echo "case m2 = [f1, f3, e12, e23]"; echo "case m3 = [f1, f2, e13, e23]"
for i in 1 2 3; do echo "read g$i = compare(f$i, m$i)"; echo "prove force(none, 0, g$i, 0)"; done
echo "# the loops are the same places as in the first cell"
for t in "1 2 12 3" "1 3 13 2" "2 3 23 1"; do set -- $t; echo "l$4 = other(other(f$1, f$2), e$3)"; same h$4 l$4 x$4; done
echo "l0 = other(other(e12, e13), e23)"; same h0 l0 d
echo "# the one bit: each new edge is other to the old one"
echo "read one = [1]"
for i in 1 2 3; do echo "case o$i = [j$i]"; echo "read p$i = compare(f$i, o$i)"; echo "read s$i = other(p$i, one)"; echo "read z1_$i = [0]"; echo "prove force(z1_$i, 0, s$i, 0)"; done
echo "# the second cell is the first one turned by d; the shared triangle stays; the same turn leads back"
for i in 1 2 3; do echo "t$i = turn(d, j$i)"; same u$i t$i f$i; echo "v$i = turn(d, f$i)"; same w$i v$i j$i; done
for e in 12 13 23; do echo "t$e = turn(d, e$e)"; same u$e t$e e$e; done
echo "# the order of two walls does not matter"
echo "aa = turn(x1, t1)"; echo "ab = turn(x1, j1)"; echo "ac = turn(d, ab)"; same ad aa ac
} > M1_two_cells.obl
