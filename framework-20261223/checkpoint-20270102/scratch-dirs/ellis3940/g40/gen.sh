#!/bin/bash
# Writes K1 (text only; obelisk-lang decides every judgment). A clock in a crowd answers itself as a clock alone does.
cat > K1_same_clock.obl <<'X'
# K1. The clock u, y stands alone. The clock v, z has four more items round it, c1 to c4, all other to v.
model Two {
  port [u, y, v, z, c1, c2, c3, c4]
  compare = [[0,1,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [0,0,0,1,1,1,1,1], [0,0,1,0,0,0,0,0], [0,0,1,0,0,0,0,0], [0,0,1,0,0,0,0,0], [0,0,1,0,0,0,0,0], [0,0,1,0,0,0,0,0]]
}
# two ticks of each
a1 = produce(u, y)
a2 = produce(a1, y)
b1 = produce(v, z)
b2 = produce(b1, z)
case one = [u, y, a1, a2]
case two = [v, z, b1, b2]
read none = [0, 0, 0, 0]
read four = [1, 1, 1, 1]
# inside, the two clocks answer alike
read d1 = other(compare(u, one), compare(v, two))
prove force(none, 0, d1, 0)
read d2 = other(compare(y, one), compare(z, two))
prove force(none, 0, d2, 0)
read d3 = other(compare(a1, one), compare(b1, two))
prove force(none, 0, d3, 0)
read d4 = other(compare(a2, one), compare(b2, two))
prove force(none, 0, d4, 0)
# but the crowd is there: v is other to all four, and u to none of them
case more = [c1, c2, c3, c4]
read e1 = compare(u, more)
prove force(none, 0, e1, 0)
read e2 = other(compare(v, more), four)
prove force(none, 0, e2, 0)
X
