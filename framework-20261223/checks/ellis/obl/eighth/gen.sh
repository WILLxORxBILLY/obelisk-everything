#!/bin/bash
# Writes M1, M2 and M3 (text only; obelisk-lang decides every judgment). Each line l has the charges j_l and x_l.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
head(){ local L=("$@") p=() l o=() r i k n=$((2*$#)); echo "model Net {"; for l in "${L[@]}"; do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
 for ((i=0;i<n;i++)); do r=(); for ((k=0;k<n;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"; echo "n0 = other(j$1, j$1)"; echo "read zero = n0"; }
sum(){ local n=$1 a=$2 k=0 b; shift 2; for b in "$@"; do k=$((k+1)); echo "${n}_$k = other($a, $b)"; a=${n}_$k; done; echo "$n = other($a, n0)"; }
charge(){ # name, items..., -- lines...: the row of charges (step 23)
 local n=$1; shift; local it=(); while [ "$1" != "--" ]; do it+=($1); shift; done; shift; local a="" l; echo "case it_$n = [$(J ${it[@]})]"
 for l in "$@"; do echo "read ${n}j$l = compare(j$l, it_$n)"; echo "read ${n}x$l = compare(x$l, it_$n)"; echo "read ${n}q$l = other(other(${n}j$l, ${n}x$l), change(${n}j$l, ${n}x$l))"; if [ -z "$a" ]; then a=${n}q$l; else echo "read ${n}s$l = other($a, ${n}q$l)"; a=${n}s$l; fi; done
 local z=() i; for i in ${it[@]}; do z+=(0); done; echo "read ${n}z = [$(J ${z[@]})]"; echo "prove force(${n}z, 0, $a, 1)"; }
{ echo "# M1. A place o of the endless flat net, its neighbours A0, A1, A2 and its three loops of six lines. Loop i: a_i, bi1, bi2, bi3, bi4, a_(i+1)."
echo "# u_i and w_i are the two halves of loop i: j on every other line. Turn by all six halves."
L=(a0 a1 a2 b01 b02 b03 b04 b11 b12 b13 b14 b21 b22 b23 b24); head ${L[@]}
sum o xa0 xa1 xa2; for i in 0 1 2; do n=$(((i+1)%3)); p=$(((i+2)%3)); sum A$i xa$i xb${i}1 xb${p}4; sum u$i ja$i jb${i}2 jb${i}4; sum w$i jb${i}1 jb${i}3 ja$n; sum l$i u$i w$i; done
for v in o A0 A1 A2; do a=$v; for h in u0 w0 u1 w1 u2 w2; do echo "t${v}_$h = turn($h, $a)"; a=t${v}_$h; done; echo "new$v = other($a, n0)"; done
echo "# o gains its three loops, and each neighbour the two that it has here"
sum go o l0 l1 l2; for i in 0 1 2; do sum gA$i A$i l$i l$(((i+2)%3)); done
for v in o A0 A1 A2; do echo "d$v = other(new$v, g$v)"; echo "read r$v = d$v"; echo "prove force(zero, 0, r$v, 0)"; done
echo "# before and after are silent to each other"; echo "case after = [newo, newA0, newA1, newA2]"; echo "read none = [0, 0, 0, 0]"; for v in o A0 A1 A2; do echo "read s$v = compare($v, after)"; echo "prove force(none, 0, s$v, 0)"; done
echo "# the halves are charged, and so are the places before and after"; charge c u0 w0 u1 w1 u2 w2 o newo A0 newA0 -- ${L[@]}; } > M1_flat_place.obl
made(){ local n=$1; shift; local P=($@) L=() l u a b k g h d c m; for ((l=0;l<2*n;l++)); do L+=($l); done; head ${L[@]}
 for ((u=0;u<n;u++)); do sum p$u x$u x$(((u+n-1)%n)) x$((n+u)); done; echo "g0 = other(j0, n0)"
 for ((k=0;k+1<${#P[@]};k++)); do g=${P[$k]}; h=${P[$((k+1))]}; d=$((g^h)); c=(); for ((l=0;l<2*n;l++)); do [ $(((d>>l)&1)) = 1 ] && c+=($l); done; a=${c[0]}; b=${c[1]}
  for ((u=0;u<n;u++)); do m=" $u $(((u+n-1)%n)) $((n+u)) "; if [[ "$m" == *" $a "* && "$m" == *" $b "* ]]; then echo "f${k}1 = produce(g$k, p$u)"; echo "f${k}2 = produce(j$a, f${k}1)"; echo "f${k}3 = produce(j$b, f${k}2)"; echo "g$((k+1)) = produce(p$u, f${k}3)"; break; fi; done; done
 local hs=(); for ((l=0;l<n;l+=2)); do hs+=(j$l); done; sum half ${hs[@]}; echo "miss = other(g$k, half)"; echo "read rm = miss"; echo "prove force(zero, 0, rm, 0)"; echo "read rh = half"; echo "refute force(zero, 0, rh, 0)"; charge c half -- ${L[@]}; }
{ echo "# M2. Firing alone makes a half of a loop of six lines, from the lines' charges j and the places. Every item g is made by produce."; echo "# Line i joins places i and i+1; line 6+i goes out from place i."; made 6 1 97 98 100 84 21; } > M2_half_of_six.obl
{ echo "# M3. The same for a loop of ten lines. Line i joins places i and i+1; line 10+i goes out from place i."; made 10 1 1537 1538 1540 1544 17944 17940 17956 1588 1620 1364 341; } > M3_half_of_ten.obl
