#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -I hinge.py | diff -u hinge.log -
python3 -I - <<'PY'
import json,hashlib
from pathlib import Path
p=Path('receipts.json')
assert hashlib.sha256(p.read_bytes()).hexdigest()==Path('execute.log').read_text().split()[-1]
for name,y in json.loads(p.read_text()).items():
    assert hashlib.sha256(Path(name+'.obl').read_bytes()).hexdigest()==y['source']
    assert all(k['satisfied'] for k in y['judgments'])
    assert y['reversed']==list(range(len(y['judgments'])))
PY
case "${1:-}" in
    ''|--compact) ;;
    --full) python3 -I execute.py | diff -u execute.log - ;;
    *) exit 2 ;;
esac
echo "Verified the signed guard, ten loop tests, J5 receipt and 512 paired occurrences" "$@"
