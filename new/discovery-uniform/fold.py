"""Uniform one-product compression. Input is an explicit set of distinct n-bit keys."""
import itertools
def parity(x):return x.bit_count()&1
def at(L,x):return sum(parity(x&m)<<i for i,m in enumerate(L))
def key(p,x):
    u,v,w=p['product']
    return at(p['rows'],x) | ((parity(x&w)^(parity(x&u)&parity(x&v)))<<len(p['rows']))
def spaces(A,n):
    # Standard least-representative order. Lines forbidden by actual triples.
    N=1<<n;bad=[0]*N
    for x in A:
        star=sum(1<<(x^y) for y in A if x!=y)
        for y in A:
            if x!=y:bad[x^y]|=star^(1<<(x^y))
    for a in range(1,N):
        for b in range(a+1,N):
            if (a^b)<b or (bad[a]>>b)&1:continue
            for c in range(b+1,N):
                if min(a^c,b^c,a^b^c)<c:continue
                if ((bad[a]|bad[b]|bad[a^b])>>c)&1:continue
                if (bad[a]>>(c^b)|bad[b]>>(c^a)|bad[a^b]>>(c^a))&1:continue
                yield a,b,c
def basis(G,n):
    rows=[];span={0}
    for m in sorted(range(1,1<<n),key=int.bit_count):
        if m in span or any(parity(m&t) for t in G):continue
        span|={s^m for s in span};rows.append(m)
        if len(rows)==n-len(G):break
    return rows
def find(A,n):
    assert len(set(A))==len(A) and all(0<=x<1<<n for x in A)
    # Search the first survivor. If needed continue to subsequent spaces.
    probes=0
    for ordinal,G in enumerate(spaces(A,n),1):
        L=basis(G,n)
        buckets={}
        for x in A:buckets.setdefault(at(L,x),[]).append(x)
        assert max(map(len,buckets.values()))<=2
        pairs=[g for g in buckets.values() if len(g)==2]
        target=(1<<len(pairs))-1
        S=[(0,0)]
        for j in range(n):
            u,v=[sum(((x>>j)&1)<<i for i,x in enumerate(t)) for t in zip(*pairs)] if pairs else (0,0)
            S.extend([(x^u,y^v) for x,y in S])
        lin={x^y:k for k,(x,y) in reversed(list(enumerate(S)))}
        for u,(x,y) in enumerate(S):
            for v in range(u):
                a,b=S[v];probes+=1
                w=lin.get(target^(x&a)^(y&b))
                if w is not None:
                    p=dict(n=n,kernel=G,rows=L,product=[u,v,w],pairs=len(pairs),tests=probes,space=ordinal)
                    assert len({key(p,x) for x in A})==len(A)
                    return p
    return None
