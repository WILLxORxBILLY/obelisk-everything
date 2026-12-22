#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
for name in derive verify transitions graded; do
  python3 -B -W error "$name.py" > "$t/$name.log"
  diff -u "$name.log" "$t/$name.log"
  cat "$t/$name.log"
done
${CXX:-c++} -std=c++17 -O3 census.cpp -o "$t/census"
python3 -B transitions.py --data | "$t/census" > "$t/census.log"
diff -u census.log "$t/census.log"
head -2 "$t/census.log"
python3 -B -W error test_bounds.py > "$t/bounds.log"
diff -u bounds.log "$t/bounds.log"
cat "$t/bounds.log"
lean -DwarningAsError=true Menus.lean > "$t/lean.log"
lean -DwarningAsError=true Continuation.lean >> "$t/lean.log"
cat "$t/lean.log"
if grep -q sorryAx "$t/lean.log";then exit 1;fi
echo PASS
