#!/bin/bash
set -eu
HERE="$(cd "$(dirname "$0")" && pwd)"
BASE=/Users/will/Developer/obelisk-v7/.lake
export LEAN_PATH=".:$HERE:$BASE/build/lib/lean"
for d in "$BASE"/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
export LEAN_NUM_THREADS=1
exec /Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 "$@"
