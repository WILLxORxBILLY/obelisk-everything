#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo="$PWD/../../obelisk-v6"
(cd "$repo"; python3 -B scripts/audit.py; python3 -B scripts/wall.py --check; shasum -a 256 -c scripts/primitives.sha256) > data/repo.log 2>&1
python3 -B code/sources.py >data/sources.log
bash code/replay.sh > data/replay.log 2>&1
bash code/extra.sh > data/extra.log 2>&1
bash code/km.sh
bash code/removals.sh >data/drop.log 2>&1
export LEAN_PATH="$repo/.lake/build/lib/lean:$(printf '%s:' "$repo"/.lake/packages/*/.lake/build/lib/lean)"
LEAN_PATH="$(cat code/build-location):$LEAN_PATH" lean -j2 -DwarningAsError=true -DElab.async=false code/Witnesses.lean > data/witnesses.log 2>&1
LEAN_PATH="$(cat code/build-location):$LEAN_PATH" lean -j2 -DwarningAsError=true -DElab.async=false code/Five.lean > data/five.log 2>&1
export DROP_INPUT="$PWD/data/candidates.txt" DROP_OUTPUT="$PWD/data/all-drops.ndjson"
lean -j2 -DwarningAsError=true -DElab.async=false code/DropProp.lean > data/all-drops.log 2>&1
(cd control; python3 -B check.py >check.log)
python3 -B code/report.py
