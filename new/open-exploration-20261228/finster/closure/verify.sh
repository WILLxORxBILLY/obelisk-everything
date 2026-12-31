#!/bin/sh
set -eu
test -x "$B"
test -n "$LEAN_PATH"
tmp=$(mktemp -d)
trap 'unlink "$tmp/log" 2>/dev/null || true; rmdir "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint; print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__)'
check() {
 echo "$1 / $2"
 (cd "$1" && python3 -B "$2.py") >"$tmp/log"
 cmp "$tmp/log" "$1/$2.log"
 cat "$tmp/log"
}
check ../hinge/wide fixture
check ../hinge/wide check
check ../hinge/wide replay
for d in contact support rival force sharp; do
 check "$d" check
 check "$d" replay
done
for f in contact/Contact.lean support/Support.lean rival/Rival.lean force/Force.lean sharp/Sharp.lean
do
 echo "lean -j1 $f"
 (cd "$(dirname "$f")" && lean -j1 "$(basename "$f")") >"$tmp/log"
 cmp "$tmp/log" "$(dirname "$f")/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/log" "$f";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/log") axiom reports match"
done
echo 'PASS Reports 56–60, two readers, native signs, Report 53 continuum controls and Lean scalar checks.'
