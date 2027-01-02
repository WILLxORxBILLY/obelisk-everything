#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
unset PYTHONOPTIMIZE
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in certificates/fix*.json;do
 s=${f##*/fix-}
 s=${s%.json}
 python3 -B discovery.py "${s%-*}" "${s#*-}" table "$tmp/${f##*/}"
 python3 -B discovery.py "${s%-*}" "${s#*-}" flat "$tmp/flat-$s.json"
done
for r in {13..20};do python3 -B discovery.py 32 "$r" stress "$tmp/stress-32-$r.json";done
python3 -B discovery.py 19 14 cut "$tmp/cuts.json"
python3 -B discovery.py 18 18 cut "$tmp/cuts18.json"
python3 -B - "$tmp" <<'PY'
import sys,json
from pathlib import Path
p=list(Path(sys.argv[1]).glob('*.json'))
assert len(p)==102
print('Verified proposals',len(p),'matching the exact stored lists',sum(json.loads(a.read_text())==json.loads((Path('certificates')/a.name.replace('flat-','flat/').replace('stress-','stress/')).read_text()) for a in p))
PY
