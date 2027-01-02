#!/bin/sh
# bisection for the gain at which the greatest rest state jumps to total sending > thr
n=$1; rule=$2; lam=$3; lo=$4; hi=$5; thr=$6; shift 6
while [ $(echo "$hi - $lo > 0.0005" | bc -l) = 1 ]; do
  mid=$(echo "($lo + $hi)/2" | bc -l)
  t=$(./tr $n $rule $lam state gam=$mid "$@" | grep total | awk '{print $3}' | tr -d ';')
  if [ $(echo "$t > $thr" | bc -l) = 1 ]; then hi=$mid; else lo=$mid; fi
done
printf "n=%s rule %s lam %s: greatest state jumps to the spread branch (total > %s) between %.4f and %.4f\n" $n $rule $lam $thr $lo $hi
