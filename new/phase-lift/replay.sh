#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?Absolute path to obelisk-lang}"
work=$(mktemp -d)
echo "Replay directory $work" >&2
base=$PWD
if [[ ${1:-} != quick ]]; then
    g++ -O3 -std=c++20 kernel.cpp -o "$work/kernel"
    (
        cd "$work"
        mkdir mod
        for i in 0 1 2 3; do
            ./kernel "$i" 1024 4 2> "worker$i" &
            pids[i]=$!
        done
        for pid in "${pids[@]}"; do wait "$pid"; done
        python "$base/classes.py" > table
        cmp table "$base/table.txt"
    )
fi
lean --trust=0 -DwarningAsError=true Lift.lean
python example.py
g++ -O3 -std=c++20 game.cpp -o "$work/game"
"$work/game" < table.txt > "$work/counts"
cmp counts.txt "$work/counts"
cat "$work/counts"
"$work/game" forget < table.txt
python figure.py
