#!/bin/bash
# Writes C1 (text only; obelisk-lang decides every judgment). Two lines between the same two things, and a pair that ticks.
cat > C1_two_lines.obl <<'X'
# C1. Four items in a square: x - a - b - c - x. Two lines go from x to one thing w, and they do not have the same number of acts.
model Square {
  port [x, a, b, c]
  compare = [[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]]
}
case all = [x, a, b, c]
case ca = [a]
case cb = [b]
case cc = [c]
read none = [0, 0, 0, 0]
read yes = [1]
read no = [0]
# the first line: x fires with a, and the result with b
read o1 = other(compare(x, ca), yes)
prove force(no, 0, o1, 0)
p = produce(x, a)
read o2 = other(compare(p, cb), yes)
prove force(no, 0, o2, 0)
q = produce(p, b)
# the second line: x fires with c
read o3 = other(compare(x, cc), yes)
prove force(no, 0, o3, 0)
r = produce(x, c)
# the two lines meet: q and r are other. w is 3 acts from x on the first line, and 2 on the second
case cr = [r]
read o4 = other(compare(q, cr), yes)
prove force(no, 0, o4, 0)
w = produce(q, r)
# a pair is a clock: x and a, again and again with a. The meaning goes to and fro, and it never stops
t1 = produce(x, a)
t2 = produce(t1, a)
t3 = produce(t2, a)
read s2 = other(compare(t2, all), compare(x, all))
prove force(none, 0, s2, 0)
read s3 = other(compare(t3, all), compare(t1, all))
prove force(none, 0, s3, 0)
read g1 = other(compare(t1, ca), yes)
prove force(no, 0, g1, 0)
read g2 = other(compare(t2, ca), yes)
prove force(no, 0, g2, 0)
read g3 = other(compare(t3, ca), yes)
prove force(no, 0, g3, 0)
X
