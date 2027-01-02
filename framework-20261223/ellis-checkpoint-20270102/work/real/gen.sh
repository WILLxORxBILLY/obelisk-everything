#!/bin/bash
# Writes X1 (text only; obelisk-lang decides every judgment). Two separate starts, and what they keep.
cat > X1_two_sources.obl <<'X'
# X1. Source one: pairs a and b, and an item J1 with its partner W1. Source two: pairs d and c, and J2 with its partner W2. Nothing of one is other to anything of two.
model Two {
  port [xa, ja, xb, jb, J1, W1, xd, jd, xc, jc, J2, W2]
  compare = [[0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0]]
}
n0 = other(xa, xa)
read zero = n0
# kept by source one, by source two, and read by the middle (b with d)
k1 = other(xa, xb)
k2 = other(ja, jb)
k3 = other(xd, xc)
k4 = other(jd, jc)
k5 = other(xb, xd)
k6 = other(jb, jd)
case kept = [k1, k2, k3, k4, k5, k6, J1, J2]
# the two ends read with their own item: J1 with xa, and J2 with xc. Together that is J1 and J2, and xa and xc.
e1 = other(J1, xa)
e2 = other(J2, xc)
both = other(e1, e2)
jj = other(J1, J2)
ends = other(xa, xc)
h = other(both, other(jj, ends))
read r1 = h
prove force(zero, 0, r1, 0)
# xa and xc is known in the middle: it is the sum of k1, k5 and k3
g = other(other(k1, k5), other(k3, ends))
read r2 = g
prove force(zero, 0, r2, 0)
# J1 and J2 is not nothing, and W2 is other to it
read r3 = jj
refute force(zero, 0, r3, 0)
case two = [jj]
read none1 = [0]
read w = compare(W2, two)
refute force(none1, 0, w, 0)
# but W2 is silent to all six kept words, so none of them, and no sum of them, is J1 and J2
case six = [k1, k2, k3, k4, k5, k6]
read v = compare(W2, six)
read none6 = [0, 0, 0, 0, 0, 0]
prove force(none6, 0, v, 0)
# with one item J1 for both ends, nothing is left over
f = other(other(J1, xa), other(J1, xc))
read r4 = other(f, ends)
prove force(zero, 0, r4, 0)
X
