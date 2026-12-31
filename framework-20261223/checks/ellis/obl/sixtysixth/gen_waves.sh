#!/bin/bash
# Writes B1 (text only; obelisk-lang decides every judgment).
# A box in four directions: 16 places, two of them next to each other if all steps from the one to the other are 0 or 1. a = 0000 and z = 1111 are the ends of the longest link. Four places outside: one step back from a, one step on from z, in two directions each.
v=(); n=()
for i in $(seq 0 15); do v+=("$((i&1)) $((i>>1&1)) $((i>>2&1)) $((i>>3&1))"); n+=("p$((i&1))$((i>>1&1))$((i>>2&1))$((i>>3&1))"); done
v+=("-1 0 0 0" "0 0 0 -1" "2 1 1 1" "1 1 1 2"); n+=(o1 o2 o3 o4)
rows=""
for i in ${!n[@]}; do row=""; set -- ${v[i]}; a=$1; b=$2; c=$3; d=$4
  for j in ${!n[@]}; do set -- ${v[j]}; w=$(($1-a)); x=$(($2-b)); y=$(($3-c)); z=$(($4-d)); r=0
    if [ $i != $j ]; then if ((w>=0&&w<=1&&x>=0&&x<=1&&y>=0&&y<=1&&z>=0&&z<=1)) || ((w<=0&&w>=-1&&x<=0&&x>=-1&&y<=0&&y>=-1&&z<=0&&z>=-1)); then r=1; fi; fi
    row+="${row:+,}$r"; done; rows+="${rows:+, }[$row]"; done
{ echo "# B1. The longest link of a box lies in one box only. All 14 other places of the box are next to both its ends. Of the places outside none is."
  echo "model Box {"; echo "  port [$(IFS=,; echo "${n[*]}" | sed 's/,/, /g')]"; echo "  compare = [$rows]"; echo "}"
  echo "case inside = [$(IFS=,; echo "${n[*]:1:14}" | sed 's/,/, /g')]"; echo "case outside = [o1, o2, o3, o4]"; echo "case ends = [p0000, p1111]"
  echo "read all = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]"; echo "read none = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]"; echo "read none4 = [0, 0, 0, 0]"
  echo "read r1 = other(compare(p0000, inside), all)"; echo "prove force(none, 0, r1, 0)"
  echo "read r2 = other(compare(p1111, inside), all)"; echo "prove force(none, 0, r2, 0)"
  echo "read back = [1, 1, 0, 0]"; echo "read on = [0, 0, 1, 1]"
  echo "read r3 = other(compare(p0000, outside), back)"; echo "prove force(none4, 0, r3, 0)"
  echo "read r4 = other(compare(p1111, outside), on)"; echo "prove force(none4, 0, r4, 0)"
  echo "# a shorter link, p0000 - p1000, has places on both sides: o2 is next to both its ends"
  echo "case one = [p0000, p1000]"; echo "read both = [1, 1]"; echo "read none2 = [0, 0]"; echo "read r5 = other(compare(o2, one), both)"; echo "prove force(none2, 0, r5, 0)"
} > B1_longest_link.obl
