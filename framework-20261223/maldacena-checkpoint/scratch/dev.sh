#!/bin/bash
# dev.sh base : compile the finished part to an olean; dev.sh run FILE : compile FILE on top of it
S=<scratch>; cd $S/lean/mathlib; export PATH=$PWD/../lean-4.15.0-linux/bin:$PATH
LP=$(lake env printenv LEAN_PATH | tr ':' '\n' | sed "s#^\./#$PWD/#" | tr '\n' ':'); export LEAN_PATH=$LP$S/lean/ol; cd $S/lean/ol
[ $1 = base ] && exec timeout 100 lean --root=$S/lean/ol -o $S/lean/ol/BSBase.olean $S/lean/ol/BSBase.lean
exec timeout 100 lean $2
