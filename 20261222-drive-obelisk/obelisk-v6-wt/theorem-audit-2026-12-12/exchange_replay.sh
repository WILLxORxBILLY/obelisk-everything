#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
for f in minimum-recovery/{reverse,focusing,selection,counts,sufficiency,geometry,local-reversal,frontier}/verify.py forcing/{recursion,composition,reversibility,execution,bisection,dynamics,transfer,grouping,duplication,second}/verify.py forcing/{frontier/{mixed,index_check,generators}.py,transfer/rigidity.py,computation/search.py};do
 echo "Checking $f"
 (cd "$(dirname "$f")" && python3 -B "$(basename "$f")")
done
(cd forcing/frontier && python3 -B trace.py --verify)
echo Complete
