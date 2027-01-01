#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ "$#" == 0 || "$1" == --compact ]]; then
  python3 -I price.py |diff -u checked.log -
else
  test "$1" == --full
  t=$(mktemp)
  trap 'rm -f "$t"' EXIT
  while read -r ref digest; do
    git show "$ref" > "$t"
    echo "$digest  $t" |sha256sum --status -c -
    if [[ "$ref" == *:*/nine-role-gate-results-20270101.json ]]; then
      python3 -I price.py "$t" |diff -u checked.log -
    fi
  done <pins.txt
fi
echo 'Gate occupancy, price and signed coupling checks passed'
