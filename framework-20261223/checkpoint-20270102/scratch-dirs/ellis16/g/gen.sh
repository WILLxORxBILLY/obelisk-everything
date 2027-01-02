#!/bin/bash
# Writes K1 (text only; obelisk-lang decides every judgment). A row of six items s0 .. s5, and apart from it a pair q1, q2.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
{ echo "# K1. A row of six items, and a pair that has no link to it."
P=(s0 s1 s2 s3 s4 s5 q1 q2); echo "model Apart {"; echo "  port [$(J ${P[@]})]"
o=(); for i in 0 1 2 3 4 5 6 7; do r=(); for k in 0 1 2 3 4 5 6 7; do d=$((i-k)); if [ ${d#-} = 1 ] && [ $((i<6)) = $((k<6)) ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done
echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
see(){ local z=$(echo "$3" | sed 's/1/0/g'); echo "read w_$1_$2 = compare($1, $2)"; echo "read v_$1_$2 = [$3]"; echo "read d_$1_$2 = other(w_$1_$2, v_$1_$2)"; echo "read z_$1_$2 = [$z]"; echo "prove force(z_$1_$2, 0, d_$1_$2, 0)"; }
echo "# three links from s0 to s3. The firing of the two in the middle is other to both ends."
echo "l12 = produce(s1, s2)"; echo "case ends3 = [s0, s3]"; see l12 ends3 "1, 1"; see s0 ends3 "0, 0"
echo "# items of size two at most: eleven. No one of them is other to both ends of the row, s0 and s5."
for i in 0 2 3 4; do echo "l$i$((i+1)) = produce(s$i, s$((i+1)))"; done
echo "case small = [s0, s1, s2, s3, s4, s5, l01, l12, l23, l34, l45]"
see s0 small "0, 1, 0, 0, 0, 0, 1, 1, 0, 0, 0"; see s5 small "0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1"
echo "# without the limit, one more firing joins the ends"
echo "t = produce(l12, l34)"; echo "case ends = [s0, s5]"; see t ends "1, 1"
echo "# only start items act: slower, but the row is joined all the same"
echo "k2 = produce(l01, s2)"; echo "k3 = produce(k2, s3)"; echo "k4 = produce(k3, s4)"; echo "k5 = produce(k4, s5)"; see k5 ends "1, 1"
echo "# the pair with no link: what it makes is silent to the row, and to what the row makes"
echo "g = produce(q1, q2)"; echo "case row = [s0, s1, s2, s3, s4, s5, l12, t, k5]"; for a in q1 q2 g; do see $a row "0, 0, 0, 0, 0, 0, 0, 0, 0"; done
} > K1_near_or_never.obl
