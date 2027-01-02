#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
export PYTHONDONTWRITEBYTECODE=1
python3 issue.py "$x" "$d" |diff native.log -
diff -r data "$d"
python3 check.py |diff check.log -
lean -DwarningAsError=true Operator.lean |diff lean.log -
echo 'PASS operator response, 72 native judgments including reissues twice per polarity, 8 Lean components'
