#!/bin/bash
# Writes O1 (text only; obelisk-lang decides every judgment).
cat > O1_things_and_net.obl <<'X'
# O1. A row of places a, b, c, d, a spare item s next to b and c, and a clock h with its partner y, silent to all places. The place s goes in between b and c by one act (c turned by s).
model Both {
  port [a, b, c, d, s, h, y]
  compare = [[0,1,0,0,0,0,0], [1,0,1,0,1,0,0], [0,1,0,1,1,0,0], [0,0,1,0,0,0,0], [0,1,1,0,0,0,0], [0,0,0,0,0,0,1], [0,0,0,0,0,1,0]]
}
case before = [a, b, c, d]
case after = [a, b, s, turn(s, c), d]
case clock = [h, y]
read none4 = [0, 0, 0, 0]
read none5 = [0, 0, 0, 0, 0]
read none2 = [0, 0]
# the clock and its next tick read no place, before and after
read r1 = compare(h, before)
prove force(none4, 0, r1, 0)
read r2 = compare(h, after)
prove force(none5, 0, r2, 0)
read r3 = compare(turn(y, h), after)
prove force(none5, 0, r3, 0)
# and the tick itself is the same tick: nothing that a place does reaches it
read r4 = other(compare(turn(y, h), clock), compare(turn(y, turn(turn(s, c), h)), clock))
prove force(none2, 0, r4, 0)
# but a place does read the change of the net: b read c before, and does not read the new c
read r5 = other(compare(c, before), compare(turn(s, c), before))
refute force(none4, 0, r5, 0)
X
