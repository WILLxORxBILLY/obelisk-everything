#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
run() {
 local dir=$1 command=$2 expected=$3
 mkdir -p "$tmp/$dir"
 cp "$dir/$command" "$tmp/$dir/"
 (cd "$tmp/$dir"; python3 -B "$command") >"$tmp/$expected"
 diff -u "$dir/$expected" "$tmp/$expected"
 echo "PASS $dir/$command"
}
run domains check_horizon.py replay.txt
diff -u domains/paths.json "$tmp/domains/paths.json"
run endpoint check_endpoint.py endpoint.log
run intermediate check_intermediate.py intermediate.log
run intermediate check_eight.py eight.log
mkdir -p "$tmp/witness"
cp witness/polar.py "$tmp/witness"
python3 -B "$tmp/witness/polar.py"
python3 -B sessions/contrast.py
cp input/Six/{generate.py,Match.lean} "$tmp"
python3 -B "$tmp/generate.py"; diff -u input/Six/Match.lean "$tmp/Match.lean"
echo "PASS all matching polynomials regenerated"
bash inputs/split/check.sh > "$tmp/split.log"
diff -u records/split.log "$tmp/split.log"
echo "PASS offset counterexample"
bash inputs/frontier/replay.sh
