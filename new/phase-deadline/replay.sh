#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?Set B to the absolute obelisk-lang binary}"
work=$(mktemp -d)
echo "Replay directory $work" >&2
if [[ ${1:-} != quick ]]; then
    python relations.py 3 > "$work/table"
    cmp relations.txt "$work/table"
fi
lean --trust=0 -DwarningAsError=true Phase.lean
python native.py
for mode in check second; do
    g++ -std=c++20 -O3 -Wall -Wextra "$mode.cpp" -o "$work/$mode"
done
"$work/check" forget <relations.txt
"$work/check" <relations.txt
"$work/second" <relations.txt
python figure.py
