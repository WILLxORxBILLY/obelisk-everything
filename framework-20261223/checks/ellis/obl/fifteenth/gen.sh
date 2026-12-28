#!/bin/bash
# Writes P1 (text only; obelisk-lang decides every judgment). A row of eight items: each is other to the next one, and silent to the rest.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
{ echo "# P1. A row of eight items. Seven links from one end to the other."
echo "model Row {"; echo "  port [s0, s1, s2, s3, s4, s5, s6, s7]"
o=(); for i in 0 1 2 3 4 5 6 7; do r=(); for k in 0 1 2 3 4 5 6 7; do if [ $((i-k)) = 1 ] || [ $((k-i)) = 1 ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done
echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
same(){ echo "$1 = other($2, $3)"; echo "read r_$1 = $1"; echo "prove force(zero, 0, r_$1, 0)"; }
row(){ echo "read w_$1 = compare($1, row)"; echo "read v_$1 = $2"; echo "read d_$1 = other(w_$1, v_$1)"; echo "prove force(none, 0, d_$1, 0)"; }
echo "n0 = other(s0, s0)"; echo "read zero = n0"; echo "case row = [s0, s1, s2, s3, s4, s5, s6, s7]"; echo "read none = [0, 0, 0, 0, 0, 0, 0, 0]"
echo "# in halves: depth 1, 2, 3"
for i in 0 2 4 6; do echo "a$i = produce(s$i, s$((i+1)))"; done; echo "b0 = produce(a0, a2)"; echo "b4 = produce(a4, a6)"; echo "c = produce(b0, b4)"
echo "# after depth 2 the item of the first half is seen by its two ends, and by the next item"; row b0 "[1, 0, 0, 1, 1, 0, 0, 0]"
echo "# after depth 3 one item joins the whole row, and in the row only the two ends see it"; row c "[1, 0, 0, 0, 0, 0, 0, 1]"
echo "sum = other(other(other(s0, s1), other(s2, s3)), other(other(s4, s5), other(s6, s7)))"; same h c sum
echo "# one link at a time, with a start item each time: the same item, at depth 7"
p=s0; for i in 1 2 3 4 5 6 7; do echo "k$i = produce($p, s$i)"; p=k$i; done; same g k7 c
echo "# the far end reads nothing of the near end: with s0 or without it, the last six items see the same"
echo "less = other(c, s0)"; echo "case far = [s2, s3, s4, s5, s6, s7]"; echo "read far0 = [0, 0, 0, 0, 0, 0]"; echo "read f1 = compare(c, far)"; echo "read f2 = compare(less, far)"; echo "read f3 = other(f1, f2)"; echo "prove force(far0, 0, f3, 0)"
echo "# only the neighbour of s0 reads it"
echo "case near = [s1]"; echo "read one0 = [0]"; echo "read n1 = compare(c, near)"; echo "read n2 = compare(less, near)"; echo "read n3 = other(n1, n2)"; echo "refute force(one0, 0, n3, 0)"
echo "# the two ends do not fire with each other by themselves"
echo "case last = [s7]"; echo "read e1 = compare(s0, last)"; echo "prove force(one0, 0, e1, 0)"
} > P1_row.obl
