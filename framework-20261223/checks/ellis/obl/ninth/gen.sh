#!/bin/bash
# Writes R1 (text only; obelisk-lang decides every judgment). The tetrahedron: places 0 to 3, edges 01 02 03 12 23 31. Each edge has j and x.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
E=(01 02 03 12 23 31)
{ echo "# R1. Routes on the tetrahedron. A step along an edge is the turn by its charge j. Every item of the net is asked: the four places, and the six j."
echo "model Tetra {"; p=(); for l in ${E[@]}; do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
o=(); for ((i=0;i<12;i++)); do r=(); for ((k=0;k<12;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
echo "n0 = other(j01, j01)"; echo "read zero = n0"
for v in 0 1 2 3; do a=n0; for l in ${E[@]}; do if [[ $l == *$v* ]]; then echo "p${v}_$l = other($a, x$l)"; a=p${v}_$l; fi; done; echo "p$v = other($a, n0)"; done
I=(p0 p1 p2 p3 j01 j02 j03 j12 j23 j31)
walk(){ local n=$1 k i a e; shift; for i in ${I[@]}; do a=$i; k=0; for e in "$@"; do k=$((k+1)); echo "$n${i}_$k = turn(j$e, $a)"; a=$n${i}_$k; done; echo "$n$i = other($a, n0)"; done; }
same(){ echo "# $3"; for i in ${I[@]}; do echo "d$1$2$i = other($1$i, $2$i)"; echo "read r$1$2$i = d$1$2$i"; echo "prove force(zero, 0, r$1$2$i, 0)"; done; }
walk a 01 12 02; walk b 02 01 12; same a b "the triangle 0 1 2, and the same edges in another order: the same"
walk c 01 12 02 01 12 02; for i in ${I[@]}; do echo "z$i = other($i, n0)"; done; same c z "the triangle twice: the same as standing still"
walk e 01 12 02 02 23 03 02 12 01 03 23 02; same e z "round one triangle, round another, back round the first, back round the second: the same as standing still"
echo "# the triangle once is not standing still: it changes the places 0, 1 and 2, and leaves 3"
for i in p0 p1 p2; do echo "w$i = other(a$i, $i)"; echo "read q$i = w$i"; echo "refute force(zero, 0, q$i, 0)"; done; echo "wp3 = other(ap3, p3)"; echo "read qp3 = wp3"; echo "prove force(zero, 0, qp3, 0)"
} > R1_routes.obl
