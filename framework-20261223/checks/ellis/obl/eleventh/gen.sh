#!/bin/bash
# Writes F1 (text only; obelisk-lang decides every judgment). The tetrahedron: places 0 to 3, edges 01 02 03 12 23 31. Each edge has j and x.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
E=(01 02 03 12 23 31)
{ echo "# F1. The four places. The start: the places p0 to p3 and the six edge charges j. A meaning = the row of comparisons with these ten (F7)."
echo "model Tetra {"; p=(); for l in ${E[@]}; do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
o=(); for ((i=0;i<12;i++)); do r=(); for ((k=0;k<12;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
echo "n0 = other(j01, j01)"; echo "read zero = n0"
for v in 0 1 2 3; do a=n0; for l in ${E[@]}; do if [[ $l == *$v* ]]; then echo "p${v}_$l = other($a, x$l)"; a=p${v}_$l; fi; done; echo "p$v = other($a, n0)"; done
echo "case start = [p0, p1, p2, p3, j01, j02, j03, j12, j23, j31]"; echo "read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"
row(){ echo "read r_$1 = compare($1, start)"; }
is0(){ echo "read z_$1 = $1"; echo "$2 force(zero, 0, z_$1, 0)"; }
echo "# the four places add to nothing"; echo "all = other(other(p0, p1), other(p2, p3))"; is0 all prove
echo "# a loop is not nothing, but none of the ten sees it"; echo "loop = other(other(j12, j23), j31)"; is0 loop refute; row loop; echo "prove force(none, 0, r_loop, 0)"
echo "# so the place 0 and the place 0 with its loops have one and the same row"; echo "law = other(p0, loop)"; row law; row p0; echo "read same = other(r_law, r_p0)"; echo "prove force(none, 0, same, 0)"
echo "# x alone on the edge 12 would see it, but it is not in the start"; echo "case extra = [x12]"; echo "read e1 = compare(loop, extra)"; echo "read one = [0]"; echo "prove force(one, 0, e1, 1)"
echo "# eight forms of the place 0: each is made by firing, and the seven new ones have other rows than p0"
echo "f1 = produce(p0, j01)"; echo "f2 = produce(p0, j02)"; echo "f3 = produce(p0, j03)"; echo "f12 = produce(f1, j02)"; echo "f13 = produce(f1, j03)"; echo "f23 = produce(f2, j03)"; echo "f123 = produce(f12, j03)"
for f in f1 f2 f3 f12 f13 f23 f123; do row $f; echo "read d_$f = other(r_$f, r_p0)"; echo "refute force(none, 0, d_$f, 0)"; done
echo "# turn the whole net by one edge: four places again, silent to each other"; for v in 0 1 2 3; do echo "t$v = turn(j12, p$v)"; done; echo "case turned = [t0, t1, t2, t3]"; echo "read four0 = [0, 0, 0, 0]"; for v in 0 1 2 3; do echo "read s$v = compare(t$v, turned)"; echo "prove force(four0, 0, s$v, 0)"; done
} > F1_four_places.obl
