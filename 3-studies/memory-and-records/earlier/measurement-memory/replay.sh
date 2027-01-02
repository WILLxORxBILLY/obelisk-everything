#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python="${PYTHON:-python3}"
for study in clockwork invariant independent named; do
  "$python" -B "$study.py" | diff -u "$study.log" -
  printf '%s passed.\n' "$study"
done
(cd Controls && "$python" -B replay.py | diff -u replay.txt -)
(cd Quantum && "$python" -B check.py | diff -u checks.log -)
printf 'Tag and quantum checks passed.\n'
if [[ ${1:-} != "" ]]; then
  bash Formal/replay.sh "$1" | diff -u Formal/check.log -
  printf 'Lean matched the archived replay.\n'
fi
