"""Project componentwise bounds through exact stationary prices, checking against the paid signed bank."""
from fractions import Fraction as F
from collections import Counter,defaultdict
from pathlib import Path
import os,json
D=Path(os.environ['OUT'])
P=Path('../discovery-exact/evidence')
load=lambda f:json.loads((P/f).read_text())
z=load('verified.json');law=load('study.json')
pi={int(k):F(v) for k,v in law['pi'].items()}
rows={int(k):v for k,v in z['counts'].items() if k!='0'}
assert list(rows)==list(pi) and sum(pi.values())==1 and min(pi.values())==0
assert all(sum(pi[f]*row[j] for f,row in rows.items())==270*pi[x] for j,x in enumerate(pi))
assert {i for i in pi if not pi[i]}=={387}
bounds=defaultdict(dict);N={};A={}
for line in (D/'tails.out').read_text().splitlines():
    f,n,m,t,l,h,u,v=line.split()
    f,n,m,t,l,h=map(int,(f,n,m,t,l,h))
    u=int(u,2);v=int(v,2)
    assert u&~v==0 and u.bit_count()<=l<=h<=v.bit_count() and t not in bounds[f]
    assert (n,m)==N.setdefault(f,(n,m)) and (m==270 or pi[f]==0)
    bounds[f][t]=[l,h,u,v]
assert list(bounds)==list(pi)
actual=defaultdict(Counter)
for f,table in z['joint'].items():
    if f=='0':continue
    for b,t,k in table:actual[int(f)][t]+=k
assert sum(sum(p*actual[f][t]*t/270 for t in actual[f]) for f,p in pi.items())==F(z['gain'])
def mass(which,t):
    return sum(p*bounds[f].get(t,[0,0,0,0])[which]/270 for f,p in pi.items())
def paid(t):return sum(p*actual[f][t]/270 for f,p in pi.items())
for f,p in pi.items():
    if not p:continue
    assert sum(actual[f].values())==270 and set(actual[f])<=set(bounds[f])
    for t,(l,h,u,v) in bounds[f].items():
        assert l<=actual[f][t]<=h
        if l!=h or t>=8:print('type',f,'turns',t,'lower',l,'paid',actual[f][t],'upper',h,'identities',u.bit_count(),v.bit_count())
T=sorted({t for f in pi if pi[f] for t in bounds[f]})
dist={}
for t in T:
    values=mass(0,t),paid(t),mass(1,t)
    print('turns',t,*[float(x) for x in values])
    dist[t]=list(map(str,values))
print('eighth per million',float(10**6*paid(8)),'mean recurrence',float(1/paid(8)))
(D/'law.json').write_text(json.dumps(dist,indent=2)+'\n')
assert T==list(range(2,9))
assert all(mass(0,t)==paid(t)==mass(1,t) for t in T)
assert paid(8)==(2*pi[759]+pi[2936])/270
print('PASS pointwise turn law at every recurrent entry')
