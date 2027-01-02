import csv,statistics,json
from pathlib import Path
R={f.stem:json.loads(f.read_bytes()) for f in sorted(Path('ledger').glob('*.json'))}
def total(keys):
 return dict(receipts=len(keys),wall_s=round(sum(R[k]['wall'] for k in keys),6),cpu_s=round(sum(R[k]['cpu'] for k in keys),6),peak_child_KiB=max(R[k]['peakKiB'] for k in keys),failed=sorted(k for k in keys if R[k]['exit']))
samples=list(csv.DictReader(open('evidence/samples.csv')))
a,b=([float(z[k]) for z in samples] for k in ('feedback_ns','fixed_ns'))
def stats(a):
 return [round(n,5) for n in [statistics.median(a),*statistics.quantiles(a,n=4,method='inclusive')[::2]]]
print(json.dumps(dict(total=total(R),pre_replay=total([i for i in R if not i.startswith('remote')]),main_pipeline=total(['ports','roots','tree','replay','direct','min1','best','core0','native0','lean0','bench']),ns_median_q1_q3=dict(feedback=stats(a),fixed=stats(b),paired_difference=stats([x-y for x,y in zip(a,b)]))),indent=2))
