#!/usr/bin/env bash
set -euo pipefail
: "${B:?set B to obelisk-lang}"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
base=$PWD
echo "Rebuilding in $work" >&2
mkdir "$work/mod"
g++ -O3 -std=c++20 ../twelve-boundary/kernel.cpp -o "$work/kernel"
(cd "$work"; python "$base/generate.py" >rows.txt)
lean --trust=0 -DwarningAsError=true Orbit.lean
python orbit.py "$work"
python identity.py
