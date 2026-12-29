#!/bin/bash
# Writes W1 (text only; obelisk-lang decides every judgment). Two events at one place, one round apart, arrive together.
cat > W1_together.obl <<'X'
# W1. A row a, x, b. The events e1 and e2 are linked with a only. e1 is there from round 0, and e2 from round 1. b is two steps from a.
model Row {
  port [e1, e2, a, x, b]
  compare = [[0, 0, 1, 0, 0], [0, 0, 1, 0, 0], [1, 1, 0, 1, 0], [0, 0, 1, 0, 1], [0, 0, 0, 1, 0]]
}
case at = [b]
read yes = [1]
read no = [0]
# round 0: e1 has not reached b
read s0 = compare(e1, at)
prove force(no, 0, s0, 0)
# round 1: what is made from e1 is [e1, a]. It has not reached b
u = produce(e1, a)
read s1 = compare(u, at)
prove force(no, 0, s1, 0)
# e2 comes now. It has not reached b either
read s2 = compare(e2, at)
prove force(no, 0, s2, 0)
# round 2: [[e1, a], x] has reached b
case with = [x]
read o1 = other(compare(u, with), yes)
prove force(no, 0, o1, 0)
w1 = produce(u, x)
read r1 = other(compare(w1, at), yes)
prove force(no, 0, r1, 0)
# and so has [e2, [a, x]], for [a, x] was already made in round 1
p = produce(a, x)
case pp = [p]
read o2 = other(compare(e2, pp), yes)
prove force(no, 0, o2, 0)
w2 = produce(e2, p)
read r2 = other(compare(w2, at), yes)
prove force(no, 0, r2, 0)
X
