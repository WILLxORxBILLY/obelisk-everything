"""Check universal pair-separation construction and distribution bounds at small n."""
from itertools import combinations
from collections import Counter
def dot(a,b):return (a&b).bit_count()%2
def frames(n):
    def rec(P,L):
        if len(P)==n:
            # dual basis by scanning the tiny ambient space
            F=tuple(next(x for x in range(1,1<<n)if sum(dot(x,y)<<i for i,y in enumerate(P))==1<<k) for k in range(n))
            yield tuple(x|(f<<n) for x,f in zip(P,F))
        else:
            for x in range(P[-1]+1 if P else 1,1<<n):
                if x not in L:yield from rec(P+[x],L+[x^y for y in L])
    yield from rec([],[0])
def span(f):
    V=[0]
    for x in f:V.extend([x^y for y in V])
    return set(V)
def check(n):
    frameset=list(frames(n));spans=[span(f)for f in frameset]
    byType=Counter()
    for (F,V),(G,W) in combinations(zip(frameset,spans),2):
        if V!=W:
            i=next(i for i,p in enumerate(F)if p not in W)
            lam=F[i]>>n
            byType['different']+=1
        else:
            i,j=next((i,j)for i,j in combinations(range(n),2)
                     if any(dot(F[i]>>n,g)*dot(F[j]>>n,g)for g in G))
            lam=(F[i]^F[j])>>n
            byType['same']+=1
        A=[p for p in F if dot(p,lam)]
        B=[p for p in G if dot(p,lam)]
        # Independently test the linear-system criterion.
        if V!=W:
            assert len(A)==1 and A[0]not in W and B
        else:
            assert len(A)==2 and B and not any(dot(x,lam)for x in span(A)&span(B))
        if n<=3 or V==W:
            assert any(all(dot(p,b)for p in A)and not any(dot(p,b)for p in B)
                      for b in range(1,1<<(2*n)))
    print(n,'frames',len(frameset),'pairs',sorted(byType.items()))
    # Character sums on antiflags, direct exact validation.
    P=set().union(*map(set,frameset))
    assert len(P)==(2**n-1)*2**(n-1)
    assert max(abs(sum((-1)**dot(a,x) for x in P))for a in range(1,1<<(2*n)))==2**(n-1)
for n in range(2,5):check(n)
for n in range(2,6):
    tested=0;single=0
    for G in frames(n):
        # Normalize F to the standard frame. N=M^{-1}, row k is high half of G[k].
        if all((g%(1<<n)).bit_count()==1 for g in G):continue
        tested+=1
        missing=next(((1<<i)for g in G for i in range(n)if (g>>(n+i))&1 and not(g>>i&1)),None)
        if missing:
            r=missing;single+=1
        else:
            z=next(g>>n for g in G if (g>>n).bit_count()>=2)
            x=z&-z;z^=x;r=x|(z&-z)
        A=span([1<<i for i in range(n)if r>>i&1])
        C=span([g%(1<<n) for g in G if dot(r,g)])
        assert not any(dot(r,j)for j in A&C)
    print('pure probes',n,'ordered-normalized vs unordered nonstandard',tested,'singleton',single)
