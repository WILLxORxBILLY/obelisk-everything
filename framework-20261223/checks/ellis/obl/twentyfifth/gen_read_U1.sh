#!/bin/bash
# Writes U1 (text only; obelisk-lang decides every judgment). One pair: what the first, second and third round add.
cat > U1_what_a_round_adds.obl <<'X'
# U1. One pair, x and j. First by meaning, then with the sign (words X = x, Z = j, J = X Z).
model Pair {
  port [x, j]
  compare = [[0, 1], [1, 0]]
}
n0 = other(x, x)
read zero = n0
y = produce(x, j)
# round one adds a meaning: y is not x and not j
a1 = other(y, x)
read r1 = a1
refute force(zero, 0, r1, 0)
a2 = other(y, j)
read r2 = a2
refute force(zero, 0, r2, 0)
# round two adds none: [x, y] means j, and [j, y] means x
b1 = other(produce(x, y), j)
read r3 = b1
prove force(zero, 0, r3, 0)
b2 = other(produce(j, y), x)
read r4 = b2
prove force(zero, 0, r4, 0)
# with the sign. Round one: X Z and Z X mean J, with both signs.
word X = word("X")
word Z = word("Z")
word J = word("X", "Z")
s0 = enact(enact(X, Z), "sign")
s1 = enact(enact(Z, X), "sign")
read one = [s0, s1]
read both = [0, 1]
o1 = other(one, both)
read e1 = o1
read none = [0, 0]
prove force(none, 0, e1, 0)
# round two: X J and J X mean Z with both signs, and so do J Z and Z J for X. So minus Z and minus X are new.
t0 = enact(enact(X, J), "sign")
t1 = enact(enact(J, X), "sign")
t2 = enact(enact(J, Z), "sign")
t3 = enact(enact(Z, J), "sign")
read twoz = [t0, t1]
read twox = [t2, t3]
o2 = other(twoz, both)
read e2 = o2
prove force(none, 0, e2, 0)
o3 = other(twox, both)
read e3 = o3
prove force(none, 0, e3, 0)
X
