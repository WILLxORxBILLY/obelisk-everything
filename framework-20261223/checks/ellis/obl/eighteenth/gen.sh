#!/bin/bash
# Writes S1 (text only; obelisk-lang decides every judgment). A cube of eight items c0 .. c7, and inside its world a line with one branch.
J(){ local IFS=,; echo "$*" | sed 's/,/, /g'; }
{ echo "# S1. The start is a cube: two items are other when their numbers differ in one binary digit."
echo "model Cube {"; echo "  port [c0, c1, c2, c3, c4, c5, c6, c7]"
o=(); for i in 0 1 2 3 4 5 6 7; do r=(); for k in 0 1 2 3 4 5 6 7; do x=$((i^k)); if [ $x = 1 ] || [ $x = 2 ] || [ $x = 4 ]; then r+=(1); else r+=(0); fi; done; o+=("[$(J ${r[@]})]"); done
echo "  compare = [$(J "${o[@]}" | sed 's/,  */, /g')]"; echo "}"
n=0; fire(){ local p=$1; shift; for a in $@; do n=$((n+1)); echo "m$n = produce($p, c$a)"; p=m$n; done; last=$p; }
echo "# three items that the cube makes"
fire c5 1 3 2; t5=$last; fire c7 5 4 1 5; t6=$last; fire c7 6 3 1 0 2; t7=$last
echo "# with five of the start items they form a line of seven with a branch at the third"
T=(c0 c1 c3 c7 c6 $t5 $t6 $t7); echo "case branched = [$(J ${T[@]})]"; echo "read none = [0, 0, 0, 0, 0, 0, 0, 0]"
L=("0 1" "1 2" "2 3" "3 4" "4 5" "5 6" "2 7")
for i in 0 1 2 3 4 5 6 7; do r=(); for k in 0 1 2 3 4 5 6 7; do v=0; for l in "${L[@]}"; do if [ "$l" = "$i $k" ] || [ "$l" = "$k $i" ]; then v=1; fi; done; r+=($v); done
echo "read w$i = compare(${T[$i]}, branched)"; echo "read v$i = [$(J ${r[@]})]"; echo "read d$i = other(w$i, v$i)"; echo "prove force(none, 0, d$i, 0)"; done
} > S1_cube_and_line.obl
