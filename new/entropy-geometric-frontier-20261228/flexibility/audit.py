"""Exact certificate. Two independent ways of generating the 14-response minima."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
from fractions import Fraction as F
import runpy
if not __debug__: raise RuntimeError('Enable assertions')
tests=runpy.run_path(str(Path(__file__).resolve().parent/'tests.py'))
data,B,rows,rank=map(tests.get,['data','B','rows','rank'])
audit,focus,full,zero,mix,dot,Y,V,X,chart,midpoint,diff=map(data.get,
    ['audit','focus','full','zero','mix','dot','Y','V','X','chart','midpoint','diff'])
def directions():
    for a,b,c,h in product(range(2),range(2),range(2),V):
        yield tuple(h^dot(s,2*a+4*b)^(dot(s,a+4*c)<<1)^(dot(s,b+2*c)<<2) for s in V)
def graphs():
    for w in product(*[[t for t in V if dot(s,t)] for s in range(1,8)]):
        g=(0,)+w
        if all(dot(s^t,g[s]^g[t]) for s,t in combinations(V,2)):
            for a in V: yield tuple(a^t for t in g)
G=set(graphs())
assert G=={tuple(a^b for a,b in zip(Y,d)) for d in directions()}
print('Compatible deterministic graphs',len(G))
def independent():
    # First two x have |f|=1. Last two have f=0.
    # Each tuple at x is the pair of reply multisets at its two z values.
    hi=[((a,a),(b+4,c+4)) for a in X for b,c in combinations(X,2)]
    hi+=[(tuple(t^4 for t in p),tuple(t^4 for t in q)) for q,p in hi]
    lo=[((a,b+4),(c,d+4)) for a,b,c,d in product(X,repeat=4)]
    # Match each new pair against every previously assigned pair.
    def key(x,y,R):
        z=x^y
        return tuple(sum((-1)**dot(t,z+4*i) for t in R[j]) for i,j in product(range(2),repeat=2))
    def negkey(x,y,R):
        a,b,c,d=key(x,y,R)
        return (-a,-b,-d,-c)
    indexes={}
    for y in range(4):
        for x in range(y):
            ix={}
            for r in (hi if y<2 else lo):
                ix.setdefault(negkey(x,y,r),set()).add(r)
            indexes[x,y]=ix
    def extend(l):
        y=len(l)
        if y==4:
            yield frozenset((x+4*z,t) for x,r in enumerate(l) for z in (0,1) for t in r[z])
            return
        for r in set.intersection(*(indexes[x,y].get(key(x,y,q),set()) for x,q in enumerate(l))):
            yield from extend(l+[r])
    return {support for w in hi for support in extend([w])}
counts=Counter()
mids=set()
for g,h in combinations(sorted(G),2):
    if sum(i==j for i,j in zip(g,h))!=2:continue
    f=tuple(((-1)**(g[x]>>2)+(-1)**(h[x]>>2))//2 for x in X)
    if sum(map(abs,f))!=2:continue
    counts[f]+=1
    if f!=(1,1,0,0):continue
    L=midpoint(g,h)
    assert audit(L)==f and len(L)==14
    assert sum(all((s,t) in L for s,t in enumerate(k)) for k in G)==2
    mids.add(frozenset(L))
assert len(counts)==24 and set(counts.values())=={32}
assert len(mids)==32 and mids==independent() and frozenset(focus) in mids
print('Profiles',len(counts),'minimizers per profile',len(mids),'two lifts per support')
for n in (3,4,7,100,10000):
    e,t=F(2,n*n+1),F(2*n,n*n+1)
    f=audit(mix([1-e-t,t,e],[focus,full,zero]))
    assert f==(1-e,1-e,t,t) and sum(a*a for a in f)==2 and min(f)>0
print('Strict positive rational approximants at U=1/2 verified')
for f in product([F(i,4) for i in range(-4,5)],repeat=4):
    if f[0]>=f[1]>=f[2]>=abs(f[3]):
        assert audit(chart(f))==f
for f in [data['example'],tuple(F(x,100) for x in (1,2,4,8))]:
    assert all(sum(a*b for a,b in zip(f,v)) not in (-2,0,2) for v in product([-1,1],repeat=4))
print('Both examples miss all signed hyperplanes. First profile exceeds threshold',min(data['example'])>F(51,52))
# Each projection must identify precisely the crossed arms of a perfect matching.
M=[]
for n,(b,block) in enumerate(B,1):
    edges=set()
    for row in block:
        entries=[st for x,st in zip(row,rows) if x]
        if len(entries)==1:
            assert entries[0][0]<2
            continue
        assert len(entries)==2
        i,=([s-2 for s,t in entries if t==Y[s]])
        j,=([(s^1)-2 for s,t in entries if t!=Y[s]])
        assert i!=j
        edges.add((i,j))
    assert len(edges)==6 and all((j,i) in edges for i,j in edges)
    matching=frozenset((i,j) for i,j in edges if i<j)
    assert sorted(sum((list(e) for e in matching),[]))==list(range(6))
    print('normal',n,'basis',b,'matching',*sorted(matching))
    M.append(matching)
assert len(set(M))==15
for i,j in combinations(range(15),2):
    n=i+1
    assert bool(M[i]&M[j])==(not dot(((n&5)<<1)^((n&10)>>1),j+1))
def components(n,edges):
    parts=[{i} for i in range(n)]
    for i,j in edges:
        a,b=parts[i],parts[j]
        if a!=b:
            u=a|b
            for k in u:parts[k]=u
    return {frozenset(p) for p in parts}
def freedoms(edges):
    # Colour each simple component and charge it one or two parameters.
    parts=components(6,edges)
    ans=len(parts)
    for p in parts:
        colours={min(p):0}
        while len(colours)<len(p):
            for a,b in edges:
                if a in colours:colours.setdefault(b,1-colours[a])
                if b in colours:colours.setdefault(a,1-colours[b])
        ans+=int(all(colours[i]!=colours[j] for i,j in edges if i in p))
    return ans
def direct(parts):
    pairs=[tuple(i-2 for i,u in enumerate(row) if u) for k in parts for row in B[k][1] if sum(row)==2]
    return len(components(12,pairs))
h=Counter()
for k in range(1,16):
    for parts in combinations(range(15),k):
        v=freedoms(frozenset.union(*(M[i] for i in parts)))
        assert v==direct(parts)
        h[k,v]+=1
    print('batch count',k,'remaining dimensions and frequencies',sorted((v,c) for (j,v),c in h.items() if j==k))
assert sum(h.values())==32767 and h[3,1]==240 and h[1,1]==h[2,1]==0
assert direct([0,1,3,7])==2 and direct([0,1,4])==1
print('Every nonempty family verified. Four coordinate triples leave two parameters.')
# Compare the two linear maps on all translations in the bank, starting on the 14 supports.
for s,t in rows:
    for r,u in product(V,repeat=2):
        proj=lambda a,b:a+8*(b>>1)
        assert proj(s^r,t^u)==proj(s,t)^proj(r,u)
print('Every bank projection commutes with all 64 translations')
intersect=set(full)&set(enumerate(Y))
assert sorted(s for s,t in intersect)==[0,1,2,4,6]
for a in [F(1,100),F(1,4),F(49,100)]:
    L=mix([1-a,a],[full,data['graph'](Y)])
    assert len(L)==19 and audit(L)==(1,1,1,1-2*a)
print('Sharp 19-point example, overlap 5, three interior rational checks')
