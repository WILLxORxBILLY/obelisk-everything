"""Compare the fixed-action prediction with all pairs of whole responses."""
from itertools import combinations
from census import dot, row_table
from functools import reduce
from operator import xor

def run(n,edges):
    rows = row_table(n,edges)
    basis = tuple(1<<i for i in range(n))
    def apply(z,f):
        return reduce(xor,(v for a,v in zip(basis,z) if a&f),0)
    def mul(x,y):
        # x applied after y
        return tuple(b^apply(x,a^rows[b]) for a,b in zip(basis,y))
    def wedge(a,b):
        return tuple((b if i&a else 0)^(a if i&b else 0) for i in basis)
    zero=(0,)*n
    queue=[zero]
    seen={zero}
    groups={}
    for z in queue:
        key=tuple(rows[apply(z,rows[a])] for a in basis)
        groups.setdefault(key,[]).append(z)
        for a in basis:
            new=tuple(b^(a if (i^rows[b])&a else 0) for i,b in zip(basis,z))
            if new not in seen:
                seen.add(new)
                queue.append(new)
    S=set(basis)
    while True:
        new={a^b for a,b in combinations(S,2) if dot(rows[a],b)}-S
        if not new: break
        S.update(new)
    H=[h for h in range(1<<n) if not rows[h] and {a^h for a in S}==S]
    tested=0
    for group in groups.values():
        gaps={zero}
        for x,y in combinations(group,2):
            tested+=1
            gap=tuple(map(xor,mul(x,y),mul(y,x)))
            if all(rows[v]==0 and dot(f,v)==0 for f in range(1<<n)
                   for v in [apply(gap,f)]):
                gaps.add(gap)
        span={0}
        predicted={zero}
        for f in set(rows):
            if f in span: continue
            r=apply(group[0],f)
            if rows[r]: continue
            span |= {v^f for v in span}
            predicted={tuple(map(xor,t,wedge(r^h,k))) for t in predicted for h in H for k in H}
        assert gaps==predicted
    print(n,edges,len(seen),'responses',len(groups),'old actions',tested,'distinct unordered pairs OK')

run(3,[(0,1),(1,2)])
run(4,[(0,1),(0,2),(0,3)])
run(5,[(0,1),(1,2),(2,3),(3,4)])
run(5,[(0,1),(1,2),(1,3),(1,4)])
