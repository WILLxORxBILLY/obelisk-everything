#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="${V6:-$HOME/Developer/obelisk-v6}"
cd "$repo"
test "$(git rev-parse HEAD)" = b52ee00427ee9f7ac1e694f1b616ac3aac4450c8
export LEAN_PATH="$repo/.lake/build/lib/lean"
export LEAN_NUM_THREADS=1
lean --version >&2
exec lean -j1 -DwarningAsError=true --run "$here/ReplayCore.lean"
