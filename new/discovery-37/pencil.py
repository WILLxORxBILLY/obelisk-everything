from bank import *
from itertools import combinations
V=set(range(len(L)))
N=[{j for j,h in enumerate(L) if len(g&h)==7} for g in L]
side=[{i for i,g in enumerate(L) if len(g&L[0]) in w} for w in [(0,3,15),(1,7)]]
assert all(len(u)==135 for u in side)
assert all(len(N[i])==15 and N[i]<=side[1-b] for b in (0,1) for i in side[b])
P={x:{i for i,g in enumerate(L) if x in g} for x in A}
for p in P.values():
    assert all(len(s&p)==15 for s in side)
    assert all(len(n&p)==(7 if i in p else 1) for i,n in enumerate(N))
# If two neighbors are positive, every common neighbor is forced positive.
# The common neighbors of that triple include the two we began with and a third.
triples=0
for i,g in enumerate(L):
    for j,k in combinations(N[i],2):
        C=N[j]&N[k]
        T=set.intersection(*(N[c] for c in C))
        assert len(C)==len(T)==3 and i in C
        a,b=g-L[j],g-L[k]
        assert {g-L[t] for t in T}=={a,b,a^b}
        triples+=1
# Force closure of the center and seven adjacent positives, in every orientation.
def closure(s):
    while True:
        t=s|{j for j,n in enumerate(N) if len(s&n)>=2}
        if s==t:return t
        s=t
checks=0
for x,p in P.items():
    for i in p:
        assert closure({i}|(N[i]&p))==p
        checks+=1
print('supports',len(L),'points',len(P),'sides',list(map(len,side)))
print('local XOR checks',triples,'closures',checks)
