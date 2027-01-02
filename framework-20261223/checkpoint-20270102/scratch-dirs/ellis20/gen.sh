#!/bin/bash
# Writes B1 (text only; obelisk-lang decides every judgment). Bell's four products: two items on one pair, two on another.
cat > B1_bell.obl <<'X'
# B1. Two pairs, silent to each other. One side reads a or c, the other side reads b or d. On each side the two are other.
model TwoPairs {
  port [a, c, b, d]
  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]
}
ab = other(a, b)
ad = other(a, d)
cb = other(c, b)
cd = other(c, d)
case four = [ab, ad, cb, cd]
read none = [0, 0, 0, 0]
# each product is silent to one other product, and other to two. So at most two of the four are kept in one record.
read w1 = compare(ab, four)
read v1 = [0, 1, 1, 0]
read d1 = other(w1, v1)
prove force(none, 0, d1, 0)
read w2 = compare(ad, four)
read v2 = [1, 0, 0, 1]
read d2 = other(w2, v2)
prove force(none, 0, d2, 0)
read w3 = compare(cb, four)
read v3 = [1, 0, 0, 1]
read d3 = other(w3, v3)
prove force(none, 0, d3, 0)
read w4 = compare(cd, four)
read v4 = [0, 1, 1, 0]
read d4 = other(w4, v4)
prove force(none, 0, d4, 0)
# the two that are silent to each other make the same item as the other two
n0 = other(a, a)
read zero = n0
one = other(ab, cd)
two = other(ad, cb)
same = other(one, two)
read rs = same
prove force(zero, 0, rs, 0)
X
