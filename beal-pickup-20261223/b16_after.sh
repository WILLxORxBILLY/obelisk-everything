#!/bin/bash
# wait for the p = 11 batch, then run the p = 7 symmetric joint search on the open lengths the symmetric law allows
while pgrep -f "b16_joint_sym.py 11" > /dev/null; do sleep 30; done
for m in 26 33 34 40 47; do
  V=$(python3 -c "print(int(($m/7*7*(70)**6)**(1/6))+1)")
  echo "$m 10 $V"
done | xargs -P 4 -L 1 sh -c 'timeout 2000 python3 b16_joint_sym.py 7 $0 $1 $2 1800 >> b16_p7_sym_joint.out 2>&1'
