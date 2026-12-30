"""Pack the audited atlas, numerical series and exact inputs without network assets."""
from pathlib import Path
from fractions import Fraction as Q
import os,json,base64
os.chdir(Path(__file__).resolve().parent)
root=Path('atlas')
data=json.loads((root/'source.json').read_text())
def put(name,obj):
    path=root/name
    path.write_text(json.dumps(obj,indent=1,default=str)+'\n')
    return json.loads(path.read_text())
k=2**23*(2**24-1)
d=2**23*(2**23-1)
gaps=[(l['label'],Q(l['minimum'])) for l in data['laws']]
gaps+=[('Nine-tick disguise',Q(2,890)),('One kind',Q(k//294,k)),('Ordered pair',Q((k*d)//294,k*d))]
data['gaps']=put('gaps.json',[dict(label=l,floor=x,shortfall=Q(1,294)-x) for l,x in gaps])
assert data['gaps'][-1]['shortfall']=='1/69324629803769770442741514240'
series=[]
for idle in (False,True):
    p=list(map(lambda x:float(Q(x)),data['laws'][2]['p']))
    if idle:p[-1]/=2
    g=[269,17,16 if idle else 8]
    x=[]
    r0=max(p)/min(p)-1
    for n in range(1601):
        r=max(p)/min(p)-1
        bound=r0*((sum(g)-2)/(sum(g)-1))**n
        assert r<=bound+1e-13
        x.append([g[-1]*p[-1],r,bound])
        w=[v*(1-v) for v in p]
        p=[v/sum(m*y for m,y in zip(g,w)) for v in w]
    series.append(x)
data['series']=put('clocks.json',dict(fields=['U','relative spread','upper bound'],
    description='Float display series. Array index = generation. Same recurrence as figures.py.',
    mismatch=series[0],failureIdle=series[1]))
data['occupation']=json.loads((root/'occupation.json').read_text())
titles=['Cone, wall, crossing and equilibrium','Name and raw service distribution',
        'Counter incidence and menu routing','How the two-tick witness works',
        'Three private phases','Evolution under three clocks','Exact gaps to optimum','First-return occupation clock']
plates=sorted(root.glob('??-*.svg'))
assert len(plates)==len(titles)
out=Path('template.html').read_text()
for i,(src,title) in enumerate(zip(plates,titles),1):
    key='@plate'+str(i)+'@'
    assert out.count(key)==1
    out=out.replace(key,'<figure><img alt="'+title+'" src="data:image/svg+xml;base64,'+
       base64.b64encode(src.read_bytes()).decode()+'"></figure>')
out=out.replace('@bank@',json.dumps(data,separators=(',',':')).replace('<',r'\u003c'))
(root/'Atlas.html').write_text(out)
