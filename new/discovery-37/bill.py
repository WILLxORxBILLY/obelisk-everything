import json
from pathlib import Path
r={p.stem:json.loads(p.read_bytes()) for p in sorted(Path('ledger').glob('*.json'))}
def total(a):
 return dict(receipts=len(a),cpu_s=round(sum(r[i]['cpu'] for i in a),6),wall_s=round(sum(r[i]['wall'] for i in a),6),peak_child_KiB=max(r[i]['peakKiB'] for i in a),failed=[i for i in a if r[i]['exit']])
print(json.dumps(dict(measured=total(r),before_complete_replays=total([i for i in r if i not in ['remote','local']]),first_lower_check=total(['pencil','center','exclude']),second_lower_check=total(['pencil','center','flip','blocks','kernel']),upper=total(['find'])),indent=2))
