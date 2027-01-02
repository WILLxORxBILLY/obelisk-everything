#!/bin/bash
# dev.sh olean NAME | run NAME, for files in shape/ol
S=<scratch>; cd $S/lean/mathlib; export PATH=$PWD/../lean-4.15.0-linux/bin:$PATH
LP=$(lake env printenv LEAN_PATH | tr ':' '\n' | sed "s#^\./#$PWD/#" | tr '\n' ':'); export LEAN_PATH=$LP$S/shape/ol; cd $S/shape/ol
[ $1 = olean ] && exec timeout 100 lean --root=$S/shape/ol -o $S/shape/ol/$2.olean $2.lean
exec timeout 100 lean $2.lean
