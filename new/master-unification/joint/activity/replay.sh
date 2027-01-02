#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
x=$(realpath "$1")
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
python3 -B derive.py "$x" "$d" |diff native.log -
diff -r data "$d"
python3 -B check.py |diff check.log -
lean -DwarningAsError=true Tag.lean |diff lean.log -
echo 'PASS coherent occurrence, 124 native judgments twice per polarity, 7 Lean components'
