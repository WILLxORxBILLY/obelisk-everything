#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo="$PWD/../../obelisk-v6"
export LEAN_PATH="$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
export DROP_INPUT="$PWD/data/candidates.txt"
export DROP_OUTPUT="$PWD/data/drop.ndjson"
lean -j2 -DwarningAsError=true -DElab.async=false ../axiom-backend/Drop.lean
