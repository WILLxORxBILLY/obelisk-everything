#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment). What is new in a disclosed thing.
{ cat <<'X'
# S1. The model of step 102: x and y, the disclosed t and s, and their readers W and V.
model First {
  port [x, y, t, s, W, V]
  compare = [[0, 1, 1, 1, 0, 0], [1, 0, 1, 1, 0, 0], [1, 1, 0, 0, 1, 0], [1, 1, 0, 0, 0, 1], [0, 0, 1, 0, 0, 0], [0, 0, 0, 1, 0, 0]]
}
p = produce(x, y)
p2 = produce(y, x)
c = other(x, y)
ct = other(c, t)
b2 = other(ct, V)
cs = other(c, s)
a3 = other(cs, W)
case side1 = [x, y]
case side2 = [W, b2]
case side3 = [a3, V]
k = other(p, t)
X
see(){ local z=$(echo "$3" | sed 's/1/0/g'); echo "read w_$1_$2 = compare($1, $2)"; echo "read v_$1_$2 = [$3]"; echo "read g_$1_$2 = other(w_$1_$2, v_$1_$2)"; echo "read z_$1_$2 = [$z]"; echo "prove force(z_$1_$2, 0, g_$1_$2, 0)"; }
echo "# what x and y really make, [x, y] and [y, x], is on side 1 only"
for a in p p2; do see $a side1 "1, 1"; see $a side2 "0, 0"; see $a side3 "0, 0"; done
echo "# the disclosed t is on all three"
see t side1 "1, 1"; see t side2 "1, 0"; see t side3 "1, 0"
echo "# the rest k is not zero. x and y do not see it, and W does."
echo "n0 = other(x, x)"; echo "read zero = n0"; echo "read rk = k"; echo "refute force(zero, 0, rk, 0)"; see k side1 "0, 0"; echo "case readers = [W, V]"; see k readers "1, 0"
} > S1_what_is_new.obl
cat > S2_no_item_tells.obl <<'X'
# S2. x and y, and one reader for each of the four ways to answer them. None tells [x, y] from [y, x].
model Four {
  port [x, y, r00, r01, r10, r11]
  compare = [[0, 1, 0, 0, 1, 1], [1, 0, 0, 1, 0, 1], [0, 0, 0, 0, 0, 0], [0, 1, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0], [1, 1, 0, 0, 0, 0]]
}
p = produce(x, y)
p2 = produce(y, x)
case all = [x, y, r00, r01, r10, r11]
read a = compare(p, all)
read b = compare(p2, all)
read d = other(a, b)
read none = [0, 0, 0, 0, 0, 0]
prove force(none, 0, d, 0)
X
