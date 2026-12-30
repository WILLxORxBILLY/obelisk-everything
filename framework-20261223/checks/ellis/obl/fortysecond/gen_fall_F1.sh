#!/bin/bash
# Writes F1 (text only; obelisk-lang decides every judgment). What a place in the net of three directions reads: its six neighbours, and no more.
cat > F1_six_neighbours.obl <<'X'
# F1. A place o with a neighbour on each side in three directions: e, w, n, s, u, d. One step further out lies f, next to e.
model Space {
  port [o, e, w, n, s, u, d, f]
  compare = [[0,1,1,1,1,1,1,0], [1,0,0,0,0,0,0,1], [1,0,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [0,1,0,0,0,0,0,0]]
}
case six = [e, w, n, s, u, d]
case far = [f]
read none = [0, 0, 0, 0, 0, 0]
read all = [1, 1, 1, 1, 1, 1]
read no = [0]
# o is other to all six
read a = other(compare(o, six), all)
prove force(none, 0, a, 0)
# the six are silent to each other: each counts by itself
read b1 = compare(e, six)
prove force(none, 0, b1, 0)
read b2 = compare(w, six)
prove force(none, 0, b2, 0)
read b3 = compare(n, six)
prove force(none, 0, b3, 0)
read b4 = compare(s, six)
prove force(none, 0, b4, 0)
read b5 = compare(u, six)
prove force(none, 0, b5, 0)
read b6 = compare(d, six)
prove force(none, 0, b6, 0)
# what lies two steps away is silent to o: it is not read
read c = compare(o, far)
prove force(no, 0, c, 0)
X
