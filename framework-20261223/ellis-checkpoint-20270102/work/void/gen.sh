#!/bin/bash
# Writes Y1 (text only; obelisk-lang decides every judgment).
cat > Y1_new_place.obl <<'X'
# Y1. Places a, b, c, d in a row, each other to the next. Things x and y, other to each other, silent to all places. p is what the neighbours a and b make.
model Places {
  port [a, b, c, d, x, y, p]
  compare = [[0,1,0,0,0,0,1], [1,0,1,0,0,0,1], [0,1,0,1,0,0,1], [0,0,1,0,0,0,0], [0,0,0,0,0,1,0], [0,0,0,0,1,0,0], [1,1,1,0,0,0,0]]
}
case all = [a, b, c, d, x, y, p]
case things = [x, y]
case two = [a, b]
case far = [c, d]
read none = [0, 0, 0, 0, 0, 0, 0]
read nil = [0, 0]
read one = [1, 1]
read first = [1, 0]
# the turn of a by b makes p
read r1 = other(compare(turn(b, a), all), compare(p, all))
prove force(none, 0, r1, 0)
# p is silent to all things: it is a place again
read r2 = compare(turn(b, a), things)
prove force(nil, 0, r2, 0)
# p is next to both
read r3 = other(compare(turn(b, a), two), one)
prove force(nil, 0, r3, 0)
# but it is next to c as well, and not to d: a short cut from a to c, and not a place in between
read r4 = other(compare(turn(b, a), far), first)
prove force(nil, 0, r4, 0)
# places can act: a and b are other. Things cannot act on places
read r5 = compare(a, two)
refute force(nil, 0, r5, 0)
read r6 = compare(x, two)
prove force(nil, 0, r6, 0)
X
