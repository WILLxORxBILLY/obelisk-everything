#!/bin/bash
repo="${V6:-$HOME/Developer/obelisk-v6}"
B="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0"
export PATH="$B/bin:$PATH" LEAN_SYSROOT="$B"
export LEAN_PATH="$OBJ:$repo/.lake/build/lib/lean"
for d in "$repo"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$d"; done
check() {
 lean -DwarningAsError=true -j1 -o "$OBJ/$1.olean" "$1.lean"
}
