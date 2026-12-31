#!/bin/bash
# Writes P1 (text only; obelisk-lang decides every judgment).
cat > P1_act_on_two_scales.obl <<'X'
# P1. A row of nine places, a1 to a9, and beside it, silent to it, a row of three: p, q, r. The regions A = a1 a2 a3, B = a4 a5 a6, C = a7 a8 a9 are the coarse places.
# Does the act of B on A do on the coarse row just what the act of q on p does on a row of single places?
model Two {
  port [a1, a2, a3, a4, a5, a6, a7, a8, a9, p, q, r]
  compare = [[0,1,0,0,0,0,0,0,0,0,0,0], [1,0,1,0,0,0,0,0,0,0,0,0], [0,1,0,1,0,0,0,0,0,0,0,0], [0,0,1,0,1,0,0,0,0,0,0,0], [0,0,0,1,0,1,0,0,0,0,0,0], [0,0,0,0,1,0,1,0,0,0,0,0], [0,0,0,0,0,1,0,1,0,0,0,0], [0,0,0,0,0,0,1,0,1,0,0,0], [0,0,0,0,0,0,0,1,0,0,0,0], [0,0,0,0,0,0,0,0,0,0,1,0], [0,0,0,0,0,0,0,0,0,1,0,1], [0,0,0,0,0,0,0,0,0,0,1,0]]
}
case coarse = [turn(a3, turn(a2, a1)), turn(a6, turn(a5, a4)), turn(a9, turn(a8, a7))]
case single = [p, q, r]
case fine = [a1, a2, a3, a4, a5, a6, a7, a8, a9]
read none = [0, 0, 0]
read none9 = [0, 0, 0, 0, 0, 0, 0, 0, 0]
# the three regions read each other as three places do
read r1 = other(compare(turn(a3, turn(a2, a1)), coarse), compare(p, single))
prove force(none, 0, r1, 0)
read r2 = other(compare(turn(a6, turn(a5, a4)), coarse), compare(q, single))
prove force(none, 0, r2, 0)
read r3 = other(compare(turn(a9, turn(a8, a7)), coarse), compare(r, single))
prove force(none, 0, r3, 0)
# A turned by B reads as p turned by q
read r4 = other(compare(turn(turn(a6, turn(a5, a4)), turn(a3, turn(a2, a1))), coarse), compare(turn(q, p), single))
prove force(none, 0, r4, 0)
# and that one coarse act is three fine ones: A turned by a4, then a5, then a6
read r5 = other(compare(turn(turn(a6, turn(a5, a4)), turn(a3, turn(a2, a1))), fine), compare(turn(a6, turn(a5, turn(a4, turn(a3, turn(a2, a1))))), fine))
prove force(none9, 0, r5, 0)
# it is not nothing: A turned by B is not A
read r6 = other(compare(turn(turn(a6, turn(a5, a4)), turn(a3, turn(a2, a1))), coarse), compare(turn(a3, turn(a2, a1)), coarse))
refute force(none, 0, r6, 0)
X
