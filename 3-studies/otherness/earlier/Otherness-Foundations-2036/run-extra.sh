#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
base="$PWD/inputs/strength"
python3 -B domains/weighted-audit.py spread/weighted.json | diff - domains/weighted-audit.log
echo 'PASS weighted cover independent checks'
cd records/results
for n in Graph Bent Schedule;do
 python3 -B "$base/$n.py" > "$n.log"
 diff -u "$base/$n.log" "$n.log"
 echo "PASS $n"
done
python3 -B "$base/Check.py" > Check.log
diff -u "$base/Check.log" Check.log
echo "PASS Check"
