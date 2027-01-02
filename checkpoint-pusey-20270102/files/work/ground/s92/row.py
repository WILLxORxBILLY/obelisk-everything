# a row of n: made meanings are the pairs {i, j} of n + 1 points; a loop of four planes is the four triangles of four points
import itertools
for n in range(2,10):
    pt={frozenset((i,j)):sum(1<<k for k in range(i,j)) for i,j in itertools.combinations(range(n+1),2)}
    B=lambda a,b: sum((a>>i&1)&(b>>(i+1)&1)^(a>>(i+1)&1)&(b>>i&1) for i in range(n-1))%2
    P={1<<i for i in range(n)}; f=list(P)
    while f:
        g=[]
        for p in f:
            for r in list(P):
                if B(p,r) and p^r not in P: P.add(p^r); g.append(p^r)
        f=g
    ok=sorted(P)==sorted(pt.values()) and all((B(pt[a],pt[b])==1)==(len(a&b)==1) for a,b in itertools.combinations(pt,2)) and all(pt[frozenset((i,j))]^pt[frozenset((j,k))]==pt[frozenset((i,k))] for i,j,k in itertools.combinations(range(n+1),3))
    print(n,len(P),ok)
