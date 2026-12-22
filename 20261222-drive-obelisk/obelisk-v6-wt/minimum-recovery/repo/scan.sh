#!/usr/bin/env bash
set -euo pipefail
out=$(cd "$(dirname "$0")" && pwd)
cd "$out/../../../obelisk-v6"
git rev-parse HEAD > "$out/revision"
python3 scripts/wall.py --check
python3 tools/depgraph/joins.py --check-coverage .
export LEAN_PATH="$PWD/.lake/build/lib/lean"
for dir in "$PWD"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dir"; done
lean -j2 --run tools/depgraph/DepGraph.lean Obelisk ObeliskV6 > "$out/decls.jsonl"
python3 tools/depgraph/analyze.py "$out/decls.jsonl" "$out/graph.json" > "$out/report.log"
head -30 "$out/report.log"
