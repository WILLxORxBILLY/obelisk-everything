#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 --version
python3 small.py
python3 derive.py
python3 certify.py
python3 compare.py
python3 growth.py
python3 render.py
if [ "${1:-}" = --full ]; then
  search=$(python3 discover.py)
  echo "$search" | grep 'Reconstructed'
  original=$(mktemp)
  cp Full.lean "$original"
  python3 gen.py
  cmp "$original" Full.lean
  rm "$original"
  lean --version
  lean -j3 -DwarningAsError=true Full.lean
fi
