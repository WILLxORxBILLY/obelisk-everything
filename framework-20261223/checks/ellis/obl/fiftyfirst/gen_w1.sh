#!/bin/bash
# Writes W1 (text only; obelisk-lang decides every judgment). By turns every thing goes over into every other.
cat > W1_all_alike.obl <<'X'
# W1. A row a, b, c, d, and beside it a row p, q, r. turn(x, y) is y turned by x.
model Rows {
  port [a, b, c, d, p, q, r]
  compare = [[0,1,0,0,0,0,0], [1,0,1,0,0,0,0], [0,1,0,1,0,0,0], [0,0,1,0,0,0,0], [0,0,0,0,0,1,0], [0,0,0,0,1,0,1], [0,0,0,0,0,1,0]]
}
case all = [a, b, c, d, p, q, r]
read none = [0, 0, 0, 0, 0, 0, 0]
# b turned by a and then by b reads as a. So nothing that is kept tells b from a
y1 = turn(b, turn(a, b))
read r1 = other(compare(y1, all), compare(a, all))
prove force(none, 0, r1, 0)
# and on along the row: a goes over into b, b into c, c into d
y2 = turn(a, turn(b, a))
y3 = turn(b, turn(c, y2))
y4 = turn(c, turn(d, y3))
read r2 = other(compare(y4, all), compare(d, all))
prove force(none, 0, r2, 0)
# a and d do not read the same at the start
read r3 = other(compare(a, all), compare(d, all))
refute force(none, 0, r3, 0)
# into a larger thing as well
read r4 = other(compare(turn(d, turn(c, turn(b, a))), all), compare(other(other(other(a, b), c), d), all))
prove force(none, 0, r4, 0)
# p and r together are silent to everything, and no turn changes them
s = other(p, r)
read r5 = compare(s, all)
prove force(none, 0, r5, 0)
read r6 = other(compare(turn(q, s), all), compare(s, all))
prove force(none, 0, r6, 0)
# but neither p nor r alone is
read r7 = compare(p, all)
refute force(none, 0, r7, 0)
X
