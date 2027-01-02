#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
out=$PWD/records/results
mkdir -p "$out"
src=$PWD/inputs/clock
cd "$out"
for item in Ladder Clock Window;do
 python3 -B "$src/$item.py" > "$item.log"
 diff -u "$src/$item.log" "$item.log"
 echo "PASS $item"
done
diff -u "$src/Menus.json" Menus.json
python3 -B "$root/inputs/contact/verify.py" >neutral.log
diff -u "$root/inputs/contact/verify.log" neutral.log
echo 'PASS neutral'
${PY310:-python3.12} -B "$root/inputs/cover/critical.py" "${V6:-$HOME/Developer/obelisk-v6}" >critical.log
diff -u "$root/inputs/cover/critical-results.txt" critical.log
echo 'PASS critical'
