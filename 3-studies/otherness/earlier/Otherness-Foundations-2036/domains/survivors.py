"""Group charged words by their actual report. Independently try every
occupancy of singleton and doublet blocks for small flag counts."""
from itertools import product
from collections import defaultdict
from math import comb
if not __debug__:raise RuntimeError("assertions required")
def reports(n):
    d=defaultdict(list)
    for s in product((-1,1),repeat=n):
        d[sum(s),tuple(s[0]*x for x in s[1:])].append(s)
    assert all(len(g)==1 or (len(g)==2 and sum(g[0])==0 and
               all(x==-y for x,y in zip(*g))) for g in d.values())
    assert all(len({s[0] for s in g})==len(g) for g in d.values())
    return len(d),sum(len(g)==2 for g in d.values())
counts=[reports(n) for n in range(1,13)]
for n,(m,b) in enumerate(counts,1):
    assert b==(0 if n%2 else comb(n,n//2)//2)
    assert m==2**n-b and 4*b<=2**n
    print('n, reports, doublets',n,m,b)
# Enumerate reachable states (number of singletons, number of doublets).
k=0
for d in range(1,13):
    slots={(x,y) for y in range(d//2+1) for x in range(d-2*y+1)}
    reach={(0,0)}
    for m in range(1,13):
        reach={(a+x,b+y) for a,b in reach for x,y in slots}
        for n,(_,b) in enumerate(counts,1):
            actual=(2**n-2*b,b) in reach
            assert actual==(m*d>=2**n and (n%2!=0 or d>=2))
            k+=1
print('PASS',k,'direct occupancy tests and all report fibers through 12 signs')
