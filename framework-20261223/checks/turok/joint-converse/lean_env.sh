# source this: sets LEAN_PATH for the local Mathlib build and the Lean 4.36 binary
M=/home/user/leanprover-community/mathlib4
P=$M/.lake/build/lib/lean
for d in $M/.lake/packages/*/; do P=$P:$d.lake/build/lib/lean; done
export LEAN_PATH=$P
LEANBIN=/tmp/claude-0/s/105217169109/scratchpad/lean/lean-4.36.0-linux/bin
