#!/bin/bash
# Writes C1 (text only; obelisk-lang decides every judgment). By twos and by fours.
cat > C1_twos_and_fours.obl <<'X'
# C1. The turn by J, again and again. The meaning is back after two turns. The word is back after four.
model Pair {
  port [x, j]
  compare = [[0, 1], [1, 0]]
}
n0 = other(x, x)
read zero = n0
# meaning: turn x by j twice
a = other(turn(j, turn(j, x)), x)
read r1 = a
prove force(zero, 0, r1, 0)
b = other(turn(j, x), x)
read r2 = b
refute force(zero, 0, r2, 0)
# words: J = X Z squares to minus one, and X is other to it
word X = word("X")
word J = word("X", "Z")
w1 = enact(J, X)
w2 = enact(J, w1)
w3 = enact(J, w2)
w4 = enact(J, w3)
sx = enact(X, "sign")
s2 = enact(w2, "sign")
s4 = enact(w4, "sign")
read twice = [other(s2, sx)]
read four = [other(s4, sx)]
read none = [0]
refute force(none, 0, twice, 0)
prove force(none, 0, four, 0)
X
