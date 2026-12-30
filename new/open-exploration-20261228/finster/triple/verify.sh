#!/bin/sh
set -eu
test -x "${B:?set B as in Replay.md}"
test -n "${LEAN_PATH:?Mathlib is required}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 --version
lean --version
g++ --version | head -1
python3 -B -c 'import sympy,numpy,flint;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__)'
check() {
 echo "$1 / $2"
 (cd "$1" && python3 -B "$2.py") >"$tmp/log"
 cmp "$tmp/log" "$1/$2.log"
 cat "$tmp/log"
}
check radial sign
check split constants
check hunt controls
for d in radial split hunt rooted caps upper; do
 check "$d" check
 check "$d" replay
done
for f in radial/Root.lean split/Split.lean hunt/Spinor.lean rooted/Roots.lean caps/Caps.lean upper/Upper.lean
do
 echo "lean -j1 $f"
 (cd "${f%/*}" && lean -j1 "${f##*/}") >"$tmp/report"
 cmp "$tmp/report" "${f%/*}/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/report" "$f";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/report") axiom reports match"
done
echo "PASS reports 38 through 43. Two readers, native judgments and Lean controls."
