"""Verify cost by shared circuits and path law by explicit suffix observables."""
from functools import lru_cache
from itertools import combinations, product
from math import inf
from collections import Counter

def span(base):
    a={0}
    for x in base:
        if x not in a: a |= {y^x for y in a}
    return frozenset(a)

def space(n):
    return span(sum(((t>>i)&1)<<t for t in range(1<<n)) for i in range(n))

def gates():
    # Normalize each truth table to 0 on row 0. Complementing an AND input
    # adds only old functions, so this enumerates all affine-wrapped DAGs.
    levels=[{space(3)}]
    for _ in range(2):
        nxt=set(levels[-1])
        for l in levels[-1]:
            for a,b in combinations(l,2):
                w=a&b
                if w not in l: nxt.add(l | {p^w for p in l})
        levels.append(nxt)
    print('shared libraries at 0,1,2 gates:',*(len(v) for v in levels))
    # For each library, retain each possible joint zero set (passing states)
    # together with the full partition of outputs. Arbitrarily many outputs.
    def partitions(l):
        d={(255,):0}
        for bit in sorted(l):
            for blocks,r in list(d.items()):
                nxt=tuple(sorted(w for b in blocks for w in (b&bit,b&~bit) if w))
                d[nxt]=min(d.get(nxt,r+1),r+1)
        return [(next(b for b in bs if b&1),r,bs) for bs,r in d.items()]
    info={l:partitions(l) for l in levels[-1]}
    for y in range(2,256,2):
        d=min(r for m,r,_ in info[space(3)] if not m&y)
        for g,libs in enumerate(levels):
            feasible=[(r,sum(bool(b&(y|1)) for b in bs))
                      for l in libs for m,r,bs in info[l] if not m&y]
            assert min(r for r,_ in feasible)==max(1,d-g)
            assert min(i for _,i in feasible)==1<<max(1,d-g)
    print('all 127 nonempty competitor sets in 3 dimensions, width and image verified')

def rigidity():
    n=4
    forms=space(n)
    # Delete the root bit. Each k-tuple covers the union of its supports.
    covers={0}
    price={}
    for k in range(1,n+1):
        covers={c|w for c in covers for w in forms}
        for mask in covers:
            y=mask
            while y:
                price.setdefault(y,k)
                y=(y-1)&mask
    assert len(price)==32767
    counts=Counter()
    for y,k in price.items():
        m=y.bit_count()
        assert m >= (1<<k)-1
        if m==(1<<k)-1:
            ds={t for t in range(16) if y>>t&1}
            assert span(ds)==ds|{0}
            counts[k]+=1
    print('all 32767 nonempty competitor sets in dimension 4, equality cases',dict(sorted(counts.items())))

def onward(seeds,steps):
    live=set(seeds)
    todo=list(live)
    while todo:
        for q in steps(todo.pop()):
            if q not in live: live.add(q);todo.append(q)
    return frozenset(live)

@lru_cache(None)
def dist(l,x,y):
    if y>>x&1: return inf
    masks={y}
    for k in range(1,5):
        masks={m & ~p for m in masks for p in l if not (p>>x&1)}
        if 0 in masks: return k
    return inf

def paths(n):
    count=0
    dist.cache_clear()
    N=1<<n
    maps=[tuple(sum(((b>>t[i])&1)<<i for i in range(n)) for b in range(N))
          for t in product(range(n),repeat=n)]
    # Work over labeled raw states. No minimality assumed. Collapse
    # complementary views and swapping the two letters by symmetry.
    for a,b in combinations(maps,2):
        count+=test(n,N,a,b)
    for a in maps: count+=test(n,N,a,a)
    print('all raw deterministic binary machines, two commands, n',n,
          'representatives incl. views',count)

def test(n,N,a,b):
    images=[tuple(next(j for j in range(n) if m[1<<j]>>i&1) for m in (a,b)) for i in range(n)]
    R=[onward([i],lambda j:images[j]) for i in range(n)]
    bits=[sum(1<<j for j in r) for r in R]
    for v in range(N//2):
        probes=onward([v],lambda p:(a[p],b[p]))
        l=span(probes|{N-1})
        d=[[dist(l,x,ys) for ys in bits] for x in range(n)]
        for x in range(n):
            for z in range(n):
                eq=any(all((f>>x^f>>u)&1==0 for f in probes) for u in R[z])
                assert (d[x][z]==inf)==eq
                for y in range(n):
                    m=min(d[x][y],d[y][z])
                    assert d[x][z]>=m
                    if y in R[x] and z in R[y]: assert d[x][z]==m
    return N//2

if __name__=='__main__':
    gates()
    rigidity()
    for n in (1,2,3,4): paths(n)
