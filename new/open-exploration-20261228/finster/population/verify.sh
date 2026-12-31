#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint;assert __debug__;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__)'
for f in lift/Anchor.lean compression/Threshold.lean correspondence/Prefix.lean adversary/Graeffe.lean door/Door.lean scalar/Scalar.lean; do
 t=$(dirname "$f")
 programs="check replay"
 for p in $programs; do
   (cd "$t"; python3 -B "$p.py") >"$d/log"
   cmp "$d/log" "$t/$p.log"
   echo "$t/$p log matched"
 done
 (cd "$t"; lean -j1 "$(basename "$f")") >"$d/log"
 cmp "$d/log" "$t/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$d/log" "$f";then exit 1;fi
 echo "$f $(grep -c 'axioms' "$d/log") axiom reports"
done
