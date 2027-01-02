from pathlib import Path
import json,statistics
jobs={f.stem:json.loads(f.read_text()) for f in sorted(Path('ledger').glob('*.json'))}
def total(names):
    return dict(count=len(names),failed=[k for k in names if jobs[k]['exit']],job_seconds=round(sum(jobs[k]['wall'] for k in names),6),cpu_seconds=round(sum(jobs[k]['cpu'] for k in names),6),peak_child_KiB=max(jobs[k]['peakKiB'] for k in names))
values=[s.split() for s in Path('compare.log').read_text().splitlines()[2:]]
times={}
for j,k in enumerate(['unrestricted','seven']):
    v=[float(t) for _,i,t in values if int(i)==j]
    times[k]=[min(v),statistics.median(v),max(v)]
print(json.dumps(dict(recorded=total(jobs),before_replay=total([j for j in jobs if not j.startswith('remote')]),primary=total('prepare explore proof signed leanFinal deploy penalty prices selector middle toll'.split()),timing_ns_min_median_max=times),indent=2))
