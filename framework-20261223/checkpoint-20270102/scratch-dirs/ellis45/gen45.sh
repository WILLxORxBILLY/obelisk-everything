#!/bin/bash
# Writes R1 (text only; obelisk-lang decides every judgment). A new place on an edge: the two halves together read as the whole edge did.
cat > R1_cut.obl <<'X'
# R1. An edge between the places p and q has the charge j. A new place m cuts it into two edges with the charges a (p to m) and b (m to q). A place is other to its own edges.
model Cut {
  port [j, xj, a, xa, b, xb, c, xc]
  compare = [[0,1,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [0,0,0,1,0,0,0,0], [0,0,1,0,0,0,0,0], [0,0,0,0,0,1,0,0], [0,0,0,0,1,0,0,0], [0,0,0,0,0,0,0,1], [0,0,0,0,0,0,1,0]]
}
# before the cut: p and q with j, and one more edge c from q to r
p = other(xj, xa)
q = other(other(xj, xb), xc)
m = other(xa, xb)
r = xc
case places = [p, m, q, r]
read none = [0, 0, 0, 0]
halves = other(a, b)
# all places read the two halves together as they read the whole edge
read whole = compare(j, places)
read both = compare(halves, places)
prove force(none, 0, other(whole, both), 0)
# the new place does not see the two halves together
case new = [m]
read zero = [0]
read seen = compare(halves, new)
prove force(zero, 0, seen, 0)
# but it sees each half alone
read s1 = compare(a, new)
refute force(zero, 0, s1, 0)
read s2 = compare(b, new)
refute force(zero, 0, s2, 0)
# one half alone does not read as the whole
read h1 = compare(a, places)
refute force(none, 0, other(whole, h1), 0)
read h2 = compare(b, places)
refute force(none, 0, other(whole, h2), 0)
X
