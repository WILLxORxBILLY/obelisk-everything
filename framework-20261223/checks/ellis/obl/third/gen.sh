#!/bin/bash
# Writes the .obl files T1 to T5. Text only; every judgment is decided by obelisk-lang.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
bit(){ echo $((($1>>$2)&1)); }
B(){ local x=$1 y=$2 n=$3 i s=0; for ((i=0;i<n;i+=2)); do s=$((s^(((x>>i)&1)&((y>>(i+1))&1))^(((x>>(i+1))&1)&((y>>i)&1)))); done; R=$s; }
Q(){ local x=$1 n=$2 i s=0; for ((i=0;i<n;i+=2)); do s=$((s^(((x>>i)|(x>>(i+1)))&1))); done; R=$s; }
words(){ local n=$1 x h i; echo "v0 = other(p1, p1)"; for ((x=1;x<(1<<n);x++)); do h=0; for ((i=1;i<n;i++)); do [ $x -ge $((1<<i)) ] && h=$i; done; echo "v$x = other(v$((x^(1<<h))), p$((h+1)))"; done; }
M4="model Frame {
  port [p1, p2, p3, p4]
  compare = [[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]
}"
M6="model Frame {
  port [p1, p2, p3, p4, p5, p6]
  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 1, 0]]
}"
acts2=(1 2 3 4 8 12)
{ echo "# T1. Two charge planes: the six charged profiles are two halves. Across the halves all are silent, inside a half all are other."
echo "# Fuse one of each half: the result is uncharged. Fuse two of one half: the result is charged."
echo "$M4"; words 4; v=(); for a in ${acts2[@]}; do v+=(v$a); done; echo "case charged = [$(J ${v[@]})]"; echo "read half = [0, 0, 0, 1, 1, 1]"
for k in 0 1 2 3 4 5; do a=${acts2[$k]}; h=$((k/3)); w=(); for j in 0 1 2 3 4 5; do if [ $j = $k ]; then w+=(2); else w+=($((j/3))); fi; done
 echo "read who$a = [$(J ${w[@]})]"; echo "read c$a = compare(v$a, charged)"; echo "prove force(who$a, $((1-h)), c$a, 0)"; echo "prove force(who$a, $h, c$a, 1)"
 f=(); for b in ${acts2[@]}; do echo "f${a}_$b = other(v$a, v$b)"; f+=(f${a}_$b); done; echo "case fused$a = [$(J ${f[@]})]"
 echo "read xa$a = compare(v2, fused$a)"; echo "read xb$a = compare(v1, fused$a)"; echo "read xd$a = compare(v8, fused$a)"; echo "read xe$a = compare(v4, fused$a)"
 echo "read xm$a = other(xa$a, xb$a)"; echo "read xn$a = change(xa$a, xb$a)"; echo "read xs$a = other(xm$a, xn$a)"; echo "read xo$a = other(xd$a, xe$a)"; echo "read xq$a = change(xd$a, xe$a)"; echo "read xt$a = other(xo$a, xq$a)"
 echo "read charge$a = other(xs$a, xt$a)"; echo "prove force(who$a, $((1-h)), charge$a, 0)"; echo "prove force(who$a, $h, charge$a, 1)"; done; } > T1_two_halves.obl
{ echo "# T2. Two charge planes: no charged profile is other to one of the first half and to one of the second at once. So the halves never meet."
echo "$M4"; words 4; v=(); for a in ${acts2[@]}; do v+=(v$a); done; echo "case charged = [$(J ${v[@]})]"; echo "read zero = [0, 0, 0, 0, 0, 0]"
for a in ${acts2[@]}; do echo "read c$a = compare(v$a, charged)"; done
for a in 1 2 3; do for b in 4 8 12; do echo "read j${a}_$b = change(c$a, c$b)"; echo "prove force(zero, 0, j${a}_$b, 0)"; done; done; } > T2_halves_never_meet.obl
{ echo "# T3. Three charge planes: 36 charged profiles. For every two of them, x and y, the list zs names one that is other to both. No halves."
echo "$M6"; words 6; A=(); for x in $(seq 1 63); do Q $x 6; [ $R = 1 ] && A+=($x); done; o=(); for x in ${A[@]}; do o+=(1); done; echo "read all = [$(J ${o[@]})]"
B0=(); for x in $(seq 0 63); do for y in $(seq 0 63); do B $x $y 6; B0+=($R); done; done
v=(); for x in ${A[@]}; do v+=(v$x); done; echo "case ys = [$(J ${v[@]})]"
for i in 0 1 2 3 4 5; do echo "read y$i = compare(v$((1<<(i^1))), ys)"; done
for x in ${A[@]}; do z=(); for y in ${A[@]}; do for w in ${A[@]}; do if [ ${B0[$((x*64+w))]} = 1 ] && [ ${B0[$((y*64+w))]} = 1 ]; then z+=($w); break; fi; done; done
 v=(); for w in ${z[@]}; do v+=(v$w); done; echo "case z$x = [$(J ${v[@]})]"; echo "read x$x = compare(v$x, z$x)"; echo "prove force(all, 1, x$x, 1)"
 for i in 0 1 2 3 4 5; do echo "read z${x}_$i = compare(v$((1<<(i^1))), z$x)"; done
 for i in 0 2 4; do j=$((i+1)); echo "read g${x}_$i = change(y$i, z${x}_$j)"; echo "read h${x}_$i = change(y$j, z${x}_$i)"; echo "read k${x}_$i = other(g${x}_$i, h${x}_$i)"; done
 echo "read l$x = other(k${x}_0, k${x}_2)"; echo "read b$x = other(l$x, k${x}_4)"; echo "prove force(all, 1, b$x, 1)"
 for i in 0 2 4; do j=$((i+1)); echo "read u${x}_$i = other(z${x}_$i, z${x}_$j)"; echo "read w${x}_$i = change(z${x}_$i, z${x}_$j)"; echo "read s${x}_$i = other(u${x}_$i, w${x}_$i)"; done
 echo "read r$x = other(s${x}_0, s${x}_2)"; echo "read q$x = other(r$x, s${x}_4)"; echo "prove force(all, 1, q$x, 1)"; done; } > T3_three_no_halves.obl
cat > T4_full_silent_set.obl <<'E'
# T4. A full silent set of two planes (step 66): three matched members. Cases: the four ways their signs can go together.
# 0 = the sign the member has in the set. The third is the other two fused (0 when they agree).
model Directions {
  case [d0, d1, d2, d3]
}
read f1 = [0, 0, 1, 1]
read f2 = [0, 1, 0, 1]
read f3 = other(f1, f2)
# same = the one case in which every member has its sign. The other three each change two.
read same = [1, 0, 0, 0]
# one member never says it: two cases agree with it
prove force(f1, 0, same, "free")
prove force(f2, 0, same, "free")
prove force(f3, 0, same, "free")
refute covers([f1], same)
refute covers([f2], same)
refute covers([f3], same)
# any two members say it, and then the third is forced
prove covers([f1, f2], same)
prove covers([f2, f3], same)
prove covers([f1, f3], same)
prove covers([f1, f2], f3)
# the sum of the three cannot say it
read s1 = other(f1, f2)
read s = other(s1, f3)
refute covers([s], same)
E
