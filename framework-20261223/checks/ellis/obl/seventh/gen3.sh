#!/bin/bash
# Writes K3 (text only; obelisk-lang decides every judgment). 12 lines of the cube; each line has j and x. A place is x on its three lines.
E0=(0 2 4 6 0 1 4 5 0 1 2 3); E1=(1 3 5 7 2 3 6 7 4 5 6 7)
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
head(){ echo "model Cube {"; p=(); for l in $(seq 0 11); do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
 o=(); for ((i=0;i<24;i++)); do r=(); for ((k=0;k<24;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"; }
sum(){ local n=$1 a=$2 k=0; shift 2; for b in "$@"; do k=$((k+1)); echo "${n}_$k = other($a, $b)"; a=${n}_$k; done; echo "$n = other($a, n0)"; }
lines(){ local v=$1 l; for l in $(seq 0 11); do [ ${E0[$l]} = $v -o ${E1[$l]} = $v ] && echo -n "$l "; done; }
loops(){ local v=$1 m=$2 d s l; for d in 0 1 2; do s=$(((v>>d)&1)); for l in $(seq 0 11); do [ $(((E0[l]>>d)&1)) = $s ] && [ $(((E1[l]>>d)&1)) = $s ] && echo -n "$m$l "; done; done; }
zeros(){ local z=() i; for ((i=0;i<$1;i++)); do z+=(0); done; J ${z[@]}; }
start(){ head; echo "n0 = other(j0, j0)"; echo "read zero = n0"; for v in $(seq 0 7); do sum p$v $(for l in $(lines $v); do echo -n "x$l "; done); done; }
{ echo "# K3. The bare places and the law are factors of one total (F19). For every port w: the bare places act, then the lines j; or the lines L act, then the places with their loops."
echo "# L = the lines after two crossings. Nothing is removed: every name stays bound."
start; for l in $(seq 0 11); do echo "y$l = other(j$l, x$l)"; done
for v in $(seq 0 7); do sum q$v p$v $(loops $v y); a=p$v; for l in $(seq 0 11); do echo "h${v}_$l = turn(j$l, $a)"; a=h${v}_$l; done; echo "u$v = other($a, n0)"; done
for l in $(seq 0 11); do a=j$l; for v in $(seq 0 7); do echo "m${l}_$v = turn(u$v, $a)"; a=m${l}_$v; done; echo "L$l = other($a, n0)"; done
for w in $(for l in $(seq 0 11); do echo -n "j$l x$l "; done); do a=$w; for v in $(seq 0 7); do echo "f${w}_p$v = turn(p$v, $a)"; a=f${w}_p$v; done; for l in $(seq 0 11); do echo "f${w}_j$l = turn(j$l, $a)"; a=f${w}_j$l; done; b=$w
 for l in $(seq 0 11); do echo "g${w}_L$l = turn(L$l, $b)"; b=g${w}_L$l; done; for v in $(seq 0 7); do echo "g${w}_q$v = turn(q$v, $b)"; b=g${w}_q$v; done; echo "d$w = other($a, $b)"; echo "read e$w = d$w"; echo "prove force(zero, 0, e$w, 0)"; done; } > K3_same_total.obl
