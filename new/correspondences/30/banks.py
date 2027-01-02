"""Finite controls for the arbitrary-dimension arguments in Rigidity.md."""
from itertools import product,permutations,combinations
from collections import Counter
import runpy
g=runpy.run_path('frame.py')
dot=g['dot']
def span(v):
    s=[0]
    for a in v:s.extend([x^a for x in s])
    return s
def bases(n):
    def rec(b,s):
        if len(b)==n: yield b
        for i in range(1,1<<n):
            if i not in s:yield from rec(b+(i,),s+[x^i for x in s])
    return rec((),[0])
def dual(v):
    # coupled row/column elimination
    n=len(v)
    a=[x+(1<<(n+k))for k,x in enumerate(v)]
    for k in range(n):
        j=next(j for j in range(k,n)if (a[j]>>k)&1)
        a[j],a[k]=a[k],a[j]
        for l in range(n):
            if l!=k and a[l]>>k&1:a[l]^=a[k]
    return tuple(sum(((a[j]>>(n+i))&1)<<j for j in range(n)) for i in range(n))
def orth(v,n):
    return [u for u in range(1<<n) if not any(dot(x,u) for x in v)]
def subspaces(n):
    level={frozenset({0}):()}
    while level:
        yield level
        nex={}
        for s,v in level.items():
            for x in range(1,1<<n):
                if x not in s:nex.setdefault(s.union(x^a for a in s),v+(x,))
        level=nex
def test3():
    print('rank, banks, literal, ordered frame, repaired, fused literal')
    for r,subs in enumerate(subspaces(6)):
        counters=Counter()
        for bank in subs.values():
            sig=[sum(dot(a,x)<<k for k,a in enumerate(bank))for x in range(64)]
            keys=[tuple(sig[x]for x in p)for p,j,c in g['rows']]
            separate=all(len(set(t))==3 for t in keys)
            assert separate==(len(set(keys))==168)
            def covers(pairs):
                m={}
                return all(m.setdefault(k,v)==v for k,v in pairs)
            goal=covers((k,c)for k,(_,j,c)in zip(keys,g['rows']))
            assert goal==separate
            counters['literal']+=covers((k,g['T'][j])for k,(_,j,_)in zip(keys,g['rows']))
            counters['sum']+=covers((sig[s],v)for s,v in zip(g['S'],g['T']))
            counters['goal']+=goal
        h=counters['goal']
        assert h==[0,0,0,44,182,42,1][r]
        assert counters['literal']==[0,0,10,623,599,63,1][r]
        assert counters['sum']==[0,0,0,1,8,10,1][r]
        print(r,len(subs),counters['literal'],h,h,counters['sum'])
def test(n):
    N=1<<n
    count=0; orbits=set(); diag=set(); inputs=[]
    for X in bases(n):
        F=dual(X)
        assert all(dot(x,f)==(i==j)for i,x in enumerate(X)for j,f in enumerate(F))
        # n^2-1 adaptive bits, including final column on the pivot complement.
        a,=orth(X[:-1],n)[1:]
        assert a==F[-1]
        pivot=a&-a
        y=X[-1] & ~pivot
        assert y^((1-dot(y,a))*pivot)==X[-1]
        s=span(X)[-1]|(span(F)[-1]<<n);diag.add(s)
        R=tuple(span([x for x in X if x>>k&1])[-1] for k in range(n))
        orbits.add(R)
        if n<=4:inputs.append(tuple(x+(f<<n) for x,f in zip(X,F)))
        count+=1
    print('n',n,'ordered',count,'distinct sums',len(diag),'sweeps',len(orbits),'optimal bits',n*n-1)
    assert count==(1<<(n*n-1)) or (count-1).bit_length()==n*n-1
    from math import factorial
    assert (len(orbits)==count//factorial(n))==(n<=3)
    if n==4:
        assert len(orbits)==420 and len(diag)==105
        # independently enumerate all admissible kernels without using the formula
        level={frozenset({0})}
        def bad(w):return (w%N)!=0 and (w//N)!=0 and not dot(w%N,w//N)
        for d in range(n):
            level={k.union(x^a for a in k)for k in level for x in range(1,N*N)
                   if x not in k and not any(bad(x^a)for a in k)}
        assert len(level)==172
        for k in level:
            q=[min(x^a for a in k)for x in range(N*N)]
            assert len({tuple(q[x]for x in p)for p in inputs})==count
        print('n 4, all',len(level),'minimum banks recover all ordered frames')
test3()
for n in (2,3,4):test(n)
