"""Independent integer checks of the phase and stopping witnesses."""
from functools import cache
import json
from fractions import Fraction as F
from collections import Counter
from itertools import product
from pathlib import Path
assert __debug__
M=json.loads(Path('../../quaternion/data/machine.json').read_text())
G=M['G']
S=[24,205,242,132,96,144,72,88,152,219]
@cache
def c(a):return sum(((a&s).bit_count()&1)<<i for i,s in enumerate(S))
@cache
def B(a,b):return (c(a)&c(b)).bit_count()%2
@cache
def eta(a,x):
    return sum(((r&x&((1<<i)-1)).bit_count()+((x>>i)&1))
               for i,r in enumerate(M['rows']) if a>>i&1)%2
assert all((eta(a,b)^eta(b,a))==B(a,b) for a,b in product(range(256),repeat=2))
def path(w):
    d={0:1}
    yield d
    for a in w:
        nxt=Counter(d)
        for x,m in d.items():nxt[a^x]+=m*(-1)**eta(a,x)
        d={x:h for x,h in nxt.items() if h}
        yield d
def hits(x,w):
    r=[]
    for a in w:
        u=B(a,x)
        r.append(u)
        if u:x^=a
    return r,x
cols=[F(1),F(1),F(1),F(1,2),F(0),F(-1,2),F(-1)]
N=0
for a,b in product(G,repeat=2):
    if not B(a,b):continue
    N+=1
    d=a^b
    w=[a,a,b,b,d,d]
    z=[a,a,d,d,b,b]
    for j,(p,q) in enumerate(zip(path(w),path(z))):
        # Exact scalar part and absence of a symmetric non-scalar part.
        for g in [0,a,b,d]:
            h=sum(m*q.get(x^g,0)*(-1)**(eta(x,x)^eta(x,x^g)) for x,m in p.items())
            if not g:assert F(h,1<<j)==cols[j]
            else:assert eta(g,g)==1
    assert len(p)==len(q)==1 and p[0]==-q[0] and abs(p[0])==8
    for x in range(256):
        # Dynamic contacts within each repeated pair. Only two grade updates required.
        assert B(a,x)==B(a,x^(a*B(a,x)))
        assert (B(b,x)^B(d,x))==B(a,x)
    if (a,b)==(1,2):
        for x in range(256):
            l,y=hits(x,w)
            r,u=hits(x,z)
            assert y==u==x
            assert Counter(zip(w,l))==Counter(zip(z,r))
            assert (l!=r)==bool(B(a,x))
            assert sum(i!=j for i,j in zip(l,r))==4*B(a,x)
assert N==6720
print('ordered hot triples',N)
print('clean overlap',*[str(x) for x in cols])
print('negative output',*[str((1-x)/2) for x in cols])
print('grades where temporal hit diary splits (1,2)',sum(B(1,x) for x in G),'of',len(G))
for n,m in [(3,3),(3,7)]:
    code=[x for x in range(1<<(m+n)) if (x>>n).bit_count()%2==0 and (x%(1<<n)).bit_count()%2==0]
    keys=[(((1<<n)-1) if i<n else ((1<<m)-1)<<n)^(1<<i) for i in range(m+n)]
    assert all(k in code and k.bit_count()%4==2 for k in keys)
    assert all(x==sum(((k&x).bit_count()%2)<<i for i,k in enumerate(keys)) for x in code)
    print('opposite cells',n,m,'gauss',sum((-1)**(x.bit_count()//2) for x in code))
