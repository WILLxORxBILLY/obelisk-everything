from pathlib import Path
from itertools import product
import json,subprocess
if not __debug__: raise ValueError('Assertions required')
here=Path(__file__).resolve().parent
def B(x,y):
    return bin((((x&85)<<1)|((x&170)>>1))&y).count('1')%2
def turn(q,x):return x^q if B(x,q) else x
steps=[]
for d in (2,4,6,8):
    V=range(2**d)
    fixed=[]
    for h in range(d+1):
        live=[x for x in V if all(turn(q,x)==x for q in range(2**h))]
        assert len(live)==2**(d-h)
        fixed.append(len(live))
    print('dimension',d,'fixed counts by rank',fixed)
    if d>4:continue
    P=list(product(V,repeat=2))
    obs=[B(x,y) for x,y in P]
    acts=[[turn(q,x)*len(V)+turn(q,y) for x,y in P] for q in V[1:]]
    assert all([obs[j] for j in perm]==obs for perm in acts)
    for name,R,T,A in [('freeze',list(V),list(V),[list(V)]),('pair',obs,obs,acts),('full',obs,list(range(len(P))),acts)]:
        steps.append(dict(op='finite',input=dict(records=R,targets=T,actions=A)))
req=dict(steps=steps,outputs=list(range(len(steps))))
payload=json.dumps(req)
(here/'cases.json').write_text(payload)
r=subprocess.run([str(here.parent/'obelisk-core/obelisk'),'run'],input=payload,text=True,capture_output=True,check=True)
(here/'core.json').write_text(r.stdout)
res=json.loads(r.stdout)
assert len(res['results'])==6
for i,row in enumerate(res['results']):
    v=row['value']
    n=4 if i<3 else 16
    assert v['memory']['states']==(n if i%3==0 else 2)
    assert ('collision' in v['current'])==(i%3==2)
    print('Core',n,['frozen','comparison','both from comparison'][i%3],v['memory']['states'],list(v['current']))
print(res['sha256'])
