#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_SYSROOT="/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0"
export PATH="$LEAN_SYSROOT/bin:$PATH"
base=/Users/will/Developer/obelisk-v7/.lake
export LEAN_PATH="$PWD:$base/build/lib/lean"
for dep in "$base"/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dep"; done
lean --version
lean -j1 -o Foundations.olean Foundations.lean
lean -j1 Check.lean > proof.log
diff check.log proof.log
leanchecker -v Foundations
echo PASS
