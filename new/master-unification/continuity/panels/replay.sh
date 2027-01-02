#!/usr/bin/env bash
set -euo pipefail
x=$(realpath "$1")
cd "$(dirname "$0")"
d=$(mktemp -d)
python3 -B audit.py "$x" "$d" |diff audit.log -
diff -r data "$d"
lean -DwarningAsError=true Leak.lean |diff lean.log -
echo "PASS physical leakage, common channel support, native switched-sector test and Lean"
