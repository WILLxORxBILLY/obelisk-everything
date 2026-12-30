#!/bin/sh
# Run inside finster/joint
set -eu
test -x "${B:?export B as in REPLAY.md}"
test -n "${LEAN_PATH:?matching Mathlib needed}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,flint;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"python-flint",flint.__version__)'
check() {
 dir=$1
 log=$2
 shift 2
 echo "$dir / $*"
 (cd "$dir" && python3 -B "$@") >"$tmp/log"
 cmp "$tmp/log" "$dir/$log.log"
 cat "$tmp/log"
}
for d in conditional even rank
do
 if [ "$d" = rank ];then check rank check check.py;else check "$d" build build.py;fi
 check "$d" replay replay.py
done
check split replay replay.py
check split crosscheck crosscheck.py
check split growth crosscheck.py --growth
check tube check check.py
check tube replay replay.py
check dplus check check.py
check cutoff check check.py
check cutoff replay replay.py
check mark check check.py
for file in conditional/Rows.lean even/Blur.lean split/Probe.lean rank/Rank.lean mark/Marks.lean tube/Tube.lean cutoff/Cap.lean
do
 echo "lean -j1 $file"
 (cd "${file%/*}" && lean -j1 "${file#*/}") >"$tmp/lean"
 cmp "$tmp/lean" "${file%/*}/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/lean" "$file";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/lean") axiom reports match"
done
echo 'PASS reports 20 through 26. Exact checks, native frame replay and Lean controls.'
