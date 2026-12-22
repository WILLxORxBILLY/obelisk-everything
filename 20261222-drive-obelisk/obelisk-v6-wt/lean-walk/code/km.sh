#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo="$PWD/../../obelisk-v6"
build=$(cat code/build-location)
export LEAN_PATH="$build:$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
lean -j2 -DwarningAsError=true -DElab.async=false code/Walk.lean > data/kernel.log
cat data/kernel.log
