"""Calculate empirical break-even with a deployed comparator, charging compilation to candidate."""
import json,statistics,math
from pathlib import Path
def get(f):return json.loads(Path(f).read_bytes())
def pairs(path):
    r=get(path)['samples']; z={}
    for group in r[0]['cells']:
        z[group]={}
        for x,y in [('symbol','raw64'),('one','tree'),('small','peer')]:
            D=[statistics.median(a['cells'][group][y])-statistics.median(a['cells'][group][x]) for a in r]
            z[group][x]=dict(saved_ns=statistics.median(D),wins=sum(d>0 for d in D),cells=len(D))
    return z
costs={f.stem:get(f) for f in sorted(Path('ledger').glob('*.json'))}
base={k:sum(r[k] for r in costs.values()) for k in ['cpu','wall']}
base['max_child_KiB']=max(r['peakKiB'] for r in costs.values())
base['failures']=[k for k,r in costs.items() if r['exit']!=0]
prep=get('preparation.json')['median']
s=pairs('timings/results.json')
def payment(p):
    z={}
    for g in p:
        z[g]={}
        for x in ('one','symbol'):
            saved=p[g][x]['saved_ns']
            z[g][x]={t:math.floor(a*1e9/saved)+1 if saved>0 else None for t,a in [('raw_ready',prep[x]),('demand',prep[x]+costs['origin']['wall']),('logged',base['wall'])]}
    return z
report=dict(charge=base,prep=prep,original=s,calls=payment(s))
if Path('repeat/results.json').exists():
    u=pairs('repeat/results.json')
    report.update(detached=u,detached_calls=payment(u))
print(json.dumps(report,indent=1))
