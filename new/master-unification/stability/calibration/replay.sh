#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
python3 -B pair.py "$x" "$d" |diff pair.log -
diff -r data "$d"
python3 -B bounds.py |diff bounds.log -
lean -DwarningAsError=true Margin.lean |diff lean.log -
lean -DwarningAsError=true Tolerant.lean |diff tolerant.log -
echo 'PASS tag pairing, private averaging, confidence margins, seven Lean certificates'
