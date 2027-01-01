#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -x "${B:?Set the path of the native evaluator}"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
g++ -std=c++20 -O3 -Wall -Wextra opt.cpp -o "$d/opt"
"$d/opt" >"$d/opt.log"
cmp "$d/opt.log" opt.log
echo 'Full 56, 14 and 6-action searches verified.'
python3 -B rigid.py
python3 -B witness.py
python3 -B cycle.py
