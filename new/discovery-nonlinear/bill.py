from pathlib import Path
import json,math
def get(p):return json.loads(Path(p).read_bytes())
r=get('final/results.json')
L={p.stem:get(p) for p in sorted(Path('ledger').glob('*.json'))}
deltas=[r[k+'_pairs']['tree']['direct47']['median'] for k in ('returns','mixed')]
def bill(w):return dict(wall=w,breakEven=[math.floor(1e9*w/d)+1 for d in deltas])
wall=sum(u['wall'] for u in L.values())
result=dict(groups=list(L),peakChildKiB=max(u['peakKiB'] for u in L.values()),cpu=sum(u['cpu'] for u in L.values()),
            savings=deltas,selected=bill(L['build']['wall']),recorded=bill(wall),withLegacyEstimate=bill(wall+13.253108876+250.509))
print(json.dumps(result,indent=1))
