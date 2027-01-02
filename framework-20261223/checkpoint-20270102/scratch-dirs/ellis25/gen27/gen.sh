#!/bin/bash
# Writes L1 (text only; obelisk-lang decides every judgment). A piece of the endless net: 5 by 2 points. The test on three sides is made from it.
{ echo "# L1. A piece of the endless net of two dimensions: points pab, a = 0 to 4, b = 0, 1. Neighbours are other. The place is p20."
echo "model Net {"; names=(); for b in 0 1; do for a in 0 1 2 3 4; do names+=("p$a$b"); done; done
echo "  port [$(IFS=,; echo "${names[*]}" | sed 's/,/, /g')]"
rows=""; for b in 0 1; do for a in 0 1 2 3 4; do r=""; for d in 0 1; do for c in 0 1 2 3 4; do e=$((a-c)); f=$((b-d)); v=0; [ $((e*e+f*f)) = 1 ] && v=1; r="$r$v, "; done; done; rows="$rows[${r%, }], "; done; done
echo "  compare = [${rows%, }]"; echo "}"
echo "n0 = other(p20, p20)"; echo "read zero = n0"
n=0; fire(){ local p=$1; shift; for a in $@; do n=$((n+1)); echo "m$n = produce($p, $a)"; p=m$n; done; last=$p; }
echo "# the six: x1 = p00, j1 = p10, d = p20, j2 = p30, x2 = p40, j3 = p21. Firing makes the three edges."
fire p00 p10 p20 p30 p40; e1=$last; fire p10 p20 p30 p40 p21 p20 p30; e2=$last; fire p00 p10 p20 p30 p21 p20 p10; e3=$last
echo "# the place and its three edges are silent to each other, and the loop of the three is the place"
echo "case four = [p20, $e1, $e2, $e3]"
for p in p20 $e1 $e2 $e3; do echo "read w_$p = compare($p, four)"; echo "read none_$p = [0, 0, 0, 0]"; echo "prove force(none_$p, 0, w_$p, 0)"; done
echo "loop = other(other($e1, $e2), $e3)"; echo "h = other(loop, p20)"; echo "read rh = h"; echo "prove force(zero, 0, rh, 0)"
} > L1_test_in_the_net.obl
