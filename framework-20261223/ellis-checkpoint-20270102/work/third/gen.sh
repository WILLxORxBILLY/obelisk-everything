#!/bin/bash
# Writes T1 (text only; obelisk-lang decides every judgment). Two clocks with one partner: c touches the one and not the other.
cat > T1_not_touched.obl <<'X'
# T1. Two pairs x, y and p, q. The third thing c is other to x and to p.
model Three {
  port [x, y, p, q, c]
  compare = [[0,1,0,0,1], [1,0,0,0,0], [0,0,0,1,1], [0,0,1,0,0], [1,0,1,0,0]]
}
case at = [c]
case cx = [x]
case cp = [p]
case cy = [y]
read yes = [1]
read no = [0]
# the first clock is x with y. c is other to x, so it touches this clock
read a1 = other(compare(x, cy), yes)
prove force(no, 0, a1, 0)
read a2 = other(compare(x, at), yes)
prove force(no, 0, a2, 0)
# the second clock is v with the same y, where v = [[c, x], p]
read b1 = other(compare(c, cx), yes)
prove force(no, 0, b1, 0)
m = produce(c, x)
read b2 = other(compare(m, cp), yes)
prove force(no, 0, b2, 0)
v = produce(m, p)
read b3 = other(compare(v, cy), yes)
prove force(no, 0, b3, 0)
# c is silent to v, to y, and to what they make: it does not touch this clock, though v was made from it
read s1 = compare(v, at)
prove force(no, 0, s1, 0)
read s2 = compare(y, at)
prove force(no, 0, s2, 0)
t = produce(v, y)
read s3 = compare(t, at)
prove force(no, 0, s3, 0)
X
