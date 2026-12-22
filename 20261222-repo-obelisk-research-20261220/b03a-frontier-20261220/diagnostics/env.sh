#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here="$PWD"
export LEAN_SYSROOT="${B03A_TOOLCHAIN:-/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0}"
export PATH="$LEAN_SYSROOT/bin:$PATH"
base="${B03A_CACHE:-/Users/will/Developer/obelisk-v7/.lake}"
export LEAN_PATH="$here/Gauge:$here:$base/build/lib/lean"
for dep in "$base"/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dep"; done
export LEAN_NUM_THREADS=1
