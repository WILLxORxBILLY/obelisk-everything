#!/bin/bash
# Writes X1 (text only; obelisk-lang decides every judgment).
cat > X1_unfold.obl <<'X'
# X1. A start of five items, all other to each other: it has no size. One act for each makes a row of four places. x0 to x4 the start; e0 to e3 are written down as read, and made below.
model Point {
  port [x0, x1, x2, x3, x4, e0, e1, e2, e3]
  compare = [[0,1,1,1,1,1,0,0,0], [1,0,1,1,1,1,1,0,0], [1,1,0,1,1,0,1,1,0], [1,1,1,0,1,0,0,1,1], [1,1,1,1,0,0,0,0,1],
             [1,1,0,0,0,0,1,0,0], [0,1,1,0,0,1,0,1,0], [0,0,1,1,0,0,1,0,1], [0,0,0,1,1,0,0,1,0]]
}
case all = [x0, x1, x2, x3, x4, e0, e1, e2, e3]
case row = [e0, e1, e2, e3]
case start = [x0, x1, x2, x3, x4]
read none = [0, 0, 0, 0, 0, 0, 0, 0, 0]
read nil = [0, 0, 0, 0]
# one act each
read r1 = other(compare(turn(x1, x0), all), compare(e0, all))
prove force(none, 0, r1, 0)
read r2 = other(compare(turn(x2, x1), all), compare(e1, all))
prove force(none, 0, r2, 0)
read r3 = other(compare(turn(x4, x3), all), compare(e3, all))
prove force(none, 0, r3, 0)
# they are a plain row: e0 is next to e1 only, e1 to e0 and e2 only
read p0 = [0, 1, 0, 0]
read r4 = other(compare(turn(x1, x0), row), p0)
prove force(nil, 0, r4, 0)
read p1 = [1, 0, 1, 0]
read r5 = other(compare(turn(x2, x1), row), p1)
prove force(nil, 0, r5, 0)
# the ends are silent to each other
read p3 = [0, 0, 1, 0]
read r6 = other(compare(turn(x4, x3), row), p3)
prove force(nil, 0, r6, 0)
# but the start is still there, and it is a hub: x0 is next to e0 and to x3, and x3 to e3
read h0 = [1, 0, 0, 0]
read r7 = other(compare(x0, row), h0)
prove force(nil, 0, r7, 0)
read h3 = [0, 0, 1, 1]
read r8 = other(compare(x3, row), h3)
prove force(nil, 0, r8, 0)
read five = [0, 0, 0, 0, 0]
read r9 = compare(x0, start)
refute force(five, 0, r9, 0)
X
