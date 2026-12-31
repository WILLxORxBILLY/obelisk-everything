"""Posteriors use an admitted uniform cohort. The policy decision stays inside."""
from fractions import Fraction as F
from pathlib import Path
import json
H=json.load(open('data/cohort.json'))
def rollout(i,source,fused):
    x=H[i]
    y=x if source<0 else H[source]
    if fused:
        return ['',str(x['z']),str(x['z'])],[0,1+x['z'],0]
    w=str(x['x'])+str(y['y'])
    return ['',w[:1],w,w+w[1],w+w[1]],[0,1+x['x'],3+(x['x']^y['y']),1+x['x'],0]
def single(i,s,q):
    paths=[rollout(h,s,q) for h in range(8)]
    def posterior(k,t):
        rows=[j for j,r in enumerate(paths) if r[k][t]==paths[i][k][t]]
        return str(F(sum(H[j]['tag'] for j in rows),len(rows)))
    n=len(paths[i][0])
    f=[posterior(0,t) for t in range(n)]
    c=[posterior(1,t) for t in range(n)]
    assert c[0]==c[-1]=='1/2' and f[-1]==(str(H[i]['tag']) if q or s<0 else '1/2')
    return dict(filter=f,point=c,smooth=[f[-1]]*n,trace=paths[i][0],addresses=paths[i][1])
data=[[[single(i,s,q) for i in range(8)] for s in range(-1,8)] for q in range(2)]
Path('data/infer.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
print('144 exact posterior paths under stable and fixed replacement interventions')
