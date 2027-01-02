#!/bin/bash
# Writes I2 and I3 (text only; obelisk-lang decides every judgment). Digits: 0 neither, 1 j, 2 x, 3 both. 12 lines of the cube.
E0=(0 2 4 6 0 1 4 5 0 1 2 3); E1=(1 3 5 7 2 3 6 7 4 5 6 7)
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
head(){ echo "model Cube {"; p=(); for l in $(seq 0 11); do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
 o=(); for ((i=0;i&lt;24;i++)); do r=(); for ((k=0;k&lt;24;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"; }
sum(){ local n=$1 a=$2 k=0; shift 2; for b in "$@"; do k=$((k+1)); echo "${n}_$k = other($a, $b)"; a=${n}_$k; done; echo "$n = other($a, n0)"; }
lines(){ local v=$1 l; for l in $(seq 0 11); do [ ${E0[$l]} = $v -o ${E1[$l]} = $v ] &amp;&amp; echo -n "$l "; done; }
{ echo "# I2. The law on the cube is one round of turns away from the bare places. For each place and each two of its lines, turn by the two steps on them."
echo "# The 24 turns are silent to each other, so no order is needed. p = a place (x on its three lines). q = that place with its three loops."
head; echo "n0 = other(j0, j0)"
for v in $(seq 0 7); do sum p$v $(for l in $(lines $v); do echo -n "x$l "; done); done
t=(); for v in $(seq 0 7); do L=($(lines $v)); for pr in "0 1" "0 2" "1 2"; do set -- $pr; a=${L[$1]}; b=${L[$2]}; n=s${v}_${a}_${b}; echo "$n = other(j$a, j$b)"; t+=($n); done; done
echo "case steps = [$(J ${t[@]})]"; z=(); for i in ${t[@]}; do z+=(0); done; echo "read none = [$(J ${z[@]})]"
for n in ${t[@]}; do echo "read k$n = compare($n, steps)"; echo "prove force(none, 0, k$n, 0)"; done
# the three loops at v: for each direction d, the face with the same bit d as v
for v in $(seq 0 7); do f=(); for d in 0 1 2; do s=$(((v&gt;&gt;d)&amp;1)); for l in $(seq 0 11); do if [ $(((E0[l]&gt;&gt;d)&amp;1)) = $s ] &amp;&amp; [ $(((E1[l]&gt;&gt;d)&amp;1)) = $s ]; then f+=(j$l); fi; done; done; sum q$v p$v ${f[@]}
 a=p$v; k=0; for n in ${t[@]}; do k=$((k+1)); echo "r${v}_$k = turn($n, $a)"; a=r${v}_$k; done; echo "d$v = other($a, q$v)"; echo "read e$v = d$v"; done
echo "read zero = n0"; for v in $(seq 0 7); do echo "prove force(zero, 0, e$v, 0)"; done
# the law's profiles: silent to each other, and together nothing
echo "case laws = [q0, q1, q2, q3, q4, q5, q6, q7]"; echo "read none8 = [0, 0, 0, 0, 0, 0, 0, 0]"; for v in $(seq 0 7); do echo "read h$v = compare(q$v, laws)"; echo "prove force(none8, 0, h$v, 0)"; done
sum all q0 q1 q2 q3 q4 q5 q6 q7; echo "read ra = all"; echo "prove force(zero, 0, ra, 0)"; } &gt; I2_law_is_one_round.obl
declare -A VAL; NN=0
NAME=(o j x y)
adj(){ local w=$1 l=$2 z=$3 s=${VAL[$1]} c; c=${s:$l:1}; OUT=$w; if [ $c != $z ]; then local d=$((c^z)); NN=$((NN+1)); OUT=t$NN; echo "$OUT = produce($w, ${NAME[$d]}$l)"; VAL[$OUT]="${s:0:$l}$z${s:$((l+1))}"; fi; }
comb(){ local a=$1 t=$2 l ca ct D=" $3 " s="" b=0; for l in $(seq 0 11); do ca=${VAL[$a]:$l:1}; ct=${VAL[$t]:$l:1}; if [ $ca != 0 ] &amp;&amp; [ $ct != 0 ]; then if [[ "$D" == *" $l "* ]]; then [ $ca = $ct ] &amp;&amp; { adj $t $l $(((ca%3)+1)); t=$OUT; }; else adj $t $l $ca; t=$OUT; fi; fi; done
 NN=$((NN+1)); OUT=t$NN; echo "$OUT = produce($a, $t)"; for l in $(seq 0 11); do s=$s$((${VAL[$a]:$l:1}^${VAL[$t]:$l:1})); done; VAL[$OUT]=$s; }
{ echo "# I3. Firing makes a loop together with a place. Start: the charges of each line, and the places. Every line below is one firing (produce)."
echo "# The last item is place 0 with the loop of the four lines 0, 5, 1, 4. A loop alone is uncharged, so firing never makes it (Fire.lean)."
head; echo "n0 = other(j0, j0)"; for l in $(seq 0 11); do echo "y$l = produce(j$l, x$l)"; done
for v in 0 1 3; do sum p$v $(for l in $(lines $v); do echo -n "x$l "; done); s=""; for l in $(seq 0 11); do if [[ " $(lines $v)" == *" $l "* ]]; then s=${s}2; else s=${s}0; fi; done; VAL[p$v]=$s; done
comb p0 p1 "0"; u1=$OUT; comb $u1 p1 "5"; u2=$OUT; comb $u2 p3 "5"; u3=$OUT; comb $u3 p3 "1"; u4=$OUT; comb p0 $u2 "8"; u5=$OUT; comb p0 $u4 "4"; u6=$OUT; comb $u5 $u6 "0"; w=$OUT
T=310031002000; T=("3" "1" "0" "0" "3" "1" "0" "0" "2" "0" "0" "0"); for l in 0 1 4 5 8; do adj $w $l ${T[$l]}; w=$OUT; done
sum loop j0 j5 j1 j4; echo "goal = other(p0, loop)"; echo "miss = other($w, goal)"; echo "read zero = n0"; echo "read rm = miss"; echo "prove force(zero, 0, rm, 0)"
a=(); for ((i=1;i&lt;=NN;i++)); do a+=(t$i); done; echo "case made = [$(J ${a[@]})]"
# every firing is a real one: each made item is not neither, so some line's own item is other to it
echo "# charge: on each line, x or j. Added over the twelve lines it is 1 for every item made, and 0 for the loop."
for l in $(seq 0 11); do echo "read aj$l = compare(j$l, made)"; echo "read ax$l = compare(x$l, made)"; echo "read as$l = other(aj$l, ax$l)"; echo "read ac$l = change(aj$l, ax$l)"; echo "read aq$l = other(as$l, ac$l)"; done
echo "read c0 = aq0"; for l in $(seq 1 11); do echo "read c$l = other(c$((l-1)), aq$l)"; done; z=(); for i in ${a[@]}; do z+=(0); done; echo "read none = [$(J ${z[@]})]"; echo "prove force(none, 0, c11, 1)"
} &gt; I3_loop_with_a_place.obl
