#!/bin/bash
set -eu
cd "$(dirname "$0")"
export LEAN_SYSROOT="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0"
export PATH="$LEAN_SYSROOT/bin:$PATH"
v="$HOME/Developer/obelisk-v6"
export LEAN_PATH="$PWD/persistence:$v/.lake/build/lib/lean"
for p in "$v"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$p"; done
lean --version
runfile(){
 local f="$1" name="$(basename "$1" .lean)"
 echo "Checking $name"
 lean -j1 --root="$(dirname "$f")" -o "$PWD/persistence/$name.olean" "$f" >"persistence/$name.log" 2>&1 || { tail -10 "persistence/$name.log";return 1; }
 if grep -qE 'sorryAx|declaration uses .sorry' "persistence/$name.log"; then exit 1; fi
}
for name in BlockDeletion Transvection Motion Cone Action Flow Peak Limit Dichotomy FiniteLaw Joint; do runfile "$PWD/../charge-persistence/$name.lean"; done
for name in Dichotomy FiniteLaw Joint; do leanchecker -v "$name"; done
echo PASS
