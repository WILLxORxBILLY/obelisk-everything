#!/usr/bin/env bash
# Run from this directory. SRC is the absolute path of the pinned 27 source.
set -euo pipefail
: "${SRC:?absolute path of 27}"
: "${B:?absolute path of obelisk-lang}"
: "${CATALOGUE:?pinned CONTENTS.md}"
: "${NINE:?absolute path of 26/nine.py}"
build=$(mktemp -d)
echo "Search binaries and comparison logs in $build" >&2
export PYTHONDONTWRITEBYTECODE=1
python -V
lean --version
g++ --version | head -1
python -c 'import matplotlib;print(matplotlib.__version__)'
lean --trust=0 -DwarningAsError=true Triple.lean
lean --trust=0 -DwarningAsError=true "$SRC/Deadline.lean"
python "$SRC/physical.py"
python "$SRC/triad.py"
python "$SRC/factory.py"
python native.py
python geometry.py
python shared.py > "$build/shared"
cmp "$build/shared" shared.txt
python catalogue.py "$CATALOGUE"
python audit.py
python support.py
g++ -std=c++17 -O3 discovery.cpp -o "$build/discover"
"$build/discover" > "$build/triples"
cmp "$build/triples" triple-hits.txt
if [[ ${1:-} != quick ]]; then
    python "$NINE"
    g++ -std=c++17 -O3 game.cpp -o "$build/game"
    "$build/game" > "$build/hits" 2>"$build/visits"
    cmp "$build/hits" game.log
    cat "$build/visits"
fi
