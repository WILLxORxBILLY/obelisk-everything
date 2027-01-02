#!/bin/bash
# Writes S1, S2 and S3 (text only; obelisk-lang decides every judgment).
cat > S1_two_choices.obl <<'X'
# S1. A row of five places a, b, c, d, e. Two choices of places among the same things, with one table. And a region is read at its ends.
model Row {
  port [a, b, c, d, e]
  compare = [[0,1,0,0,0], [1,0,1,0,0], [0,1,0,1,0], [0,0,1,0,1], [0,0,0,1,0]]
}
case all = [a, b, c, d, e]
read none = [0, 0, 0, 0, 0]
# a and b are changed over by the turn by what they make
read r1 = other(compare(turn(turn(b, a), a), all), compare(b, all))
prove force(none, 0, r1, 0)
read r2 = other(compare(turn(turn(b, a), b), all), compare(a, all))
prove force(none, 0, r2, 0)
# the same turn sends c to a + b + c, and leaves d and e
read r3 = other(compare(turn(turn(b, a), c), all), compare(turn(c, turn(b, a)), all))
prove force(none, 0, r3, 0)
read r4 = other(compare(turn(turn(b, a), d), all), compare(d, all))
prove force(none, 0, r4, 0)
# the second choice b, a, a + b + c, d, e is a plain row too: the third is next to a and d, and silent to b and e
read p = [1, 0, 1, 1, 0]
read r5 = other(compare(turn(c, turn(b, a)), all), p)
prove force(none, 0, r5, 0)
# in the first choice that thing is the region a, b, c. It is read at its ends a and c and just outside at d, and is silent in its middle b
case middle = [b, e]
read nil = [0, 0]
read r6 = compare(turn(c, turn(b, a)), middle)
prove force(nil, 0, r6, 0)
# d with e is read somewhere, but a and b are far from it, and there it is silent
read r7 = compare(turn(e, d), all)
refute force(none, 0, r7, 0)
case away = [a, b]
read r8 = compare(turn(e, d), away)
prove force(nil, 0, r8, 0)
X
cat > S2_cube_to_row.obl <<'X'
# S2. The eight corners of a cube, next to each other along its twelve edges. Twelve acts, and the same things are a row of seven with one branch.
# a = 000, b = 100, c = 010, d = 110, e = 001, f = 101, g = 011, h = 111
model Cube {
  port [a, b, c, d, e, f, g, h]
  compare = [[0,1,1,0,1,0,0,0], [1,0,0,1,0,1,0,0], [1,0,0,1,0,0,1,0], [0,1,1,0,0,0,0,1], [1,0,0,0,0,1,1,0], [0,1,0,0,1,0,0,1], [0,0,1,0,1,0,0,1], [0,0,0,1,0,1,1,0]]
}
# the new choice: c, a by c, e, f, (d by a by c, e, f), (h by g, e, c, b', d), (g by h by g, e, c), b' = b by f, e
case row = [c, turn(c, a), e, f, turn(f, turn(e, turn(turn(c, a), d))), turn(d, turn(turn(e, turn(f, b)), turn(c, turn(e, turn(g, h))))), turn(turn(c, turn(e, turn(g, h))), g), turn(e, turn(f, b))]
read none = [0, 0, 0, 0, 0, 0, 0, 0]
read p1 = [0, 1, 0, 0, 0, 0, 0, 0]
read p2 = [1, 0, 1, 0, 0, 0, 0, 0]
read p3 = [0, 1, 0, 1, 0, 0, 0, 1]
read p4 = [0, 0, 1, 0, 1, 0, 0, 0]
read p5 = [0, 0, 0, 1, 0, 1, 0, 0]
read p6 = [0, 0, 0, 0, 1, 0, 1, 0]
read p7 = [0, 0, 0, 0, 0, 1, 0, 0]
read p8 = [0, 0, 1, 0, 0, 0, 0, 0]
read r1 = other(compare(c, row), p1)
read r2 = other(compare(turn(c, a), row), p2)
read r3 = other(compare(e, row), p3)
read r4 = other(compare(f, row), p4)
read r5 = other(compare(turn(f, turn(e, turn(turn(c, a), d))), row), p5)
read r6 = other(compare(turn(d, turn(turn(e, turn(f, b)), turn(c, turn(e, turn(g, h))))), row), p6)
read r7 = other(compare(turn(turn(c, turn(e, turn(g, h))), g), row), p7)
read r8 = other(compare(turn(e, turn(f, b)), row), p8)
prove force(none, 0, r1, 0)
prove force(none, 0, r2, 0)
prove force(none, 0, r3, 0)
prove force(none, 0, r4, 0)
prove force(none, 0, r5, 0)
prove force(none, 0, r6, 0)
prove force(none, 0, r7, 0)
prove force(none, 0, r8, 0)
X
# S3. A new place goes in by one act.
cat > S3_goes_in.obl <<'X'
# S3. A row a, b, c, d and a spare item s that is next to both ends of the link b - c. One act (c turned by s) puts s in between.
model Link {
  port [a, b, c, d, s]
  compare = [[0,1,0,0,0], [1,0,1,0,1], [0,1,0,1,1], [0,0,1,0,0], [0,1,1,0,0]]
}
# the new row: a, b, s, c by s, d
case row = [a, b, s, turn(s, c), d]
read none = [0, 0, 0, 0, 0]
read p1 = [0, 1, 0, 0, 0]
read p2 = [1, 0, 1, 0, 0]
read p3 = [0, 1, 0, 1, 0]
read p4 = [0, 0, 1, 0, 1]
read p5 = [0, 0, 0, 1, 0]
read r1 = other(compare(a, row), p1)
read r2 = other(compare(b, row), p2)
read r3 = other(compare(s, row), p3)
read r4 = other(compare(turn(s, c), row), p4)
read r5 = other(compare(d, row), p5)
prove force(none, 0, r1, 0)
prove force(none, 0, r2, 0)
prove force(none, 0, r3, 0)
prove force(none, 0, r4, 0)
prove force(none, 0, r5, 0)
X
