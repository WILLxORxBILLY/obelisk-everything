#!/bin/bash
# Writes Q1 (text only; obelisk-lang decides every judgment). Two that are other cannot act at one beat without an order; two that are silent can.
cat > Q1_taking_turns.obl <<'X'
# Q1. A row a, b, c, d. turn(x, y) is y turned by x.
model Row {
  port [a, b, c, d]
  compare = [[0,1,0,0], [1,0,1,0], [0,1,0,1], [0,0,1,0]]
}
case all = [a, b, c, d]
read none = [0, 0, 0, 0]
# a and c are silent to each other. Both turn b: the order does not matter
read r1 = other(compare(turn(a, turn(c, b)), all), compare(turn(c, turn(a, b)), all))
prove force(none, 0, r1, 0)
# b and c are other. Both turn d: the order does matter
read r2 = other(compare(turn(b, turn(c, d)), all), compare(turn(c, turn(b, d)), all))
refute force(none, 0, r2, 0)
# so does it if they turn each other: b by c first, or c by b first
read r3 = other(compare(turn(c, b), all), compare(b, all))
refute force(none, 0, r3, 0)
read r4 = other(compare(turn(turn(c, b), c), all), compare(turn(b, c), all))
refute force(none, 0, r4, 0)
# but in either order what comes out is made of the same: b and c together are there both times
read r5 = other(compare(turn(c, b), all), compare(turn(b, c), all))
prove force(none, 0, r5, 0)
X
