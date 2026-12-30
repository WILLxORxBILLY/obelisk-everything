#!/bin/sh
# From finster/support with matching Mathlib build in LEAN_PATH
set -eu
test -x "${B:?export B as in REPLAY.md}"
python3 --version
lean --version
python3 -B -c 'import sympy,numpy,zstandard;print("SymPy",sympy.__version__,"NumPy",numpy.__version__,"zstandard",zstandard.__version__)'
tmp=$(mktemp -d)
run() {
 folder=$1
 logfile=$2.log
 shift 2
 echo "$folder / $*"
 (cd "$folder"
  for program in "$@"; do python3 -B "$program.py"; done
 ) >"$tmp/check"
 cmp "$tmp/check" "$folder/$logfile"
 cat "$tmp/check"
}
run triples check certify harmonic replay
run mixed check edges replay
for script in rank replay independent stars; do run codes "$script" "$script";done
run split check check
run rank check check
run mark check check
run mark hierarchy hierarchy
run ../structure/planes check check
run ../structure/bridge check check
for file in triples/Triple.lean mixed/Midpoint.lean codes/Controls.lean split/Contact.lean mark/Selector.lean rank/Support.lean
do
 echo "lean -j1 $file"
 (cd "${file%/*}"
  if test "$file" = mark/Selector.lean;then lean --version;fi
  lean -j1 "${file#*/}") >"$tmp/lean"
 cmp "$tmp/lean" "${file%/*}/lean.log"
 if grep -Ei 'sorry|^axiom |admit|warning:|error:' "$tmp/lean" "$file";then exit 1;fi
 echo "exit 0 and $(grep -c 'depends on axioms' "$tmp/lean") axiom reports match"
done
echo 'PASS reports 14 through 19, including revalidation of angular incidence and the archived global proof digests. No fresh global C++ traversal.'
