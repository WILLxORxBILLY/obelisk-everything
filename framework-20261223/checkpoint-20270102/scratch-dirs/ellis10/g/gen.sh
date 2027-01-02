#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment). The tetrahedron: places 0 to 3, edges 01 02 03 12 23 31. Each edge has j and x.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
E=(01 02 03 12 23 31)
eo(){ local l; for l in ${E[@]}; do [[ $l == *$1* && $l == *$2* ]] && echo $l; done; }
{ echo "# S1. A step from place u to place w: turn by what the firing of u and the edge leaves, then by what the firing of the edge and w leaves (produce)."
echo "model Tetra {"; p=(); for l in ${E[@]}; do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
o=(); for ((i=0;i<12;i++)); do r=(); for ((k=0;k<12;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
echo "n0 = other(j01, j01)"; echo "read zero = n0"
for v in 0 1 2 3; do a=n0; for l in ${E[@]}; do if [[ $l == *$v* ]]; then echo "p${v}_$l = other($a, x$l)"; a=p${v}_$l; fi; done; echo "p$v = other($a, n0)"; done
for v in 0 1 2 3; do for l in ${E[@]}; do [[ $l == *$v* ]] && echo "f${v}_$l = produce(p$v, j$l)"; done; done
walk(){ local n=$1 i=$2 a=$2 k=0 u w l; shift 2; u=$1; shift; for w in "$@"; do k=$((k+1)); l=$(eo $u $w); echo "$n${i}_${k}a = turn(f${u}_$l, $a)"; echo "$n${i}_$k = turn(f${w}_$l, $n${i}_${k}a)"; a=$n${i}_$k; u=$w; done; echo "$n$i = other($a, n0)"; }
is(){ echo "d_$1_$2 = other($1, $2)"; echo "read r_$1_$2 = d_$1_$2"; echo "$3 force(zero, 0, r_$1_$2, 0)"; }
echo "# one step, 0 to 1: it exchanges the places 0 and 1 and leaves 2 and 3"; for i in p0 p1 p2 p3; do walk a $i 0 1; done; is ap0 p1 prove; is ap1 p0 prove; is ap2 p2 prove; is ap3 p3 prove
echo "# the turn by the edge alone does not take 0 to 1"; echo "e0 = turn(j01, p0)"; is e0 p1 refute
echo "# there and back is nothing"; for i in p0 p1 p2 p3 j01 j02 j03 j12 j23 j31; do walk b $i 0 1 0; is b$i $i prove; done
echo "# the triangle 0 1 2 0 once: 0 is back, 1 and 2 are exchanged"; for i in p0 p1 p2 p3; do walk c $i 0 1 2 0; done; is cp0 p0 prove; is cp1 p2 prove; is cp2 p1 prove; is cp3 p3 prove
echo "# twice: nothing for the places, but not for the edge 01"; for i in p0 p1 p2 p3 j01; do walk g $i 0 1 2 0 1 2 0; done; for i in p0 p1 p2 p3; do is g$i $i prove; done; is gj01 j01 refute
echo "# four times: nothing"; for i in p0 p1 p2 p3 j01 j02 j03 j12 j23 j31; do walk h $i 0 1 2 0 1 2 0 1 2 0 1 2 0; is h$i $i prove; done
echo "# order: 0120 then 0230 is not 0230 then 0120, for the place 1"; walk k p1 0 1 2 0 2 3 0; walk m p1 0 2 3 0 1 2 0; is kp1 mp1 refute
} > S1_a_step_that_carries.obl
