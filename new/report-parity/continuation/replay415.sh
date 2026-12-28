#!/usr/bin/env bash
# Additional check with the historical compiler and only the necessary imports.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
math=$(cd "$1" && pwd)
work=$(mktemp -d)
echo "Temporary proof directory $work" >&2
rev=97a7186740fd5c3fb0c5d483a4a80698a154cc56
git -C "$here" show "$rev:framework-20261223/checks/NeverStops.lean" > "$work/original.txt"
test "$(head -n 1 "$work/original.txt")" = 'import Mathlib'
{
  for m in Algebra.BigOperators.Fin Algebra.Group.Fin.Basic Data.Finset.Prod Tactic.PushNeg Tactic.FinCases Tactic.Linarith; do
    printf 'import Mathlib.%s\n' "$m"
  done
  tail -n +2 "$work/original.txt"
} > "$work/NeverStops.lean"
cp "$here/Count.lean" "$here/Counterexample.lean" "$work/"
# Lean 4.15 uses the old name for this rewrite in the auxiliary counting proof.
sed "s/ite_eq_right h/if_neg h/" "$here/Count.lean" > "$work/Count.lean"
lean --version | grep -F 'version 4.15.0,'
git -C "$math" rev-parse HEAD | grep -Fx 9837ca9d65d9de6fad1ef4381750ca688774e608
paths=$(cd "$math" && lake env printenv LEAN_PATH | python3 -c 'import os,sys;print(os.pathsep.join(os.path.abspath(x) for x in sys.stdin.read().strip().split(os.pathsep) if x))')
cd "$work"
export LEAN_PATH="$work:$paths"
sha256sum NeverStops.lean Counterexample.lean Count.lean
for x in NeverStops Counterexample Count; do
  echo "lean -j2 -o $x.olean $x.lean"
  lean -j2 -o "$x.olean" "$x.lean" | tee "$x.log"
  if grep -q 'sorryAx' "$x.log"; then exit 1; fi
  echo "exit 0"
done
