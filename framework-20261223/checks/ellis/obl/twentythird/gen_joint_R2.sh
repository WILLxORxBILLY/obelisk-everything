#!/bin/bash
# Writes R2 (text only; obelisk-lang decides every judgment). The three pairs of step 102, and on how many of them the first made things are.
{ cat <<'X'
# R2. One pair, x and y. t = [x, y] and s = [y, x] both mean x + y. W discloses t only, V discloses s only (step 102).
model First {
  port [x, y, t, s, W, V]
  compare = [[0, 1, 1, 1, 0, 0], [1, 0, 1, 1, 0, 0], [1, 1, 0, 0, 1, 0], [1, 1, 0, 0, 0, 1], [0, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 0]]
}
c = other(x, y)
ct = other(c, t)
b2 = other(ct, V)
cs = other(c, s)
a3 = other(cs, W)
xt = produce(x, t)
# the three sides of step 102: x and y; W and x+y+t+V; x+y+s+W and V
case side1 = [x, y]
case side2 = [W, b2]
case side3 = [a3, V]
X
see(){ local z=$(echo "$3" | sed 's/1/0/g'); echo "read w_$1_$2 = compare($1, $2)"; echo "read v_$1_$2 = [$3]"; echo "read g_$1_$2 = other(w_$1_$2, v_$1_$2)"; echo "read z_$1_$2 = [$z]"; echo "prove force(z_$1_$2, 0, g_$1_$2, 0)"; }
echo "# each side is other inside and silent to the rest"
see x side1 "0, 1"; see x side2 "0, 0"; see x side3 "0, 0"; see W side1 "0, 0"; see W side2 "0, 1"; see W side3 "0, 0"; see V side1 "0, 0"; see V side2 "0, 0"; see V side3 "1, 0"; see b2 side1 "0, 0"; see b2 side3 "0, 0"
echo "# t is seen on all three sides, and so are s and [x, t]"
see t side1 "1, 1"; see t side2 "1, 0"; see t side3 "1, 0"; see s side1 "1, 1"; see s side2 "0, 1"; see s side3 "0, 1"; see xt side1 "1, 0"; see xt side2 "1, 0"; see xt side3 "1, 0"
} > R2_first_made.obl
