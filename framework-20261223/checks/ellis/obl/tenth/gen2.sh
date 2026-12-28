#!/bin/bash
# Writes S2 (text only; obelisk-lang decides every judgment). The tetrahedron: places 0 to 3, edges 01 02 03 12 23 31. Each edge has j and x.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
E=(01 02 03 12 23 31)
eo(){ local l; for l in ${E[@]}; do [[ $l == *$1* && $l == *$2* ]] && echo $l; done; }
{ echo "# S2. What the kept start items can see (step 83)."
echo "model Tetra {"; p=(); for l in ${E[@]}; do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
o=(); for ((i=0;i<12;i++)); do r=(); for ((k=0;k<12;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
echo "n0 = other(j01, j01)"; echo "read zero = n0"
for v in 0 1 2 3; do a=n0; for l in ${E[@]}; do if [[ $l == *$v* ]]; then echo "p${v}_$l = other($a, x$l)"; a=p${v}_$l; fi; done; echo "p$v = other($a, n0)"; done
for v in 0 1 2 3; do for l in ${E[@]}; do [[ $l == *$v* ]] && echo "f${v}_$l = produce(p$v, j$l)"; done; done
walk(){ local n=$1 i=$2 a=$2 k=0 u w l; shift 2; u=$1; shift; for w in "$@"; do k=$((k+1)); l=$(eo $u $w); echo "$n${i}_${k}a = turn(f${u}_$l, $a)"; echo "$n${i}_$k = turn(f${w}_$l, $n${i}_${k}a)"; a=$n${i}_$k; u=$w; done; echo "$n$i = other($a, n0)"; }
is(){ echo "d_$1_$2 = other($1, $2)"; echo "read r_$1_$2 = d_$1_$2"; echo "$3 force(zero, 0, r_$1_$2, 0)"; }
row(){ echo "read $1 = compare($2, start)"; }
echo "case start = [p0, p1, p2, p3, j01, j02, j03, j12, j23, j31]"; echo "read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"
echo "# the two items of a step are silent to each other: no order is needed"; echo "case second = [f1_01]"; echo "read o = [0]"; echo "read s0 = compare(f0_01, second)"; echo "prove force(o, 0, s0, 0)"
echo "# a loop of edge charges is not nothing, but no start item is other to it"; echo "loop = other(other(j01, j12), j02)"; is loop n0 refute; row rl loop; echo "prove force(none, 0, rl, 0)"
echo "# the triangle twice, for the edge 03: it is seen"; walk g j03 0 1 2 0 1 2 0; row r1 gj03; row r2 j03; echo "read r3 = other(r1, r2)"; echo "refute force(none, 0, r3, 0)"
} > S2_what_is_seen.obl
