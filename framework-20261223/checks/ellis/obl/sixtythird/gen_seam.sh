#!/bin/bash
# Writes Q1 and Q2 (text only; obelisk-lang decides every judgment).
cat > Q1_round_one_cell.obl <<'X'
# Q1. The least closed sheet: round one cell. The four corners a, b, c, d are all next to each other. e and f are places outside: e is next to a, b, c, and f to c and d.
# w, x, y, z are the four spare items for a, b, c, d. One act for each corner: a by w, b by x, c by y, d by z.
model Cell {
  port [a, b, c, d, e, f, w, x, y, z]
  compare = [[0,1,1,1,1,0,1,0,0,0], [1,0,1,1,1,0,1,1,0,0], [1,1,0,1,1,1,1,1,1,0], [1,1,1,0,0,1,1,1,1,1], [1,1,1,0,0,0,0,0,0,0], [0,0,1,1,0,0,0,0,0,0], [1,1,1,1,0,0,0,1,1,1], [0,1,1,1,0,0,1,0,1,1], [0,0,1,1,0,0,1,1,0,1], [0,0,0,1,0,0,1,1,1,0]]
}
# the new net: the outer cell, the inner cell w, x, y, z, and e, f
case net = [turn(w, a), turn(x, b), turn(y, c), turn(z, d), w, x, y, z, e, f]
read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
# outer corners: next to each other, to their own inner corner, and to the inner corners of those after them
read p1 = [0, 1, 1, 1, 1, 1, 1, 1, 1, 0]
read p2 = [1, 0, 1, 1, 0, 1, 1, 1, 1, 0]
read p3 = [1, 1, 0, 1, 0, 0, 1, 1, 1, 1]
read p4 = [1, 1, 1, 0, 0, 0, 0, 1, 0, 1]
# inner corners: next to each other, to their own outer corner and to those before it, and to nothing outside
read p5 = [1, 0, 0, 0, 0, 1, 1, 1, 0, 0]
read p6 = [1, 1, 0, 0, 1, 0, 1, 1, 0, 0]
read p7 = [1, 1, 1, 0, 1, 1, 0, 1, 0, 0]
read p8 = [1, 1, 1, 1, 1, 1, 1, 0, 0, 0]
read p9 = [1, 1, 1, 0, 0, 0, 0, 0, 0, 0]
read p10 = [0, 0, 1, 1, 0, 0, 0, 0, 0, 0]
read r1 = other(compare(turn(w, a), net), p1)
read r2 = other(compare(turn(x, b), net), p2)
read r3 = other(compare(turn(y, c), net), p3)
read r4 = other(compare(turn(z, d), net), p4)
read r5 = other(compare(w, net), p5)
read r6 = other(compare(x, net), p6)
read r7 = other(compare(y, net), p7)
read r8 = other(compare(z, net), p8)
read r9 = other(compare(e, net), p9)
read r10 = other(compare(f, net), p10)
prove force(none, 0, r1, 0)
prove force(none, 0, r2, 0)
prove force(none, 0, r3, 0)
prove force(none, 0, r4, 0)
prove force(none, 0, r5, 0)
prove force(none, 0, r6, 0)
prove force(none, 0, r7, 0)
prove force(none, 0, r8, 0)
prove force(none, 0, r9, 0)
prove force(none, 0, r10, 0)
X
cat > Q2_no_rim.obl <<'X'
# Q2. A sheet with a rim. The old place A is o turned by i. c is next to both halves and is not cut. d is next to o only. A reads d, but not c.
model Rim {
  port [o, i, c, d]
  compare = [[0,1,1,1], [1,0,1,0], [1,1,0,1], [1,0,1,0]]
}
case round = [c, d]
read want = [1, 1]
read got = [0, 1]
read none = [0, 0]
read r1 = compare(turn(i, o), round)
read r2 = other(r1, want)
read r3 = other(r1, got)
refute force(none, 0, r2, 0)
prove force(none, 0, r3, 0)
X
