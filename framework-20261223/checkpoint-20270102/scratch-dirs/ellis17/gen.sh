#!/bin/bash
# Writes H1 (text only; obelisk-lang decides every judgment). A row of eight items; the way from s0 to s7 at depth 1, 2, 3.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
{ echo "# H1. A row of eight items: each is other to the next one, and silent to the rest."
echo "model Row {"; echo "  port [s0, s1, s2, s3, s4, s5, s6, s7]"
o=(); for i in 0 1 2 3 4 5 6 7; do r=(); for k in 0 1 2 3 4 5 6 7; do if [ $((i-k)) = 1 ] || [ $((k-i)) = 1 ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done
echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
echo "n0 = other(s0, s0)"; echo "read zero = n0"
see(){ local z=$(echo "$3" | sed 's/1/0/g'); echo "read w_$1_$2 = compare($1, $2)"; echo "read v_$1_$2 = [$3]"; echo "read d_$1_$2 = other(w_$1_$2, v_$1_$2)"; echo "read z_$1_$2 = [$z]"; echo "prove force(z_$1_$2, 0, d_$1_$2, 0)"; }
for i in 0 2 4 6; do echo "a$i = produce(s$i, s$((i+1)))"; done; echo "b0 = produce(a0, a2)"; echo "b4 = produce(a4, a6)"; echo "c0 = produce(b0, b4)"
echo "# depth 1: four stretches of two. The way s0, a0, a2, a4, a6, s7: each is other to the next only."
echo "case one = [s0, a0, a2, a4, a6, s7]"; see s0 one "0, 1, 0, 0, 0, 0"; see a0 one "1, 0, 1, 0, 0, 0"; see a2 one "0, 1, 0, 1, 0, 0"; see a4 one "0, 0, 1, 0, 1, 0"; see a6 one "0, 0, 0, 1, 0, 1"; see s7 one "0, 0, 0, 0, 1, 0"
echo "# depth 2: two stretches of four. The way s0, b0, b4, s7."
echo "case two = [s0, b0, b4, s7]"; see s0 two "0, 1, 0, 0"; see b0 two "1, 0, 1, 0"; see b4 two "0, 1, 0, 1"; see s7 two "0, 0, 1, 0"
echo "# depth 3: one stretch of eight. The way s0, c0, s7."
echo "case three = [s0, c0, s7]"; see s0 three "0, 1, 0"; see c0 three "1, 0, 1"; see s7 three "0, 1, 0"
echo "# size cannot be read from a meaning: fire s0 with s1, and what comes out with s1 again. The meaning is that of s0."
echo "g1 = produce(s0, s1)"; echo "g2 = produce(g1, s1)"; echo "h = other(g2, s0)"; echo "read rh = h"; echo "prove force(zero, 0, rh, 0)"
} > H1_halving.obl
