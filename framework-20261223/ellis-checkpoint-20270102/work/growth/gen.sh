#!/bin/bash
# Writes G1 (text only; obelisk-lang decides every judgment). A crowded place and an empty one shorten alike.
cat > G1_crowded.obl <<'X'
# G1. Two ways of four steps. The empty one: e0 to e4. The crowded one: each middle place holds two items, c1 and d1, c2 and d2, c3 and d3.
model Places {
  port [e0, e1, e2, e3, e4, c0, c1, d1, c2, d2, c3, d3, c4]
  compare = [[0,1,0,0,0,0,0,0,0,0,0,0,0], [1,0,1,0,0,0,0,0,0,0,0,0,0], [0,1,0,1,0,0,0,0,0,0,0,0,0], [0,0,1,0,1,0,0,0,0,0,0,0,0], [0,0,0,1,0,0,0,0,0,0,0,0,0], [0,0,0,0,0,0,1,1,0,0,0,0,0], [0,0,0,0,0,1,0,0,1,1,0,0,0], [0,0,0,0,0,1,0,0,1,1,0,0,0], [0,0,0,0,0,0,1,1,0,0,1,1,0], [0,0,0,0,0,0,1,1,0,0,1,1,0], [0,0,0,0,0,0,0,0,1,1,0,0,1], [0,0,0,0,0,0,0,0,1,1,0,0,1], [0,0,0,0,0,0,0,0,0,0,1,1,0]]
}
read yes = [1]
read no = [0]
# the empty way has three links after one round: e0, [e1, e2], [e3, e4], e4
a = produce(e1, e2)
b = produce(e3, e4)
case ca = [a]
case cb = [b]
case ce = [e4]
read p1 = other(compare(e0, ca), yes)
prove force(no, 0, p1, 0)
read p2 = other(compare(a, cb), yes)
prove force(no, 0, p2, 0)
read p3 = other(compare(b, ce), yes)
prove force(no, 0, p3, 0)
# and so has the crowded way: c0, [c1, c2], [c3, c4], c4
u = produce(c1, c2)
v = produce(c3, c4)
case cu = [u]
case cv = [v]
case cc = [c4]
read q1 = other(compare(c0, cu), yes)
prove force(no, 0, q1, 0)
read q2 = other(compare(u, cv), yes)
prove force(no, 0, q2, 0)
read q3 = other(compare(v, cc), yes)
prove force(no, 0, q3, 0)
# two links would need one thing that is other to c0 and to c4. In one round it is made of an item of place 1 and one of place 3.
# but no item of place 1 is other to one of place 3, crowded or not
case three = [c3, d3]
read none = [0, 0]
read s1 = compare(c1, three)
prove force(none, 0, s1, 0)
read s2 = compare(d1, three)
prove force(none, 0, s2, 0)
case ethree = [e3]
read s3 = compare(e1, ethree)
prove force(no, 0, s3, 0)
X
