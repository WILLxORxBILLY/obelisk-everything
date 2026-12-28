#!/bin/bash
# Writes V1 (text only; obelisk-lang decides every judgment). A reader inside: turns on a probe, then a comparison.
cat > V1_reader_inside.obl <<'X'
# V1. x and j are other. w is silent to both, u is other to x only through j's side: compare(u, x) = 1, compare(u, j) = 0. e is other to nothing.
model Read {
  port [x, j, u, w, e]
  compare = [[0, 1, 1, 0, 0], [1, 0, 0, 0, 0], [1, 0, 0, 0, 0], [0, 0, 0, 0, 0], [0, 0, 0, 0, 0]]
}
case all = [x, j, u, w, e]
read none = [0, 0, 0, 0, 0]
# the probe u: x acts and then j, or j acts and then x
a1 = turn(j, turn(x, u))
a2 = turn(x, turn(j, u))
read d1 = other(compare(a1, all), compare(a2, all))
# the two orders leave two results, and items tell them apart
refute force(none, 0, d1, 0)
# j as probe tells it too
b1 = turn(j, turn(x, j))
b2 = turn(x, turn(j, j))
read d2 = other(compare(b1, all), compare(b2, all))
refute force(none, 0, d2, 0)
# a probe that neither maker is other to tells nothing
c1 = turn(j, turn(x, w))
c2 = turn(x, turn(j, w))
read d3 = other(compare(c1, all), compare(c2, all))
prove force(none, 0, d3, 0)
# one turn changes the probe, and the same turn again brings it back
s1 = turn(x, u)
read d4 = other(compare(s1, all), compare(u, all))
refute force(none, 0, d4, 0)
s2 = turn(x, turn(x, u))
read d5 = other(compare(s2, all), compare(u, all))
prove force(none, 0, d5, 0)
X
cat > V2_the_minus.obl <<'X'
# V2. The minus. J = X Z and its opposite K = Z X. Every word that is compared with J and with K answers the same: it swaps with both freely, or with both with a minus.
model Pair {
  port [x, j]
  compare = [[0, 1], [1, 0]]
}
word I = word("I")
word X = word("X")
word Z = word("Z")
J = enact(X, Z)
K = enact(Z, X)
# J and K are opposite
s0 = enact(J, "sign")
s1 = enact(K, "sign")
read two = [s0, s1]
read both = [0, 1]
read none2 = [0, 0]
read d0 = other(two, both)
prove force(none2, 0, d0, 0)
# compare = do the two orders differ in sign?
jx = other(enact(enact(J, X), "sign"), enact(enact(X, J), "sign"))
kx = other(enact(enact(K, X), "sign"), enact(enact(X, K), "sign"))
jz = other(enact(enact(J, Z), "sign"), enact(enact(Z, J), "sign"))
kz = other(enact(enact(K, Z), "sign"), enact(enact(Z, K), "sign"))
jj = other(enact(enact(J, J), "sign"), enact(enact(J, J), "sign"))
kj = other(enact(enact(K, J), "sign"), enact(enact(J, K), "sign"))
read withj = [jx, jz, jj]
read withk = [kx, kz, kj]
read none3 = [0, 0, 0]
read d1 = other(withj, withk)
prove force(none3, 0, d1, 0)
# and these answers are not all silent
read d2 = other(withj, none3)
refute force(none3, 0, d2, 0)
X
