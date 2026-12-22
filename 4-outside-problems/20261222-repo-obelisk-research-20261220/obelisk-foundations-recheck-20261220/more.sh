#!/bin/bash
set -eu
cd "$(dirname "$0")"
export LEAN_SYSROOT="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0"
export PATH="$LEAN_SYSROOT/bin:$PATH"
v="$HOME/Developer/obelisk-v7"
export LEAN_PATH="$PWD/olean:$PWD/../fundamental-9d56c052/lean/.build:$v/.lake/build/lib/lean"
for p in "$v"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$p"; done
lean --version
runfile(){
 local f="$1" name="$(basename "$1" .lean)"
 echo "Checking $name"
 lean -j1 --root="$(dirname "$f")" -o "$PWD/olean/$name.olean" "$f" >"$name.log" 2>&1 || { tail -10 "$name.log";return 1; }
 if grep -qE 'sorryAx|declaration uses .sorry' "$name.log"; then exit 1; fi
}
runfile ../fundamental-9d56c052/lean/StandardComplexity.lean
runfile ../pnp-resume-01a29159/orthogonality/Audit.lean
leanchecker -v StandardComplexity
echo PASS
