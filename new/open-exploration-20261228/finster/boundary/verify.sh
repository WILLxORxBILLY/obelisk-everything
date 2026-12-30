#!/bin/sh
# Run in finster/boundary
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
 (cd "$1" && python3 -B "$2.py") >"$tmp/log"
 cmp "$tmp/log" "$1/$2.log"
 cat "$tmp/log"
}
check lift barrier
check lift barrier_replay
check lift seventh
check lift seventh_replay
check margin data
for d in ports radial probe probe/plus coupling lift margin; do
 check "$d" check
 check "$d" replay
done
for file in ports/Ports.lean radial/Radial.lean probe/Probe.lean probe/plus/Plus.lean coupling/Coupling.lean lift/Spin.lean margin/Gap.lean
do
 echo "lean -j1 $file"
 (cd "${file%/*}" && lean -j1 "${file##*/}") >"$tmp/lean"
 cmp "$tmp/lean" "${file%/*}/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/lean" "$file";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/lean") axiom reports match"
done
echo 'PASS reports 32 through 37. Two readers, native judgments and Lean controls.'
