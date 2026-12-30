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
for d in stability split attack wide selector; do
 check "$d" check
 if test "$d" = wide; then
   check wide transfer
   check wide native8
 fi
 check "$d" replay
done
for f in stability/Stability.lean split/Split.lean attack/Masks.lean wide/Wide.lean isolation/Isolate.lean selector/History.lean
do
 echo "lean -j1 $f"
 (cd "$(dirname "$f")" && lean -j1 "$(basename "$f")") >"$tmp/log"
 cmp "$tmp/log" "$(dirname "$f")/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/log" "$f";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/log") axiom reports match"
done
echo 'PASS Reports 44–49, two readers of finite certificates, native comparisons, Lean scalar controls.'
