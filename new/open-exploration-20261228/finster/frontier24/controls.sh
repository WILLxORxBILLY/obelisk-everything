#!/bin/sh
set -eu
cd "$(dirname "$0")"
o=$(realpath "$1")
w=$(mktemp -d);trap 'rm -rf "$w"' EXIT
test -x "$B"
export OPENBLAS_NUM_THREADS=1
run(){
 d=$1;n=$2;shift 2
 (cd "$d";"$@") >"$w/out"
 cmp "$w/out" "$d/$n.log"
 echo "$d/$n matched"
}
run interval variance lean -j1 Variance.lean
run primary check python3 -B check.py
run primary replay python3 -B replay.py
run primary lean lean -j1 Slope.lean
run rank replay sh replay.sh
run rank test python3 -B test.py
run rank audit python3 -B audit.py
run rank lean lean -j1 Rank.lean
run beal verification sh verify.sh
run correction replay sh replay.sh "$o/fourteen/kernel_23_200.json"
(cd atlas;cp Frontier.html "$w/page";python3 -B build.py;cmp "$w/page" Frontier.html;sha256sum -c images.sha256)
echo 'Control suite passed'
