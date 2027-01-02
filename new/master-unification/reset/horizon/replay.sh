#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B probe.py "$x" "$d" |diff probe.log -
for f in data/*.obl; do cmp "$f" "$d/${f##*/}"; done
lean -DwarningAsError=true Horizon.lean |diff lean.log -
echo 'PASS horizon, single stream, native coverage, Choi, delay and factorization'
