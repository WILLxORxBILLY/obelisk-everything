#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B sign.py "$x" "$d" |diff replay.log -
for p in data/*;do cmp "$p" "$d/${p##*/}"; done
lean -DwarningAsError=true Signs.lean |diff lean.log -
echo 'PASS native signed forks, 1923 counted banks, exact predictive controls, eight Lean components'
