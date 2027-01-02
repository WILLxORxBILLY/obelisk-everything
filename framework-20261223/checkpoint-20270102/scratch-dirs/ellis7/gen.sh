#!/bin/bash
# Writes K1 and K2 (text only; obelisk-lang decides every judgment). 12 lines of the cube; each line has j and x. A place is x on its three lines.
E0=(0 2 4 6 0 1 4 5 0 1 2 3); E1=(1 3 5 7 2 3 6 7 4 5 6 7)
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
head(){ echo "model Cube {"; p=(); for l in $(seq 0 11); do p+=("j$l" "x$l"); done; echo "  port [$(J ${p[@]})]"
 o=(); for ((i=0;i<24;i++)); do r=(); for ((k=0;k<24;k++)); do if [ $((i^1)) = $k ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done; echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"; }
sum(){ local n=$1 a=$2 k=0; shift 2; for b in "$@"; do k=$((k+1)); echo "${n}_$k = other($a, $b)"; a=${n}_$k; done; echo "$n = other($a, n0)"; }
lines(){ local v=$1 l; for l in $(seq 0 11); do [ ${E0[$l]} = $v -o ${E1[$l]} = $v ] && echo -n "$l "; done; }
loops(){ local v=$1 m=$2 d s l; for d in 0 1 2; do s=$(((v>>d)&1)); for l in $(seq 0 11); do [ $(((E0[l]>>d)&1)) = $s ] && [ $(((E1[l]>>d)&1)) = $s ] && echo -n "$m$l "; done; done; }
zeros(){ local z=() i; for ((i=0;i<$1;i++)); do z+=(0); done; J ${z[@]}; }
start(){ head; echo "n0 = other(j0, j0)"; echo "read zero = n0"; for v in $(seq 0 7); do sum p$v $(for l in $(lines $v); do echo -n "x$l "; done); done; }
{ echo "# K1. One charged turn for each place takes every bare place to the place with its three loops. s = j on the three lines of a place."
echo "# s is made by one firing: the place, and the same place after the lines have acted, are other, and leave s."
start; for v in $(seq 0 7); do sum s$v $(for l in $(lines $v); do echo -n "j$l "; done); sum q$v p$v $(loops $v j); done
for v in $(seq 0 7); do a=p$v; for l in $(seq 0 11); do echo "h${v}_$l = turn(j$l, $a)"; a=h${v}_$l; done; echo "f$v = produce(p$v, $a)"; echo "g$v = other(f$v, s$v)"; echo "read rg$v = g$v"; echo "prove force(zero, 0, rg$v, 0)"; done
for v in $(seq 0 7); do a=p$v; for w in $(seq 0 7); do echo "r${v}_$w = turn(s$w, $a)"; a=r${v}_$w; done; echo "d$v = other($a, q$v)"; echo "read e$v = d$v"; echo "prove force(zero, 0, e$v, 0)"; done
echo "# charge (step 23): on each line, x or j; added over the twelve lines. Each s is charged."
echo "case turns = [s0, s1, s2, s3, s4, s5, s6, s7]"; for l in $(seq 0 11); do echo "read aj$l = compare(j$l, turns)"; echo "read ax$l = compare(x$l, turns)"; echo "read aq$l = other(other(aj$l, ax$l), change(aj$l, ax$l))"; done
echo "read c0 = aq0"; for l in $(seq 1 11); do echo "read c$l = other(c$((l-1)), aq$l)"; done; echo "read none = [$(zeros 8)]"; echo "prove force(none, 0, c11, 1)"; } > K1_eight_charged_turns.obl
{ echo "# K2. The law comes and goes by itself. The lines act on the places, then the places on the lines, and so on. Everything present acts; turn decides what it does."
echo "# After three layers each place is itself with its three loops in the third meaning y = x + j. After seven it is bare again."
start; for l in $(seq 0 11); do echo "y$l = other(j$l, x$l)"; done; for v in $(seq 0 7); do sum q$v p$v $(loops $v y); done
P=(); for v in $(seq 0 7); do P+=(p$v); done; L=(); for l in $(seq 0 11); do L+=(j$l); done
for t in 1 2 3 4 5 6 7; do echo "# layer $t"; if [ $((t%2)) = 1 ]; then for v in $(seq 0 7); do a=${P[$v]}; for l in $(seq 0 11); do n=a${t}_${v}_$l; echo "$n = turn(${L[$l]}, $a)"; a=$n; done; NP[$v]=$a; done; P=(${NP[@]})
  else for l in $(seq 0 11); do a=${L[$l]}; for v in $(seq 0 7); do n=b${t}_${l}_$v; echo "$n = turn(${P[$v]}, $a)"; a=$n; done; NL[$l]=$a; done; L=(${NL[@]}); fi
 if [ $t = 3 ]; then for v in $(seq 0 7); do echo "d$v = other(${P[$v]}, q$v)"; echo "read e$v = d$v"; echo "prove force(zero, 0, e$v, 0)"; done; P3=(${P[@]}); fi
 if [ $t = 4 ]; then echo "# the same table: the new lines against the new places, as the old against the old"; echo "case old = [p0, p1, p2, p3, p4, p5, p6, p7]"; echo "case new = [$(J ${P3[@]})]"; echo "read none = [$(zeros 8)]"
  for l in $(seq 0 11); do echo "read to$l = compare(j$l, old)"; echo "read tn$l = compare(${L[$l]}, new)"; echo "read td$l = other(to$l, tn$l)"; echo "prove force(none, 0, td$l, 0)"; done
  echo "# before and after are silent to each other"; for v in $(seq 0 7); do echo "read ba$v = compare(p$v, new)"; echo "prove force(none, 0, ba$v, 0)"; done; fi
 if [ $t = 7 ]; then for v in $(seq 0 7); do echo "z$v = other(${P[$v]}, p$v)"; echo "read y_$v = z$v"; echo "prove force(zero, 0, y_$v, 0)"; done; fi; done; } > K2_comes_and_goes.obl
