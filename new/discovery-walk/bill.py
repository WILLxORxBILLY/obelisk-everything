import json
from pathlib import Path
R={f.stem:json.loads(f.read_bytes()) for f in sorted(Path('ledger').glob('*.json'))}
def total(keys):
 return dict(receipts=len(keys),wall_s=round(sum(R[k]['wall'] for k in keys),6),cpu_s=round(sum(R[k]['cpu'] for k in keys),6),peak_child_KiB=max(R[k]['peakKiB'] for k in keys),failed=sorted(k for k in keys if R[k]['exit']))
print(json.dumps(dict(total=total(R),pre_replay=total([i for i in R if not i.startswith('remote')]),open=total(['inputs','complete','repair']),return_set=total(['home','closed_repair']),signed=total(['signed','slot18'])),indent=2))
