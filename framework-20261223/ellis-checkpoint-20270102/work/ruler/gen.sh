#!/bin/bash
# Writes R1 (text only; obelisk-lang decides every judgment). Two rulers that are alike inside: one from the start, one made in round 1.
cat > R1_two_rulers.obl <<'X'
# R1. A row of eight. The old ruler is r1, r2, r3, r4. The fresh one is t1, t2, t3, t4, made in round 1.
model Row {
  port [r1, r2, r3, r4, r5, r6, r7, r8]
  compare = [[0, 1, 0, 0, 0, 0, 0, 0], [1, 0, 1, 0, 0, 0, 0, 0], [0, 1, 0, 1, 0, 0, 0, 0], [0, 0, 1, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 1, 0, 0], [0, 0, 0, 0, 1, 0, 1, 0], [0, 0, 0, 0, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0, 1, 0]]
}
t1 = produce(r1, r2)
t2 = produce(r3, r4)
t3 = produce(r5, r6)
t4 = produce(r7, r8)
case old = [r1, r2, r3, r4]
case new = [t1, t2, t3, t4]
read none = [0, 0, 0, 0]
# inside, the two rulers answer in the same way
read d1 = other(compare(t1, new), compare(r1, old))
prove force(none, 0, d1, 0)
read d2 = other(compare(t2, new), compare(r2, old))
prove force(none, 0, d2, 0)
read d3 = other(compare(t3, new), compare(r3, old))
prove force(none, 0, d3, 0)
read d4 = other(compare(t4, new), compare(r4, old))
prove force(none, 0, d4, 0)
# but the fresh one reaches from r1 to r8: r1 is other to t1, and t4 to r8
case a = [t1]
case b = [r8]
read yes = [1]
read no = [0]
read e1 = other(compare(r1, a), yes)
prove force(no, 0, e1, 0)
read e2 = other(compare(t4, b), yes)
prove force(no, 0, e2, 0)
# and the old one has a shorter way now, of two links: r1, [r2, r3], r4
s = produce(r2, r3)
case c = [s]
case d = [r4]
read f1 = other(compare(r1, c), yes)
prove force(no, 0, f1, 0)
read f2 = other(compare(s, d), yes)
prove force(no, 0, f2, 0)
# r1 and r4 themselves are silent, so one link is not enough
read f3 = compare(r1, d)
prove force(no, 0, f3, 0)
X
