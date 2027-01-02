#!/bin/bash
# Writes U1 (text only; obelisk-lang decides every judgment).
cat > U1_fallen.obl <<'X'
# U1. Out here: a row a, b, c, d. Inside: g and h, silent to all out here. f fell in; it was made out here, of a and b. k fell in instead, and it is f with g.
model Fallen {
  port [a, b, c, d, f, g, h, k]
  compare = [[0,1,0,0,1,0,0,1], [1,0,1,0,1,0,0,1], [0,1,0,1,1,0,0,1], [0,0,1,0,0,0,0,0], [1,1,1,0,0,0,0,0], [0,0,0,0,0,0,1,0], [0,0,0,0,0,1,0,1], [1,1,1,0,0,0,1,0]]
}
case all = [a, b, c, d, f, g, h, k]
case here = [a, b, c, d]
case inside = [g, h]
read none = [0, 0, 0, 0, 0, 0, 0, 0]
read nil = [0, 0, 0, 0]
read no = [0, 0]
# its two parts are still here. Made again, it reads as f does, to everything
read r1 = other(compare(turn(b, a), all), compare(f, all))
prove force(none, 0, r1, 0)
# what f turned out here can be turned back, by f made again
read r2 = other(compare(turn(turn(b, a), turn(f, c)), all), compare(c, all))
prove force(none, 0, r2, 0)
# out here nothing tells whether f or k fell in
read r3 = other(compare(k, here), compare(f, here))
prove force(nil, 0, r3, 0)
# nor do the things that they turned
read r4 = other(compare(turn(k, c), here), compare(turn(f, c), here))
prove force(nil, 0, r4, 0)
# inside it can be told
read r5 = other(compare(k, inside), compare(f, inside))
refute force(no, 0, r5, 0)
read r6 = other(compare(turn(k, c), inside), compare(turn(f, c), inside))
refute force(no, 0, r6, 0)
X
