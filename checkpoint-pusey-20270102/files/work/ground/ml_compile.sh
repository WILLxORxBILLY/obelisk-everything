#!/bin/bash
# compile the Ellis files that need Mathlib, 3 at a time; axioms printed for every theorem by the same method as below
S=/tmp/claude-0/s/503938981348/scratchpad; export PATH=$S/lean/lean-4.15.0-linux/bin:$PATH
C=/home/user/obelisk-everything/framework-20261223/checks; D=$S/work/ground/ml; rm -rf $D; mkdir -p $D
cd $S/ml/mathlib
one(){ f=$1; s=$SECONDS; timeout 900 lake env lean $C/$f.lean > $D/$f.out 2>&1; echo "$f exit $? $((SECONDS-s))s errors:$(grep -c 'error' $D/$f.out) sorry:$(grep -c "declaration uses 'sorry'" $D/$f.out)" >> $D/summary.txt; }
export -f one; export C D
printf '%s\n' EllisFlow EllisHalves EllisGravity EllisFramePlace EllisFrameSign EllisFrameMembers EllisPlaceWays EllisPlaceTime EllisNet EllisFire EllisLaw | xargs -P 3 -I{} bash -c 'one {}'
echo done >> $D/summary.txt
