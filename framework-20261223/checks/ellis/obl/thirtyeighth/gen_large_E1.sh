#!/bin/bash
# Writes E1 (text only; obelisk-lang decides every judgment). A closed net and an open one look the same from inside.
cat > E1_closed_or_not.obl <<'X'
# E1. A row of twelve, a0 to a11, and a ring of twelve, c0 to c11. In the ring c11 and c0 are linked too.
model Both {
  port [a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11]
  compare = [ROWS]
}
read no = [0]
read yes = [1]
read none = [0, 0, 0, 0, 0]
# round 1, near the middle: the same things in both
s = produce(a4, a5)
t = produce(a5, a6)
u = produce(a6, a7)
p = produce(c4, c5)
q = produce(c5, c6)
r = produce(c6, c7)
case left = [a4, a8, s, t, u]
case right = [c4, c8, p, q, r]
# they compare in the same way
read d1 = other(compare(a5, left), compare(c5, right))
prove force(none, 0, d1, 0)
read d2 = other(compare(s, left), compare(p, right))
prove force(none, 0, d2, 0)
read d3 = other(compare(t, left), compare(q, right))
prove force(none, 0, d3, 0)
read d4 = other(compare(u, left), compare(r, right))
prove force(none, 0, d4, 0)
# only at the far side is there a difference
case ea = [a0]
case ec = [c0]
read e1 = compare(a11, ea)
prove force(no, 0, e1, 0)
read e2 = other(compare(c11, ec), yes)
prove force(no, 0, e2, 0)
X
rows=""
for i in $(seq 0 23); do row=""; for j in $(seq 0 23); do v=0
  if [ $((i/12)) -eq $((j/12)) ]; then d=$((i-j)); [ $d -lt 0 ] && d=$((-d)); [ $d -eq 1 ] && v=1; [ $i -ge 12 ] && [ $d -eq 11 ] && v=1; fi
  row="$row${row:+,}$v"; done; rows="$rows${rows:+, }[$row]"; done
sed -i "s/\[ROWS\]/[$rows]/" E1_closed_or_not.obl
