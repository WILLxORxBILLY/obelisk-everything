import json,statistics
from pathlib import Path
R={f.stem:json.loads(f.read_bytes()) for f in sorted(Path('ledger').glob('*.json'))}
def total(names):
    return dict(jobs=len(names),wall_s=round(sum(R[k]['wall'] for k in names),6),cpu_s=round(sum(R[k]['cpu'] for k in names),6),peak_child_KiB=max(R[k]['peakKiB'] for k in names),failed=sorted(k for k in names if R[k]['exit']))
x=[line.split() for line in Path('timing.log').read_text().splitlines()[1:]]
timing={}
for j,name in enumerate(['cold','carry']):
    v=[float(t) for k,i,t in x if int(i)==j]
    timing[name]=[min(v),statistics.median(v),max(v)]
print(json.dumps(dict(all_recorded=total(R),before_replay=total([k for k in R if not k.startswith('remote')]),stream_only=total('ports roots input census live small'.split()),timing_ns_min_median_max=timing),indent=2))
