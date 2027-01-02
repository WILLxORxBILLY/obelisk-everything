#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
repo="${V6:-$HOME/Developer/obelisk-v6}"
export LEAN_PATH="$repo/.lake/build/lib/lean:$(echo "$repo"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
git -C "$repo" rev-parse HEAD
lean -j1 -DwarningAsError=true --run ReplayLocal.lean
