#!/bin/bash
# Writes C1 (text only; obelisk-lang decides every judgment). The law reads meanings: it cannot see how many acts went into a thing.
cat > C1_count_unread.obl <<'X'
# C1. A row a, b, c, d. The things below are made with more and more acts, and mean the same as a.
model Row {
  port [a, b, c, d]
  compare = [[0,1,0,0], [1,0,1,0], [0,1,0,1], [0,0,1,0]]
}
case all = [a, b, c, d]
read none = [0, 0, 0, 0]
# two acts more
x = other(other(a, b), b)
read r1 = other(compare(x, all), compare(a, all))
prove force(none, 0, r1, 0)
# four acts more
y = other(other(other(other(a, b), c), b), c)
read r2 = other(compare(y, all), compare(a, all))
prove force(none, 0, r2, 0)
# nothing that is made with it, or turned by it, tells them apart
read r3 = other(compare(turn(x, b), all), compare(turn(a, b), all))
prove force(none, 0, r3, 0)
read r4 = other(compare(turn(b, y), all), compare(turn(b, a), all))
prove force(none, 0, r4, 0)
read r5 = other(compare(other(y, d), all), compare(other(a, d), all))
prove force(none, 0, r5, 0)
# one act more is seen here, but as another meaning, and not as a count
read r6 = other(compare(other(a, b), all), compare(a, all))
refute force(none, 0, r6, 0)
X
