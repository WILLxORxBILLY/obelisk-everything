#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment). The plane net joins three sides, and a row does not (BRANCH.md).
cat > S1_plane.obl <<'X'
# S1. Ten items of the plane net: two rows of five, p1..p5 and q1..q5. Neighbours are linked.
model Plane {
  port [p1, p2, p3, p4, p5, q1, q2, q3, q4, q5]
  compare = [[0,1,0,0,0,1,0,0,0,0], [1,0,1,0,0,0,1,0,0,0], [0,1,0,1,0,0,0,1,0,0], [0,0,1,0,1,0,0,0,1,0], [0,0,0,1,0,0,0,0,0,1], [1,0,0,0,0,0,1,0,0,0], [0,1,0,0,0,1,0,1,0,0], [0,0,1,0,0,0,1,0,1,0], [0,0,0,1,0,0,0,1,0,1], [0,0,0,0,1,0,0,0,1,0]]
}
case sides = [p2, p4, q3]
read all3 = [1, 1, 1]
read none3 = [0, 0, 0]
# p3 is other to p2, p4 and q3
read d1 = other(compare(p3, sides), all3)
prove force(none3, 0, d1, 0)
# the three are silent to each other
read s1 = compare(p2, sides)
prove force(none3, 0, s1, 0)
read s2 = compare(p4, sides)
prove force(none3, 0, s2, 0)
read s3 = compare(q3, sides)
prove force(none3, 0, s3, 0)
# p1 tells p2 from the other two, and p5 tells p4 from them
read one = [1, 0, 0]
read two = [0, 1, 0]
read d2 = other(compare(p1, sides), one)
prove force(none3, 0, d2, 0)
read d3 = other(compare(p5, sides), two)
prove force(none3, 0, d3, 0)
# p1 and p5 are 4 steps apart. After one round there is a way of 3 links: p1, [p2, p3], [p4, p5], p5
a = produce(p2, p3)
b = produce(p4, p5)
case ca = [a]
case cb = [b]
case c5 = [p5]
read yes = [1]
read no = [0]
read l1 = other(compare(p1, ca), yes)
prove force(no, 0, l1, 0)
read l2 = other(compare(a, cb), yes)
prove force(no, 0, l2, 0)
read l3 = other(compare(b, c5), yes)
prove force(no, 0, l3, 0)
X
