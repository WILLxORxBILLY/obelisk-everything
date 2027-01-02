from itertools import product
from math import prod
from functools import lru_cache
D=[v for v in product((1,-1),repeat=5) if prod(v)==1]
def bad(i,j):return sum(a!=b for a,b in zip(D[i],D[j]))==4
adj=[sum(1<<j for j in range(16) if bad(i,j)) for i in range(16)]
E=[0]
for m in range(1,65536):
    i=m&-m
    E.append(E[m-i]+(m&adj[i.bit_length()-1]).bit_count())
W=[2268*(i.bit_count()*(i.bit_count()-1)//2)+494*h for i,h in enumerate(E)]
for k in [1,2,3]:
    if k==1:groups=[65535]
    if k==2:groups=min(((i,65535-i) for i in range(1,65535,2)),key=lambda x:W[x[0]]+W[x[1]])
    if k==3:
        best=10**10
        for i in range(1,65535,2):
            u=65535-i
            l=u&-u
            j=u-l
            while j:
                a=W[i]+W[u-j]+W[j]
                if a<best:best=a;groups=[i,u-j,j]
                j=(j-1)&(u-l)
    print(k,groups,[m.bit_count() for m in groups],sum(E[m]for m in groups),sum(W[m]for m in groups))
@lru_cache(None)
def part(u,k):
    if k==0:return [] if not u else None
    b=u.bit_count()
    i=u&-u
    j=u-i
    while True:
        m=i+j
        if not E[m] and b//k<=m.bit_count()<=(b+k-1)//k:
            p=part(u-m,k-1)
            if p is not None:return [m]+p
        if not j:break
        j=(j-1)&(u-i)
for k in range(4,17):
    groups=part(65535,k)
    assert groups and len(groups)==k and sum(groups)==65535
    assert all(not E[m] and 16//k<=m.bit_count()<=(15+k)//k for m in groups)
    print(k,groups)
