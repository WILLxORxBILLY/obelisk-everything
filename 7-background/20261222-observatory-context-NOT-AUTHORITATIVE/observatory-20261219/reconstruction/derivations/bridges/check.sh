#!/bin/bash
set -eu
cd "$(dirname "$0")"
v=/Users/will/Developer/obelisk-v7
export LEAN_PATH="$v/.lake/build/lib/lean"
for p in "$v"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$p"; done
"$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean" Join.lean
