#!/bin/bash
# Writes M1 (text only; obelisk-lang decides every judgment). The places read only the two ends of a way, and not which way it is.
cat > M1_ends_only.obl <<'X'
# M1. A square of places p, q, r, s with the links pq, qr, ps, sr. A place is other to its own links. A way is the sum of its links.
model Square {
  port [pq, x1, qr, x2, ps, x3, sr, x4]
  compare = [[0,1,0,0,0,0,0,0], [1,0,0,0,0,0,0,0], [0,0,0,1,0,0,0,0], [0,0,1,0,0,0,0,0], [0,0,0,0,0,1,0,0], [0,0,0,0,1,0,0,0], [0,0,0,0,0,0,0,1], [0,0,0,0,0,0,1,0]]
}
p = other(x1, x3)
q = other(x1, x2)
r = other(x2, x4)
s = other(x3, x4)
case places = [p, q, r, s]
case ends = [p, r]
case mid = [q, s]
read none = [0, 0, 0, 0]
read nil = [0, 0]
one = other(pq, qr)
two = other(ps, sr)
# the way by q and the way by s read the same at every place
read r1 = other(compare(one, places), compare(two, places))
prove force(none, 0, r1, 0)
# they are seen at their ends p and r
read r2 = compare(one, ends)
refute force(nil, 0, r2, 0)
# and not in between: q does not see the way that goes through it
read r3 = compare(one, mid)
prove force(nil, 0, r3, 0)
# half a way is seen at q
read r4 = compare(pq, mid)
refute force(nil, 0, r4, 0)
# both ways together are a ring, and no place sees it
read r5 = compare(other(one, two), places)
prove force(none, 0, r5, 0)
X
