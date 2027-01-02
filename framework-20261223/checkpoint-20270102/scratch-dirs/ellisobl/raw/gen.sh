#!/bin/bash
# Writes the 7 longer .obl files of ELLIS-FORCED.md. It only writes text; obelisk-lang decides every judgment.
set -e; J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
B(){ local x=$1 y=$2; echo $(( ((x&amp;1)*((y&gt;&gt;1)&amp;1) + ((x&gt;&gt;1)&amp;1)*(y&amp;1) + ((x&gt;&gt;2)&amp;1)*((y&gt;&gt;3)&amp;1) + ((x&gt;&gt;3)&amp;1)*((y&gt;&gt;2)&amp;1)) % 2 )); }
names(){ cat &lt;&lt;'E'
v0 = other(p1, p1)
v1 = other(p1, v0)
v2 = other(p2, v0)
v3 = other(p1, p2)
v4 = other(p3, v0)
v5 = other(p1, p3)
v6 = other(p2, p3)
v7 = other(other(p1, p2), p3)
v8 = other(p4, v0)
v9 = other(p1, p4)
v10 = other(p2, p4)
v11 = other(other(p1, p2), p4)
v12 = other(p3, p4)
v13 = other(other(p1, p3), p4)
v14 = other(other(p2, p3), p4)
v15 = other(other(other(p1, p2), p3), p4)
case meanings = [v0, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15]
E
for i in $(seq 1 15); do echo "read r$i = compare(v$i, meanings)"; done; }
M2="[[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]]"
H(){ echo "model $1 {"; echo "  port [p1, p2, p3, p4]"; echo "  compare = $2"; echo "}"; names; }
S1="read something = [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]"
T=(); for i in $(seq 1 15); do T+=("turn(v$i)"); done; A="[$(J "${T[@]}")]"; R="reuse(meanings,"; C="compile(meanings,"
{ echo "# E2. Two pairs, all 16 meanings. With every actor admitted, any one question forces the whole. Keep one item and it is a level."
echo "# A pair is a level exactly while no joint act is admitted; and while it is one, the other pair never shows in it."
H TwoPairs "$M2"; echo "$S1"; echo "prove $R something, $A)"
for i in $(seq 1 15); do echo "refute $R r$i, $A)"; echo "prove $C r$i, $A, 16)"; done
echo "# keep the item v_j: only the actors silent to it act. Its question is a level; and it is the only one-question level."
for j in $(seq 1 15); do l=(); for i in $(seq 1 15); do [ "$(B $i $j)" = 0 ] &amp;&amp; l+=("turn(v$i)"); done; K="[$(J "${l[@]}")]"
echo "prove $R r$j, $K)"; echo "prove $C r$j, $K, 2)"; for i in $(seq 1 15); do if [ $i != $j ]; then echo "refute $R r$i, $K)"; fi; done; done
echo "# one pair by itself"; N="turn(v1), turn(v2), turn(v3), turn(v4), turn(v8), turn(v12)"
echo "read here = [r1, r2]"; echo "read there = [r4, r8]"
echo "prove $R here, [$N])"; echo "prove $R there, [$N])"; echo "prove $C here, [$N], 4)"
echo "refute covers([r1, r2], r4)"; echo "refute covers([r1, r2], r8)"; echo "prove force(here, 0, r4, \"free\")"
echo "# any one joint act ends both levels, and then the other pair shows: the least level is everything"
for k in 5 6 7 9 10 11 13 14 15; do for w in here there; do echo "refute $R $w, [$N, turn(v$k)])"; done; echo "prove $C here, [$N, turn(v$k)], 16)"; done
} &gt; E2_levels_two_pairs.obl
{ echo "# E3. The arrow. A turn is undoable at the full level for every actor; a firing (produce) never is. Two pairs, all actors."
H TwoPairs "$M2"; echo "$S1"; echo "read whole = [r1, r2, r4, r8]"
for i in $(seq 1 15); do echo "prove reversible(meanings, whole, whole, [turn(v$i)])"; echo "refute reversible(meanings, whole, whole, [produce(v$i)])"; echo "prove $R whole, [produce(v$i)])"; done
for j in $(seq 1 15); do for i in $(seq 1 15); do if [ "$(B $i $j)" = 0 ]; then echo "prove reversible(meanings, r$j, r$j, [turn(v$i)])"; fi; done; done
} &gt; E3_arrow.obl
Q=(q0 a b c)
{ cat &lt;&lt;'E'
# E4. The averaging problem is the comparison. Two patches x, y, every ordered pair of meanings of one pair (16 cases).
# The free law (a turn) commutes with fusing the patches. The paid law (the charge: does it act?) misses by exactly B(x, y).
model OnePair {
  port [a, b]
  compare = [[0, 1], [1, 0]]
}
q0 = other(a, a)
c = other(a, b)
E
x=(); y=(); s=(); b=(); for i in 0 1 2 3; do for j in 0 1 2 3; do echo "s$i$j = other(${Q[$i]}, ${Q[$j]})"; echo "b$i$j = compare(${Q[$i]}, ${Q[$j]})"; x+=(${Q[$i]}); y+=(${Q[$j]}); s+=(s$i$j); b+=(b$i$j); done; done
echo "case xs = [$(J "${x[@]}")]"; echo "case ys = [$(J "${y[@]}")]"; echo "case ss = [$(J "${s[@]}")]"
for n in x y s; do for h in a b; do echo "read $n$h = compare($h, ${n}s)"; done; done; echo "read B = [$(J "${b[@]}")]"
cat &lt;&lt;'E'
read zero = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
# the charge, read off the answers: something, that is xa or xb
read xab = change(xa, xb)
read yab = change(ya, yb)
read sab = change(sa, sb)
read xsum = other(xa, xb)
read ysum = other(ya, yb)
read ssum = other(sa, sb)
read lawx = other(xsum, xab)
read lawy = other(ysum, yab)
read lawfirst = other(lawx, lawy)
read fusefirst = other(ssum, sab)
read gap = other(lawfirst, fusefirst)
read miss = other(gap, B)
# the gap is B, in every case
prove force(zero, 0, miss, 0)
prove force(B, 0, gap, 0)
prove force(B, 1, gap, 1)
# the fused patch does not know its own gap, and does not recover the fused law
read fused = [sa, sb]
refute covers([sa, sb], gap)
refute covers([sa, sb], lawfirst)
prove force(fused, 0, gap, 0)
prove force(fused, 1, gap, "free")
# least repair: one bit, the comparison of the two patches
prove covers([sa, sb, B], lawfirst)
# free laws have no gap: the questions themselves fuse exactly
read fa = other(xa, ya)
read fb = other(xb, yb)
read misa = other(fa, sa)
read misb = other(fb, sb)
prove force(zero, 0, misa, 0)
prove force(zero, 0, misb, 0)
# the gap costs two changes and cannot be had for one
prove build([xa, xb, ya, yb], [gap], 2)
refute build([xa, xb, ya, yb], [gap], 1)
E
n=0; for t in a b c; do for i in 0 1 2 3; do for j in 0 1 2 3; do n=$((n+1)); echo "d$n = other(turn($t, s$i$j), other(turn($t, ${Q[$i]}), turn($t, ${Q[$j]})))"; echo "read e$n = d$n"; echo "read z$n = q0"; echo "prove force(z$n, 0, e$n, 0)"; done; done; done
} &gt; E4_averaging.obl
W(){ local n=$1 x e s i; shift; CH=(); AC=(); for x in $(seq 0 $(((1&lt;&lt;n)-1))); do s=0; for i in $(seq 0 $((n-1))); do s=$((s+((x&gt;&gt;i)&amp;1))); done; for e in "$@"; do s=$((s+((x&gt;&gt;${e%-*})&amp;1)*((x&gt;&gt;${e#*-})&amp;1))); done; s=$((s%2)); CH+=($s); if [ $s = 1 ]; then AC+=("turn(v$x)"); fi; done; NA=${#AC[@]}; CH="[$(J "${CH[@]}")]"; AC="[$(J "${AC[@]}")]"; }
W 4 0-1 2-3
{ echo "# E8a. The chain's worlds: only words that act are actors. Two started pairs (two witnesses): $NA words act, each touches one witness."
echo "# So each witness is a level by itself, and the other never shows in it. The charge (acts or reads) is a level too."
H World "$M2"; echo "read acts = $CH"; echo "read one = [r1, r2]"; echo "read two = [r4, r8]"
for w in acts one two; do echo "prove $R $w, $AC)"; done; echo "prove $C r1, $AC, 4)"; echo "refute covers([r1, r2], r4)"; } &gt; E8a_two_witnesses.obl
W 4 0-1 0-2 1-2 2-3
{ echo "# E8b. Step 59's world: the pair u = p1, v = p2, its disclosed trace t = p3, the reader W = p4. $NA words act."
echo "# The start pair is no longer a level: any one question forces the whole. The charge is still a level."
H World "[[0, 1, 1, 0], [1, 0, 1, 0], [1, 1, 0, 1], [0, 0, 1, 0]]"; echo "read acts = $CH"; echo "read start = [r1, r2]"
echo "# this is the charge row of checks/obl/11_one_witness.obl"; echo "read row11 = [0, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0]"; echo "read bad = other(acts, row11)"
echo "read zero = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"; echo "prove force(zero, 0, bad, 0)"; echo "prove $R acts, $AC)"; echo "refute $R start, $AC)"
for i in $(seq 1 15); do echo "refute $R r$i, $AC)"; echo "prove $C r$i, $AC, 16)"; done; } &gt; E8b_one_disclosure.obl
W 6 0-1 2-3 4-5
{ echo "# E8c. Three witnesses: 64 meanings, $NA words act (they touch one or all three). No witness is a level any more: one question forces the whole."
echo "model World {"; echo "  port [p1, p2, p3, p4, p5, p6]"; echo "  compare = [[0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [0, 0, 0, 1, 0, 0], [0, 0, 1, 0, 0, 0], [0, 0, 0, 0, 0, 1], [0, 0, 0, 0, 1, 0]]"; echo "}"; echo "v0 = other(p1, p1)"
for x in $(seq 1 63); do h=0; for i in 1 2 3 4 5; do if [ $x -ge $((1&lt;&lt;i)) ]; then h=$i; fi; done; echo "v$x = other(v$((x^(1&lt;&lt;h))), p$((h+1)))"; done
v=(); for x in $(seq 0 63); do v+=(v$x); done; echo "case meanings = [$(J "${v[@]}")]"; for i in 1 2 4 8 16 32; do echo "read r$i = compare(v$i, meanings)"; done
echo "read acts = $CH"; echo "read one = [r1, r2]"; echo "prove $R acts, $AC)"; echo "refute $R one, $AC)"; for i in 1 2 4 8 16 32; do echo "prove $C r$i, $AC, 64)"; done
L="turn(v1), turn(v2), turn(v3), turn(v4), turn(v8), turn(v12), turn(v16), turn(v32), turn(v48)"
echo "# without the acts of all three, each is a level; one joint act is enough to end it"
echo "prove $R one, [$L])"; echo "refute $R one, [$L, turn(v21)])"; echo "prove $C r1, [$L, turn(v21)], 64)"; } &gt; E8c_three_witnesses.obl
{ echo "# E4b. Three patches, 64 cases. The gap of the paid law is the parity of the number of other pairs among them."; echo "model Patches {"; echo "  case [c0]"; echo "}"
i=0; for n in x y z; do for h in a b; do o=(); for t in $(seq 0 63); do o+=($(((t&gt;&gt;i)&amp;1))); done; echo "read $n$h = [$(J "${o[@]}")]"; i=$((i+1)); done; done
for n in x y z; do echo "read t$n = change(${n}a, ${n}b)"; echo "read u$n = other(${n}a, ${n}b)"; echo "read law$n = other(u$n, t$n)"; done
cat &lt;&lt;'E'
read sa1 = other(xa, ya)
read sa = other(sa1, za)
read sb1 = other(xb, yb)
read sb = other(sb1, zb)
read ts = change(sa, sb)
read us = other(sa, sb)
read fusefirst = other(us, ts)
read l1 = other(lawx, lawy)
read lawfirst = other(l1, lawz)
read gap = other(fusefirst, lawfirst)
# the comparison of each two patches, B = (a of one, b of the other) + (b of one, a of the other)
E
for p in xy yz xz; do f=${p:0:1}; g=${p:1:1}; echo "read m$p = change(${f}a, ${g}b)"; echo "read n$p = change(${f}b, ${g}a)"; echo "read B$p = other(m$p, n$p)"; done
cat &lt;&lt;'E'
read p1 = other(Bxy, Byz)
read pairs = other(p1, Bxz)
prove covers([pairs], gap)
prove force(pairs, 0, gap, 0)
prove force(pairs, 1, gap, 1)
refute covers([sa, sb], gap)
# three mutually other patches: an odd number of other pairs, so there is a gap; make two silent and it closes
read two = change(Bxy, Byz)
read three = change(two, Bxz)
prove force(three, 1, gap, 1)
E
} &gt; E4b_three_patches.obl
