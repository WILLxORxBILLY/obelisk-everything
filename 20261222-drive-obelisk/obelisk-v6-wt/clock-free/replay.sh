#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python="${PYTHON:-python3}"
for study in orbit verify certify Controls/check; do
  "$python" -B "$study.py" | diff -u "$study.log" -
  printf '%s passed.\n' "$study"
done
if [[ ${1:-} != "" ]]; then
  for package in Formal GridLean; do
    bash "$package/replay.sh" "$1" | diff -u "$package/check.log" -
    printf '%s Lean replay matched.\n' "$package"
  done
fi
