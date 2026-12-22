"""Exhaust all single-bit response functions through four binary coordinates."""
from collections import Counter
from itertools import product
if not __debug__:raise RuntimeError("Keep assertions enabled")
for n in range(1,5):
    N=2**n
    V=range(N)
    dist=Counter()
    for g in product((0,1),repeat=N):
        P={v for v in V if all(g[x^v]==g[x] for x in V)}
        assert 0 in P and all(x^y in P for x in P for y in P)
        rows={}; reverse={}
        for x in V:
            a=tuple(g[x^t] for t in V)
            key=min(x^v for v in P)
            assert rows.setdefault(key,a)==a
            assert reverse.setdefault(a,key)==key
        assert len(rows)*len(P)==N
        dist[len(rows)]+=1
    print('n',n,'Boolean functions',sum(dist.values()),'required record count -> functions',sorted(dist.items()))
print('PASS')
