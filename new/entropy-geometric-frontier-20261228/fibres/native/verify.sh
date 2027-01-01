#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
case "${1:-}" in ''|--compact|--full);;*)exit 2;;esac
python3 -I build.py |diff -u build.log -
python3 -I prefix.py |diff -u prefix.log -
python3 -I - <<'PY'
import hashlib,json
from pathlib import Path
assert __debug__
def h(v):return hashlib.sha256(Path(v).read_bytes()).hexdigest()
assert h('receipts.json')==Path('execute.log').read_text().split()[-1]
data=json.loads(Path('receipts.json').read_text())
for name,q in data.items():
    assert h(name+'.obl')==q['source']
    assert all(j['satisfied']for j in q['judgments'])
    assert list(range(len(q['judgments'])))==q['reversed']
    assert len(q['miswire'])==1
assert sum(len(q['judgments'])for q in data.values())==349
r=data['Subset6']
assert sum(r['judgments'][j]['head']=='force'for j in r['changedTwist'])==20
PY
if [[ "${1:-}" == --full ]];then
    bash pin.sh|diff -u pins.txt -
    python3 -I execute.py|diff -u execute.log -
fi
echo "Guarded turn and signed braid, three sizes, two twists and four fair readers verified" "$@"
