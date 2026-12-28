#!/bin/bash
# Writes Y1 (text only; obelisk-lang decides every judgment). Three letters and their i, one item that cannot serve all, and the agreement that is passed on.
cat > Y1_one_i.obl <<'X'
# Y1. Words on two cells. The three letters of the first cell: XI, ZI and JJ. J on the second cell is the i: IJ.
model Row {
  port [J0, W0, J1, W1, J2, W2, J3, W3]
  compare = [[0, 1, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0]]
}
word A = word("XI")
word B = word("ZI")
word C = word("JJ")
word K = word("IJ")
word D = word("JX")
read none3 = [0, 0, 0]
# each letter is readable: it squares to plus one
a2 = enact(enact(A, A), "sign")
b2 = enact(enact(B, B), "sign")
c2 = enact(enact(C, C), "sign")
read squares = [a2, b2, c2]
prove force(none3, 0, squares, 0)
# read in order and in the opposite order: opposite signs
f = enact(enact(enact(A, B), C), "sign")
g = enact(enact(enact(C, B), A), "sign")
read order = [other(f, g)]
read none1 = [0]
refute force(none1, 0, order, 0)
# the product squares to minus one: it is an i
p = enact(enact(A, B), C)
i2 = enact(enact(p, p), "sign")
read isq = [i2]
refute force(none1, 0, isq, 0)
# one item cannot be the i for all: D is charged and other to K, and K D squares to minus one
kd = enact(K, D)
k2 = enact(enact(kd, kd), "sign")
read ksq = [k2]
refute force(none1, 0, ksq, 0)
# four laboratories in a row. What neighbours read adds up to the agreement of the two ends.
n0 = other(J0, J0)
read zero = n0
s = other(other(other(J0, J1), other(J1, J2)), other(J2, J3))
h = other(s, other(J0, J3))
read r1 = h
prove force(zero, 0, r1, 0)
# leave one link out, and it does not
s2 = other(other(J0, J1), other(J2, J3))
h2 = other(s2, other(J0, J3))
read r2 = h2
refute force(zero, 0, r2, 0)
X
