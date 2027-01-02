"""All possible reading histograms at equality. Canonicalize only isomorphic induced games."""
from safe import *
import igraph as ig
# A query is just its nonempty proper incident subset. Duplicate subsets are interchangeable.
def classify(s,sets):
    p=tuple(items(s))
    ix={v:i for i,v in enumerate(p)}
    n=len(p)
    edges=[(i,ix[j]) for i,v in enumerate(p) for j in items(N[v]&s) if j>v]
    for j,t in enumerate(sets):
        edges.extend((ix[x],j+n) for x in items(t))
    g=ig.Graph(n+len(sets),edges)
    c=[0]*n+[1]*len(sets)
    perm=g.canonical_permutation(color=c)
    key=(n,len(sets),tuple(sorted((min(perm[x],perm[y]),max(perm[x],perm[y])) for x,y in edges)),tuple(sorted(perm[:n])))
    return key
cacheR={}; calls=Counter()
@cache
def pol(s):
    if s.bit_count()==1:return (1,)
    sets=sorted({s&m for m in hits.values()}-{s,0})
    key=classify(s,sets)
    if key in cacheR:return cacheR[key]
    calls[s.bit_count()]+=1
    if len(cacheR)%1000==999:print('visited',len(cacheR),flush=True)
    possible=set()
    for p in sets:
        if (s^p)&~neighbors(p):continue
        u=pol(p);v=pol(s^p)
        if u is None or v is None:continue
        w=[0]*max(len(u),1+len(v))
        for i,a in enumerate(u):w[i]+=a
        for i,a in enumerate(v):w[i+1]+=a
        possible.add(tuple(w))
    assert len(possible)<=1,(s,possible)
    cacheR[key]=next(iter(possible),None)
    return cacheR[key]
if __name__=='__main__':
    print(ig.__version__)
    print(pol(allS))
    print('canonical',len(cacheR),'dead',sum(a is None for a in cacheR.values()),pol.cache_info())
    print(sorted(calls.items()))
