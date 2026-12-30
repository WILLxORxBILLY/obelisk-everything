"""Enumerate all ways of choosing existing products, using local tests.
No common law on the pairs and no assumption about which product is new."""
from audit import tables
from itertools import combinations
from collections import Counter
from math import prod
def checks(n):
    mask=(1<<n)-1
    stat=Counter()
    for r in tables(n):
        rows=[r[1<<i] for i in range(n)]
        groups=[]
        for i,j in combinations(range(n),2):
            x,y=rows[i],rows[j]
            if not x>>j&1:continue
            # Group the actual probes with equal known two-bit readouts.
            def ok(z):
                pairs=set((x>>k&1,y>>k&1,z>>k&1) for k in range(n))
                return len(pairs)==len({(a,c) for a,b,c in pairs})==len({(b,c) for a,b,c in pairs})
            answers=[z for z in rows if ok(z)]
            groups.append((x,y,answers))
            if x^y!=mask:
                assert answers==[z for z in rows if z==x^y]
        if not groups:continue
        stat['witnessed tables']+=1
        if not all(g[2] for g in groups):continue
        stat['closed tables']+=1
        if len(set(rows))==2:
            assert all(x^y==mask and len(A)==n for x,y,A in groups)
            stat['two complementary rows']+=1
        else:
            assert all(set(A)=={x^y} for x,y,A in groups)
            stat['XOR forced']+=1
        stat['ordered product choices']+=prod(len(g[2])**2 for g in groups)
    print(n,dict(stat),flush=True)
for n in range(2,7):checks(n)
