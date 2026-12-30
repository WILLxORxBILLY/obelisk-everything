#!/bin/sh
# Run in finster/descent
set -eu
test -x "${B:?set B as in Replay.md}"
test -n "${LEAN_PATH:?matching Mathlib needed}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__)'
check() {
 echo "$1 / $2"
 if [ "$1/$2" = interleaved/check ];then
    (cd "$1" && python3 -B check.py && python3 -B verify.py) >"$tmp/log"
 else
    (cd "$1" && python3 -B "$2.py") >"$tmp/log"
 fi
 cmp "$tmp/log" "$1/$2.log"
 cat "$tmp/log"
}
check observer native
check observer rays
for d in observer exchange mark interleaved flags; do
 check "$d" check
 check "$d" replay
done
for file in observer/Bridge.lean exchange/Extend.lean mark/Filtration.lean interleaved/Power.lean flags/Flags.lean
do
 echo "lean -j1 $file"
 (cd "${file%/*}" && lean -j1 "${file#*/}") >"$tmp/lean"
 cmp "$tmp/lean" "${file%/*}/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/lean" "$file";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/lean") axiom reports match"
done
echo 'PASS reports 27 through 31. Two exact readers, native frame tests and Lean controls.'
