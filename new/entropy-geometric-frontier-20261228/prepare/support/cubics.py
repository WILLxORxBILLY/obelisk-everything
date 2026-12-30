"""Exact obstruction to the first cubic gain in the fixed Report 23 chart."""
from pathlib import Path
from collections import Counter
import os,runpy
here=Path(__file__).resolve().parent
if not __debug__:raise RuntimeError('enable assertions')
globals().update({k:v for k,v in runpy.run_path(here.parent/'install.py').items() if not k.startswith('_')})
os.chdir(here)
def diff(x):return (x^(x>>256))&((1<<256)-1)
def span(rows):
    V=[0]
    for x in rows:V.extend([v^x for v in V])
    return V
def null(cols):
    B={};rels=[]
    for i,x in enumerate(cols):
        v=1<<i
        while x:
            j=x.bit_length()
            if j not in B:B[j]=x,v;break
            t,w=B[j];x^=t;v^=w
        if not x:rels.append(v)
    return rels
def support(poly,k):
    cols=[sum(1<<i for i in range(9) if not v>>i&1 and poly[v|(1<<i)]) for v in range(512) if v.bit_count()==k-1]
    return [a for a,_ in basis(cols).values()]
def restricted(table,u,b):
    pivot=u&-u
    return mobius([table[x^(pivot if bit(x&u)!=b else 0)] for x in range(512)])
def ess(table):
    rad=[u for u in range(512) if all(table[x]^table[x^u]==table[0]^table[u] for x in range(512))]
    assert len(rad)==1<<rank(rad)
    return 9-rank(rad)
def check_lock(A):
    # Products of combinations of columns. Modulo A their coefficients are
    # the alternating outer product. Enumerate the whole kernel before rank filtering.
    assert rank([ALL]+A)==13 and rank(list(map(diff,A)))==11
    n=len(A)
    edge=[(i,j) for i in range(n) for j in range(i)]
    terms=[A[i]&A[j] for i,j in edge]
    kernel=null(list(map(diff,A+terms)))
    rels=[v>>n for v in kernel if v>>n]
    assert rank(rels)==len(rels)
    for r in span(rels)[1:]:
        form=[0]*n
        for a in selected(r):
            i,j=edge[a];form[i]|=1<<j;form[j]|=1<<i
        if rank(form)==2:
            assert rank([ALL]+A+[linear(terms,r)])==13
    return len(rels)
X=trans(win,9)
lin=span(X)
mon=[]
for mask in range(1,512):
    if mask.bit_count()>3:continue
    v=ALL
    for i in selected(mask):v&=X[i]
    mon.append((mask,v))
low=[(a,v) for a,v in mon if a.bit_count()<=2]
assert rank([diff(v) for a,v in low])==len(low)==45
ker=null([diff(v) for a,v in mon])
assert len(ker)==4
idx=[win.index(x) for x in range(512)]
hist=Counter();slices=Counter();locks=[]
for y in span(ker)[1:]:
    h=linear([v for a,v in mon],y)
    table=[(h>>i)&1 for i in idx]
    poly=mobius(table)
    assert not diff(h)
    t=len(support(poly,3))
    hist[t]+=1
    assert t>=5
    if t>5:continue
    for u in range(1,512):
        P=restricted(table,u,0)
        if any(a and v.bit_count()==3 for v,a in enumerate(P)):continue
        Q=restricted(table,u,1)
        assert not any(a and v.bit_count()>=3 for v,a in enumerate(Q))
        B,C=support(P,2),support(Q,2)
        e=ess(table)
        slices[len(B),len(C),e]+=1
        if len(B)>2 or len(C)>2:
            assert len(B)+len(C)>4
            continue
        assert len(B)==len(C)==2 and e>5
        def lifts(pair):
            a,b=pair
            return [lin[a^i]&lin[b^j] for i in (0,u) for j in (0,u)]
        for p in lifts(B):
            for q in lifts(C):
                locks.append(check_lock(X+[p,q,h]))
        print('Eligible slice normal',u,'essential dimension',e,'16 locked banks')
print('Degrees 1 and 2 injective | nonconstant cubic invariants by top rank',dict(sorted(hist.items())))
print('Quadratic restriction pairs and essential dimension',dict(sorted(slices.items())))
print('Locked banks',len(locks),'relation dimensions',dict(sorted(Counter(locks).items())))
assert len(locks)==32
print('PASS')
