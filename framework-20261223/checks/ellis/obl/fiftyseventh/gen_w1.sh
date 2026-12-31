#!/bin/bash
# Writes W1 (text only; obelisk-lang decides every judgment).
cat > W1_half.obl <<'X'
# W1. One swing across the edge. o1, o2: two questions to the half out here, other to each other. i1, i2: the same inside. j1 = o1 with i1, j2 = o2 with i2: the record that both halves share.
model Edge {
  port [o1, o2, i1, i2, j1, j2]
  compare = [[0,1,0,0,0,1], [1,0,0,0,1,0], [0,0,0,1,0,1], [0,0,1,0,1,0], [0,1,0,1,0,0], [1,0,1,0,0,0]]
}
case all = [o1, o2, i1, i2, j1, j2]
case out = [o1, o2]
case inside = [i1, i2]
case joint = [j1, j2]
read none = [0, 0, 0, 0, 0, 0]
read nil = [0, 0]
# j1 is what o1 and i1 make together: it reads as both
read r1 = other(compare(j1, all), other(compare(o1, all), compare(i1, all)))
prove force(none, 0, r1, 0)
# the two halves are silent to each other: no message goes across
read r2 = compare(o1, inside)
prove force(nil, 0, r2, 0)
# the shared record is one whole: its two are silent to each other, so both can stand at once
read r3 = compare(j1, joint)
prove force(nil, 0, r3, 0)
# but each question to the half out here is other to the shared record. So out here none has a standing answer
read r4 = compare(o1, joint)
refute force(nil, 0, r4, 0)
read r5 = compare(o2, joint)
refute force(nil, 0, r5, 0)
read r6 = compare(turn(o2, o1), joint)
refute force(nil, 0, r6, 0)
# the same holds inside
read r7 = compare(i1, joint)
refute force(nil, 0, r7, 0)
X
