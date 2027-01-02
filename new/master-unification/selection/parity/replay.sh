#!/usr/bin/env bash
set -euo pipefail
if test "$#" -gt 0; then x="$(realpath "$1")"; fi
cd "$(dirname "$0")"
python3 -B check.py | diff check.log -
echo 'PASS signed contact and conditional bounds'
if test "$#" -gt 0; then
  t=$(mktemp -d)
  trap 'rm -rf -- "$t"' EXIT
  python3 -B issue.py "$x" "$t" |diff native.log -
  for f in data/*.obl; do cmp "$f" "$t/${f#data/}"; done
  echo 'PASS 88 native judgments, twice per polarity'
fi
