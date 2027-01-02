from pathlib import Path
import json
R={f.stem:json.loads(f.read_bytes()) for f in sorted(Path('ledger').glob('*.json'))}
def total(names):
    return dict(jobs=len(names),wall_s=round(sum(R[k]['wall'] for k in names),6),cpu_s=round(sum(R[k]['cpu'] for k in names),6),peak_child_KiB=max(R[k]['peakKiB'] for k in names),failed=sorted(k for k in names if R[k]['exit']))
print(json.dumps(dict(total=total(R),pre_replay=total([k for k in R if not k.startswith('remote')]),main=total('ports roots input free freeaudit horizon raw tails9 synth plans rigid2 native1 selector lean'.split()),synthesis=total('input raw tails9 synth plans'.split())),indent=2))
