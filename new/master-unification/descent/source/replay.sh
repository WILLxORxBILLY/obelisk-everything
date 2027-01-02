#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
echo 'Testing all four-state read programs'
g++ -std=c++17 -O3 -Wall -Wextra exclude.cpp -o "$d/exclude"
"$d/exclude" | diff exclusion.log -
lean -DwarningAsError=true Evidence.lean | diff lean.log -
python3 -B paths.py | diff paths.log -
python3 -B check.py "$1" "$d/data" | diff native.log -
diff -r data "$d/data"
echo 'PASS charge rank, signed paths and native response'
