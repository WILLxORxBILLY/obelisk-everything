#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python="${PYTHON:-python3}"
"$python" -B Crossing/check.py
"$python" -B Crossing/check.py --json | cmp - Crossing/certificate.json
for study in witness bounds precision resolution; do
  "$python" -B "$study.py" | diff -u "$study.log" -
  printf '%s matched the saved log.\n' "$study"
done
printf 'All deterministic Python checks passed.\n'
