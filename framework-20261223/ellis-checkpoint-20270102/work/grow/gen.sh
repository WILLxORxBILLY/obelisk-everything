#!/bin/bash
# Writes G1 (text only; obelisk-lang decides every judgment). The closed space of sixteen cells: four cells stand round each edge.
cat > G1_ring_of_four.obl <<'X'
# G1. The sixteen cells of run 13. Four places, each with two sides: p P, q Q, r R, s S. Two sides of one place are silent to each other, all others are other. A cell takes one side of each place.
model Closed {
  port [p, P, q, Q, r, R, s, S]
  compare = [[0,0,1,1,1,1,1,1], [0,0,1,1,1,1,1,1], [1,1,0,0,1,1,1,1], [1,1,0,0,1,1,1,1], [1,1,1,1,0,0,1,1], [1,1,1,1,0,0,1,1], [1,1,1,1,1,1,0,0], [1,1,1,1,1,1,0,0]]
}
# the edge from p to q, and the ring round it
case ring = [r, s, R, S]
case pq = [p, q]
read all = [1, 1, 1, 1]
read none = [0, 0, 0, 0]
read odd = [0, 1, 0, 1]
read even = [1, 0, 1, 0]
read both = [1, 1]
read nil = [0, 0]
# both ends of the edge are other to all four
read a = other(compare(p, ring), all)
prove force(none, 0, a, 0)
read b = other(compare(q, ring), all)
prove force(none, 0, b, 0)
# in the ring each is other to its two neighbours, and silent to the one opposite: r s, s R, R S, S r. So there are four cells
read c = other(compare(r, ring), odd)
prove force(none, 0, c, 0)
read d = other(compare(s, ring), even)
prove force(none, 0, d, 0)
read e = other(compare(R, ring), odd)
prove force(none, 0, e, 0)
read f = other(compare(S, ring), even)
prove force(none, 0, f, 0)
# no fifth: the two others are not other to both ends
read g = other(compare(P, pq), both)
refute force(nil, 0, g, 0)
read h = other(compare(Q, pq), both)
refute force(nil, 0, h, 0)
X
