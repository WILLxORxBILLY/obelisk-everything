#!/bin/bash
# Writes E1 (text only; obelisk-lang decides every judgment). The law of the register does not count.
cat > E1_law_by_twos.obl <<'X'
# E1. x and [[x, j], j]. Their counts are (1, 0) and (1, 2), and the counted comparison of the two is 2.
model Pair {
  port [x, j]
  compare = [[0, 1], [1, 0]]
}
case all = [x, j]
read none = [0, 0]
z = produce(produce(x, j), j)
# by yes or no z answers as x does
read d1 = other(compare(z, all), compare(x, all))
prove force(none, 0, d1, 0)
# so x and z are silent: the turn of one by the other changes nothing
t = turn(x, z)
read d2 = other(compare(t, all), compare(z, all))
prove force(none, 0, d2, 0)
# and the same turn twice leads back, for a thing that is changed by it
y1 = turn(x, j)
read d3 = other(compare(y1, all), compare(j, all))
refute force(none, 0, d3, 0)
y2 = turn(x, y1)
read d4 = other(compare(y2, all), compare(j, all))
prove force(none, 0, d4, 0)
X
