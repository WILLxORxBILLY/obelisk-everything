#!/bin/bash
# Writes N1 (text only; obelisk-lang decides every judgment). The register's own step can be run backwards: the same turn twice leads back.
cat > N1_undo.obl <<'X'
# N1. A row a, b, c, d. A turn of y by x adds x to y if the two are other. The same turn again takes it away.
model Row {
  port [a, b, c, d]
  compare = [[0,1,0,0], [1,0,1,0], [0,1,0,1], [0,0,1,0]]
}
case all = [a, b, c, d]
read none = [0, 0, 0, 0]
# b is turned by a: it changes, and the same turn takes it back
y1 = turn(a, b)
read e1 = other(compare(y1, all), compare(b, all))
refute force(none, 0, e1, 0)
y2 = turn(a, y1)
read e2 = other(compare(y2, all), compare(b, all))
prove force(none, 0, e2, 0)
# two turns, one after the other, are undone in the other order
z1 = turn(c, y1)
z2 = turn(c, z1)
z3 = turn(a, z2)
read e3 = other(compare(z3, all), compare(b, all))
prove force(none, 0, e3, 0)
# what lies two steps away is not turned: news needs a link
w = turn(a, c)
read e4 = other(compare(w, all), compare(c, all))
prove force(none, 0, e4, 0)
v = turn(a, d)
read e5 = other(compare(v, all), compare(d, all))
prove force(none, 0, e5, 0)
X
