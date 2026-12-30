"""Build the offline report and check shared rank, gate and geometric data."""
from pathlib import Path
from fractions import Fraction as Q
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):return base64.b64encode(p.read_bytes()).decode()
def load(p):return json.loads(Path(p+'.json').read_text())
a=Path('atlas')

D=load('atlas/levels')
for name in ('refresh','precision','native','peers'):
    D[name]=load(name)
D['period']=load('atlas/period')
for x,y in zip(D['native']['panel'],[(9248,578),(5600,525),(186368,14336)],strict=True):
    assert [sum(m for m,j in zip(x['mass'],x['sign']) if j==s) for s in (0,1)]==list(y)
    assert all(v[w]==i for v in x['A'] for i,w in enumerate(v))
    for i in range(len(x['sign'])):
        for j,w in enumerate(x['A']):
            assert 0<=w[i]<len(x['sign'])
for x in D['support']:
    assert x['S']==sorted(x['S'])
for j,g in enumerate(D['design']['z']):
    assert g==[2*D['peers']['cycles'][j][D['peers']['edges'].index(e)]-1 for e in D['design']['edges']]
b=D['native']['bridge']
assert Q(b['TV'])==Q(8,150528**2)
for mask,(e,p) in zip(b['masks'],b['types'],strict=True):
    t=[len(set(mask)&set(v)) for v in b['orbit']]
    assert (sum(t),t.count(2),len(set(mask)))==(e,p,32)
for x in D['period']['sequence']:
    for name in ('wide','narrow'):
        r=x[name]
        assert abs(float(Q(r['norm2']))**.5-r['norm'])<1e-15
s=Path('template.html').read_text()
s=s.replace('@prior@',enc(Path('../carrier/atlas/Atlas.html')))
s=s.replace('@bank@',json.dumps(D,separators=(',',':')).replace('<',r'\u003c'))
for j,x in enumerate(sorted(a.glob('??-*.svg')),1):
    assert s.count('@%d@'%j)==1
    alt=['Cone chart and conditional means','Raw leaf support and rank','Design dictionary','Routing costs','Recurrence','Precision budgets','Fourth-turn entropy envelope'][j-1]
    s=s.replace('@%d@'%j,'<figure><img alt="'+alt+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
assert j==7
(a/'Atlas.html').write_text(s)
