#!/usr/bin/env bash
set -euo pipefail
: "${B:?set B to obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
if [[ ${1:-} != quick ]]; then
    base=$PWD
    work=$(mktemp -d)
    echo "Rebuilding in $work" >&2
    cp policy.txt "$work"
    g++ -O3 -std=c++20 kernel.cpp -o "$work/kernel"
    (cd "$work"; mkdir mod; python "$base/generate.py" > rows)
    cmp rows.txt "$work/rows"
fi
lean --trust=0 -DwarningAsError=true Translate.lean
python verify.py
python plot.py
