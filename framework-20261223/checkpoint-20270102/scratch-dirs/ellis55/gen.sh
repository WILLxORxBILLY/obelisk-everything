#!/bin/bash
# Writes V1 (text only; obelisk-lang decides every judgment). Two shells of six places, one outside the other. Nothing that compares marks one of them as the edge.
cat > V1_no_mark.obl <<'X'
# V1. Shells of six places and eight triangles: n and s, e and w, u and d stand opposite. N S E W U D is the next shell. Each place is other to four in its shell, and to its own next one.
model Two {
  port [n, s, e, w, u, d, N, S, E, W, U, D]
  compare = [[0,0,1,1,1,1,1,0,0,0,0,0], [0,0,1,1,1,1,0,1,0,0,0,0], [1,1,0,0,1,1,0,0,1,0,0,0], [1,1,0,0,1,1,0,0,0,1,0,0], [1,1,1,1,0,0,0,0,0,0,1,0], [1,1,1,1,0,0,0,0,0,0,0,1],
             [1,0,0,0,0,0,0,0,1,1,1,1], [0,1,0,0,0,0,0,0,1,1,1,1], [0,0,1,0,0,0,1,1,0,0,1,1], [0,0,0,1,0,0,1,1,0,0,1,1], [0,0,0,0,1,0,1,1,1,1,0,0], [0,0,0,0,0,1,1,1,1,1,0,0]]
}
case both = [n, s, e, w, u, d, N, S, E, W, U, D]
# the same places with the two shells changed over
case over = [N, S, E, W, U, D, n, s, e, w, u, d]
read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
# each place reads its two shells as its next one reads them, changed over
read r1 = other(compare(n, both), compare(N, over))
prove force(none, 0, r1, 0)
read r2 = other(compare(e, both), compare(E, over))
prove force(none, 0, r2, 0)
read r3 = other(compare(u, both), compare(U, over))
prove force(none, 0, r3, 0)
# so do the things that turns make: n turned by its next one, and the other way round
read r4 = other(compare(turn(N, n), both), compare(turn(n, N), over))
prove force(none, 0, r4, 0)
read r5 = other(compare(turn(e, turn(U, u)), both), compare(turn(E, turn(u, U)), over))
prove force(none, 0, r5, 0)
# a place and its next one are other, whatever the length between them is said to be
case next = [N, S]
read nil = [0, 0]
read r6 = compare(n, next)
refute force(nil, 0, r6, 0)
# but the two shells are not one: n and N do not read the same
read r7 = other(compare(n, both), compare(N, both))
refute force(none, 0, r7, 0)
X
