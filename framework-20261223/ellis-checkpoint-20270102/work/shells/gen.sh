#!/bin/bash
# Writes H1 (text only; obelisk-lang decides every judgment). A shell of 12 places and 20 triangles: five triangles meet at each place, in a ring.
{
echo "# H1. A shell of twelve places: t on top, u1 to u5 round it, w1 to w5 below, b at the bottom. Neighbours are other."
echo "model Shell {"
echo "  port [t, u1, u2, u3, u4, u5, w1, w2, w3, w4, w5, b]"
echo "  compare = ["
adj(){ # is j a neighbour of i
  local i=$1 j=$2 a b; [ $i -gt $j ] && { a=$j; b=$i; } || { a=$i; b=$j; }
  [ $a = $b ] && return 1
  [ $a = 0 ] && { [ $b -ge 1 ] && [ $b -le 5 ]; return; }
  [ $b = 11 ] && { [ $a -ge 6 ]; return; }
  if [ $b -le 5 ] || [ $a -ge 6 ]; then local d=$((b-a)); [ $d = 1 ] || [ $d = 4 ]; return; fi
  local k=$((a-1)) m=$((b-6)); [ $m = $k ] || [ $m = $(((k+1)%5)) ]
}
for i in $(seq 0 11); do printf '    ['; for j in $(seq 0 11); do adj $i $j && printf 1 || printf 0; [ $j -lt 11 ] && printf ', '; done; [ $i -lt 11 ] && echo '],' || echo ']'; done
cat <<'X'
  ]
}
case ring = [u1, u2, u3, u4, u5]
case low = [w1, w2, w3, w4, w5]
read none = [0, 0, 0, 0, 0]
read all = [1, 1, 1, 1, 1]
# t is other to all five round it, and to none below
read r1 = other(compare(t, ring), all)
prove force(none, 0, r1, 0)
read r2 = compare(t, low)
prove force(none, 0, r2, 0)
# each of the five is other to the two beside it: so they close in one ring, and five triangles meet at t
read p1 = [0, 1, 0, 0, 1]
read r3 = other(compare(u1, ring), p1)
prove force(none, 0, r3, 0)
read p2 = [1, 0, 1, 0, 0]
read r4 = other(compare(u2, ring), p2)
prove force(none, 0, r4, 0)
read p3 = [0, 1, 0, 1, 0]
read r5 = other(compare(u3, ring), p3)
prove force(none, 0, r5, 0)
read p4 = [0, 0, 1, 0, 1]
read r6 = other(compare(u4, ring), p4)
prove force(none, 0, r6, 0)
read p5 = [1, 0, 0, 1, 0]
read r7 = other(compare(u5, ring), p5)
prove force(none, 0, r7, 0)
# the same at another place: u1 has t, u2, u5, w1, w2 round it, in that kind of ring
case ring1 = [t, u2, w2, w1, u5]
read r8 = other(compare(u1, ring1), all)
prove force(none, 0, r8, 0)
read r9 = other(compare(w2, ring1), p3)
prove force(none, 0, r9, 0)
# not all twelve are alike to t: b is silent to it, and to its ring
read r10 = compare(b, ring)
prove force(none, 0, r10, 0)
read r11 = compare(b, low)
refute force(none, 0, r11, 0)
X
} > H1_shell_of_twelve.obl
