#!/usr/bin/env bash
# Executed from any working directory. Supply a fresh path to keep the rebuild.
set -euo pipefail
test -n "${1:-}" || { echo 'usage: bash rebuild.sh /path/to/fresh-directory [--solids-only]'; exit 2; }
mkdir "$1"
out=$(realpath "$1")
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 -B model.py "$out"
cmp schedule.json "$out/schedule.json"
if [[ "${2:-}" == --solids-only ]];then exit 0;fi
for mode in studio exploded viewer;do
  blender -b -t "${THREADS:-3}" --python-exit-code 1 -P studio.py -- "$out" "$mode" >"$out/$mode.log" 2>&1 || { tail -12 "$out/$mode.log";exit 1; }
done
for mode in studio exploded;do
  convert "$out/$mode.png" -sampling-factor 4:4:4 -quality 94 "$out/$mode.jpg"
done
python3 -B sheets.py "$out"
python3 -B verify.py "$out"
