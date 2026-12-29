#!/bin/bash
# Writes Z1 (text only; obelisk-lang decides every judgment). What happens on one side changes nothing on a silent side.
cat > Z1_no_message.obl <<'X'
# Z1. Two sides, A and B, and two far probes. xa and ja on side A, xb and jb on side B. Nothing of A is other to anything of B.
model Sides {
  port [xa, ja, xb, jb]
  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]
}
case atB = [xb, jb]
read none = [0, 0]
# a joint item, x with x. Side A turns it by xa, by ja, or by both.
g = other(xa, xb)
g1 = turn(xa, g)
g2 = turn(ja, g)
g3 = turn(ja, turn(xa, g))
read r0 = compare(g, atB)
read r1 = other(compare(g1, atB), r0)
prove force(none, 0, r1, 0)
read r2 = other(compare(g2, atB), r0)
prove force(none, 0, r2, 0)
read r3 = other(compare(g3, atB), r0)
prove force(none, 0, r3, 0)
# side A did change something: its own part
case atA = [xa, ja]
read s2 = other(compare(g2, atA), compare(g, atA))
refute force(none, 0, s2, 0)
# and a turn by an item of side B itself does show there
g4 = turn(jb, g)
read r4 = other(compare(g4, atB), r0)
refute force(none, 0, r4, 0)
X
