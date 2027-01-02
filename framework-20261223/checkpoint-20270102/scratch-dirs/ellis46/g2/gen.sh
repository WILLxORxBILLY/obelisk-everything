#!/bin/bash
# Writes K1 (text only; obelisk-lang decides every judgment). A tick of a clock reads just as an edge does.
cat > K1_tick.obl <<'X'
# K1. Four places in a row, p q r s, and a clock: a thing h with its partner y. A tick makes the next thing of the clock, from h and y.
model Clock {
  port [p, q, r, s, h, y]
  compare = [[0,1,0,0,0,0], [1,0,1,0,0,0], [0,1,0,1,0,0], [0,0,1,0,0,0], [0,0,0,0,0,1], [0,0,0,0,1,0]]
}
case all = [p, q, r, s, h, y]
case places = [p, q, r, s]
read none = [0, 0, 0, 0, 0, 0]
read no = [0, 0, 0, 0]
read zero = [0]
read one = [1]
case qq = [q]
case hh = [h]
h1 = turn(y, h)
h2 = turn(y, h1)
# an edge: p is other to q
read edge = compare(p, qq)
prove force(zero, 0, other(edge, one), 0)
# a tick: the next thing is other to the one before
read tick = compare(h1, hh)
prove force(zero, 0, other(tick, one), 0)
# so the two read the same
prove force(zero, 0, other(edge, tick), 0)
# the next thing is not the one before
read new = other(compare(h1, all), compare(h, all))
refute force(none, 0, new, 0)
# two ticks on, it reads as at first
read back = other(compare(h2, all), compare(h, all))
prove force(none, 0, back, 0)
# two edges on, it does not: r reads otherwise than p
read on = other(compare(r, all), compare(p, all))
refute force(none, 0, on, 0)
# the clock and the places do not disturb each other
read far = compare(h1, places)
prove force(no, 0, far, 0)
X
