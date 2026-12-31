#!/usr/bin/env bash
set -euo pipefail
out=$1
export PATH="${ELLIS_LEAN:?directory with Lean and leanc 4.15.0}:$PATH"
lean --version
for a in leaning free; do
    lean -c "$out/$a.c" "source/ellis/$a.lean" > "$out/$a.compiler"
    leanc -O3 -o "$out/$a" "$out/$a.c"
done
"$out/free"
for s in 0 5 20; do "$out/leaning" box "$s"; done
