#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
python3 -B audit.py "$x" "$d" | diff audit.log -
for p in data/*;do cmp "$p" "$d/${p##*/}"; done
lean -DwarningAsError=true Audit.lean | diff lean.log -
echo 'PASS 7 native banks, 32767 path cuts, acquisition tails, adaptive score controls, 6 Lean components'
