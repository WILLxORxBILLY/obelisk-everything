#!/bin/bash
# Writes P1 (text only; obelisk-lang decides every judgment). By comparing, a tick and a link of one strip cannot be told apart.
cat > P1_tick_or_link.obl <<'X'
# P1. Two places a and b, each at two ticks: a0, b0, b1, a1. a0-b0 and a1-b1 are links, a0-a1 and b0-b1 are ticks. Each is other to its two neighbours in this ring.
model Strip {
  port [a0, b0, b1, a1]
  compare = [[0,1,0,1], [1,0,1,0], [0,1,0,1], [1,0,1,0]]
}
case ring = [a0, b0, b1, a1]
# the same ring, turned by one: now every link stands where a tick stood
case turned = [b0, b1, a1, a0]
read none = [0, 0, 0, 0]
read r1 = other(compare(a0, ring), compare(b0, turned))
prove force(none, 0, r1, 0)
read r2 = other(compare(b0, ring), compare(b1, turned))
prove force(none, 0, r2, 0)
read r3 = other(compare(b1, ring), compare(a1, turned))
prove force(none, 0, r3, 0)
read r4 = other(compare(a1, ring), compare(a0, turned))
prove force(none, 0, r4, 0)
# the turns go over as well: the turn along a link reads as the turn along a tick
read r5 = other(compare(turn(a0, b0), ring), compare(turn(b0, b1), turned))
prove force(none, 0, r5, 0)
# but the ring is not blind to what is linked and what is not
read r6 = other(compare(a0, ring), compare(a0, turned))
refute force(none, 0, r6, 0)
X
