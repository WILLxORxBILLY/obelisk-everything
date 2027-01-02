S=/tmp/claude-0/s/503938981348/scratchpad/work/ground/p286; M=/tmp/claude-0/s/503938981348/scratchpad/ml/mathlib; export PATH=/tmp/claude-0/s/503938981348/scratchpad/lean/lean-4.15.0-linux/bin:$PATH; cd $M; LP=$(lake env printenv LEAN_PATH | tr ':' '\n' | sed "s|^\./|$M/|" | paste -sd:)
lx(){ (cd $S; LEAN_PATH=$LP:$S timeout ${T:-200} lean "$@"); }
