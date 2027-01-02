#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_SYSROOT="/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0"
export PATH="$LEAN_SYSROOT/bin:$PATH"
base=/Users/will/Developer/obelisk-v7/.lake
export LEAN_PATH="$PWD:$base/build/lib/lean"
for dep in "$base"/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dep"; done
lean --version
lean -j1 -DwarningAsError=true -o Graph.olean Graph.lean >proof.log
diff Graph.log proof.log
leanchecker -v Graph
echo PASS
