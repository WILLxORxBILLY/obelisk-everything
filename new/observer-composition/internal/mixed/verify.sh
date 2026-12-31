#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
export LEAN_PATH=$d
cp ../game/Price.lean Mask.lean "$d/"
(cd "$d"; lean -j2 -o Price.olean Price.lean >/dev/null; lean -j2 -DwarningAsError=true Mask.lean)
for name in Direct Expanded Lower;do
  g++ -O3 -std=c++20 -march=native "$name.cpp" -o "$d/check"
  echo "Checking $name"
  "$d/check"
done
g++ -O3 -std=c++20 -march=native Find.cpp -o "$d/find"
"$d/find" >"$d/plus"
cmp "$d/plus" tree.json
g++ -O3 -std=c++20 -march=native -DMINUS Find.cpp -o "$d/find"
"$d/find" >"$d/minus"
cmp "$d/minus" other.json
python3 -B extend.py
python3 -B verify.py
