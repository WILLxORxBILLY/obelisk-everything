"""Exact image memory and future-gain witnesses for two role banks."""
from collections import Counter
from itertools import combinations
import json
from pathlib import Path
assert __debug__
data=json.load(open('transport.json'))
def B(x,y):return ((((x&5)<<1)^((x&10)>>1))&y).bit_count()&1
def Q(x):
    a,b,c,d=(x>>i&1 for i in range(4))
    return a^b^d^(a*b)^(c*d)
def rank(W):return len(W).bit_length()-1
def ext(W,x):return W|frozenset(y^x for y in W)
zero=frozenset([0])
def span(I):
    W=zero
    for x in I:W=ext(W,x)
    return W
def closed(I):
    old={x:[] for x in sorted(I)}
    while True:
        new=dict(old)
        for x in sorted(old):
            for a in sorted(I):
                if B(x,a)and x^a not in new:new[x^a]=old[x]+[a]
        if len(new)==len(old):return new
        old=new
def spaces(V):
    T={zero}
    for x in sorted(V):T|={ext(W,x) for W in T}
    return sorted(T,key=lambda W:(len(W),sorted(W)))
def groups(T,F):
    g={}
    for j,W in enumerate(T):
        s=tuple(rank(span(list(W)+list(f)))-rank(W)for f in F)
        g.setdefault(s,[]).append(j)
    return list(g.values())
def bits(X):return sum(x<<i for i,x in enumerate(X))
def check(v,T):
    # One representative per occupied type. Check transport of every reachable subspace.
    grades=sorted(v);S=sorted(span(v))
    profiles={x:bits(B(x,y)for y in grades)for x in S}
    assert len(set(profiles.values()))==len(S)
    count=0
    for i,p in enumerate(grades):
        for j,q in enumerate(grades):
            if i==j:continue
            a=B(p,q)
            E=lambda v:v^(((v>>i)&a)<<j)
            nv=grades.copy();nv[j]^=p*a
            f2={x:bits(B(x,y)for y in nv)for x in S}
            assert all(E(profiles[x])==f2[x]for x in S)
            for W in T:
                TW=frozenset(E(profiles[x])for x in W)
                assert TW==frozenset(f2[x]for x in W)
                for x in nv:
                    assert (f2[x]in TW)==(x in W)
                    assert ext(TW,f2[x])==frozenset(f2[y]for y in ext(W,x))
                    count+=1
    return count
for x in range(16):
    for y in range(16):assert Q(x^y)==Q(x)^Q(y)^B(x,y)
assert sum(Q(x)for x in range(16))==10
result={}
for plus in (False,True):
    V={1,2,5,6,8}if plus else{1,2}
    for m in data['models'].values():
        c=[(1<<(p%2))^(4*h if plus else 0)for p,h in zip(m['phase'],m['J10'])]
        if plus:
            c.append(8);assert all(B(x,8)==h for x,h in zip(c,m['J10']))
        assert set(c)==V
        assert all(B(c[i],c[j])==(m['phase'][i]^m['phase'][j])%2 for i in range(512)for j in range(512))
    D=closed(V)
    assert all((x^y)in D for x in D for y in D if B(x,y))
    assert set(D)==({x for x in range(16)if Q(x)}if plus else {1,2,3})
    for x,w in D.items():
        start=x
        for actor in reversed(w):start^=actor
        assert start in V and start not in w
        p=start
        for a in w:assert B(a,p);p^=a
        assert p==x
        for a in reversed(w):assert B(a,p);p^=a
        assert p==start
    T=spaces(D);H=Counter(rank(W)for W in T)
    P=[s for j in range(1,len(V)+1)for s in combinations(sorted(V),j)]
    picked=[groups(T,[f for f in P if len(f)<=j])for j in range(1,len(V)+1)]
    per=[len(g)for g in picked]
    assert per==([24,50,52,52,52]if plus else[4,5])
    future=[len(groups(T,[(x,)for x,path in D.items()if len(path)<=d]))for d in range(3)]
    assert future[-1]==len(T)
    tests=check(V,T)
    result['listener' if plus else 'base']=dict(roles=sorted(V),reachable=D,
        subspaces=[sorted(W)for W in T],hist=dict(sorted(H.items())),subset=per,
        depth=future,mergeBeforeLast=[g for g in picked[1 if plus else 0]if len(g)>1],
        checks=tests)
    print('Rank',rank(span(V)),'occupied',sorted(V),'reachable',sorted(D),'spans',len(T),dict(sorted(H.items())))
    print('Immediate subset classes',per,'fixed-actor path classes',future,'covariant updates',tests)
Path('spans.json').write_text(json.dumps(result,separators=(',',':'))+'\n')
