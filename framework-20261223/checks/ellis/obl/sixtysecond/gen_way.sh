#!/bin/bash
# Writes R1, R2 and R3 (text only; obelisk-lang decides every judgment).
cat > R1_pair_goes_in.obl <<'X'
# R1. A link b - c in space, with a ring of four round it (r, s, t, u). f and g are far from the link. x and z are a spare linked pair: both next to the whole ring, z also next to b and c.
model Space {
  port [b, c, r, s, t, u, f, g, x, z]
  compare = [[0,1,1,1,1,1,0,1,0,1], [1,0,1,1,1,1,1,0,0,1], [1,1,0,1,0,1,1,0,1,1], [1,1,1,0,1,0,0,0,1,1], [1,1,0,1,0,1,0,1,1,1], [1,1,1,0,1,0,0,0,1,1], [0,1,1,0,0,0,0,0,0,0], [1,0,0,0,1,0,0,0,0,0], [0,0,1,1,1,1,0,0,0,1], [1,1,1,1,1,1,0,0,1,0]]
}
# two acts: x turned by z, and c turned by that. The new places in order: b, z, x, c', and the ring, f, g
case net = [b, z, x, turn(turn(z, x), c), r, s, t, u, f, g]
read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
read p1 = [0, 1, 0, 0, 1, 1, 1, 1, 0, 1]
read p2 = [1, 0, 1, 0, 1, 1, 1, 1, 0, 0]
read p3 = [0, 1, 0, 1, 1, 1, 1, 1, 0, 0]
read p4 = [0, 0, 1, 0, 1, 1, 1, 1, 1, 0]
read p5 = [1, 1, 1, 1, 0, 1, 0, 1, 1, 0]
read p6 = [1, 1, 1, 1, 1, 0, 1, 0, 0, 0]
read p7 = [1, 1, 1, 1, 0, 1, 0, 1, 0, 1]
read p8 = [1, 1, 1, 1, 1, 0, 1, 0, 0, 0]
read p9 = [0, 0, 0, 1, 1, 0, 0, 0, 0, 0]
read p10 = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0]
read r1 = other(compare(b, net), p1)
read r2 = other(compare(z, net), p2)
read r3 = other(compare(x, net), p3)
read r4 = other(compare(turn(turn(z, x), c), net), p4)
read r5 = other(compare(r, net), p5)
read r6 = other(compare(s, net), p6)
read r7 = other(compare(t, net), p7)
read r8 = other(compare(u, net), p8)
read r9 = other(compare(f, net), p9)
read r10 = other(compare(g, net), p10)
prove force(none, 0, r1, 0)
prove force(none, 0, r2, 0)
prove force(none, 0, r3, 0)
prove force(none, 0, r4, 0)
prove force(none, 0, r5, 0)
prove force(none, 0, r6, 0)
prove force(none, 0, r7, 0)
prove force(none, 0, r8, 0)
prove force(none, 0, r9, 0)
prove force(none, 0, r10, 0)
X
cat > R2_one_alone.obl <<'X'
# R2. The same link and ring, and one spare item s0 next to b, c and the whole ring. c turned by s0 lets go of b, but of the whole ring too.
model Space {
  port [b, c, r, s, t, u, s0]
  compare = [[0,1,1,1,1,1,1], [1,0,1,1,1,1,1], [1,1,0,1,0,1,1], [1,1,1,0,1,0,1], [1,1,0,1,0,1,1], [1,1,1,0,1,0,1], [1,1,1,1,1,1,0]]
}
case ring = [r, s, t, u]
case end = [b]
read none4 = [0, 0, 0, 0]
read none1 = [0]
read before = compare(c, ring)
read after = compare(turn(s0, c), ring)
read link = compare(turn(s0, c), end)
refute force(none4, 0, before, 0)
prove force(none4, 0, after, 0)
prove force(none1, 0, link, 0)
X
# R3: three old places, each a block of 2 x 2 x 2 new ones: A at (0,0,0), E next along the first axis, F next along the second.
names=(); xs=(); ys=(); zs=()
for t in "a 0 0" "e 2 0" "f 0 2"; do set -- $t
  for c in "0 0 0" "1 0 0" "0 1 0" "0 0 1" "1 1 0" "1 0 1" "0 1 1" "1 1 1"; do set -- $1 $2 $3 $c
    names+=("$1$4$5$6"); xs+=($(($2+$4))); ys+=($(($3+$5))); zs+=($6); done; done
rows=""
for i in ${!names[@]}; do row=""
  for j in ${!names[@]}; do dx=$((xs[j]-xs[i])); dy=$((ys[j]-ys[i])); dz=$((zs[j]-zs[i])); v=0
    if [ $i != $j ]; then
      if ((dx>=0 && dx<=1 && dy>=0 && dy<=1 && dz>=0 && dz<=1)) || ((dx<=0 && dx>=-1 && dy<=0 && dy>=-1 && dz<=0 && dz>=-1)); then v=1; fi; fi
    row+="${row:+,}$v"; done
  rows+="${rows:+, }[$row]"; done
region() { local s="$1000"; for c in 100 010 001 110 101 011 111; do s="turn($1$c, $s)"; done; echo "$s"; }
{ echo "# R3. Every link halved. Three old places A, E, F are blocks of 2 x 2 x 2 new ones. A is next to E and to F, and E and F are not next to each other."
  echo "# Each block is made in seven acts: the first new place turned by the other seven, one after the other."
  echo "model Halved {"; echo "  port [$(IFS=,; echo "${names[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case old = [$(region a), $(region e), $(region f)]"
  echo "read none = [0, 0, 0]"; echo "read p1 = [0, 1, 1]"; echo "read p2 = [1, 0, 0]"; echo "read p3 = [1, 0, 0]"
  echo "read r1 = other(compare($(region a), old), p1)"; echo "read r2 = other(compare($(region e), old), p2)"; echo "read r3 = other(compare($(region f), old), p3)"
  echo "prove force(none, 0, r1, 0)"; echo "prove force(none, 0, r2, 0)"; echo "prove force(none, 0, r3, 0)"
  echo "# A read on its own eight: each act was a real one if the last place is other to what was made before it"
  echo "case before = [$(s=a000; for c in 100 010 001 110 101 011; do s="turn(a$c, $s)"; done; echo "$s"), e100]"
  echo "read last = compare(a111, before)"; echo "read one = [1, 0]"; echo "read none2 = [0, 0]"; echo "read r4 = other(last, one)"; echo "prove force(none2, 0, r4, 0)"
} > R3_halved.obl
