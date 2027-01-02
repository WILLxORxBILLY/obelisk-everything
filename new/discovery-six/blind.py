"""Reconstruct the obstruction directly from the historical comparison rows."""
from pathlib import Path
from itertools import combinations
from functools import cache
import os
D=Path(os.environ['OUT'])
rows,initial,*L=[tuple(map(int,line.split())) for line in (D/'input').read_text().splitlines()]
L=list(map(frozenset,L))
charts=[initial];ids={initial:0};to=[]
for f in charts:
    edges=[]
    for a,r in enumerate(rows):
        g=tuple(sorted(x^(((x&r).bit_count()%2)<<a) for x in f))
        if g not in ids:ids[g]=len(charts);charts.append(g)
        edges.append(ids[g])
    to.append(edges)
assert len(charts)==12096
F=list(map(set,charts))
allowed=set(map(int,(D/'possible.ids').read_text().split()))
def runs(f,t):
    yield (f,)
    if t:
        for j in to[f]:
            for rest in runs(j,t-1):yield (f,)+rest
def rank(e):
    h={0}
    for x in e:
        if x not in h:h|={y^x for y in h}
    return len(h).bit_length()-1
@cache
def win(group,known,f,t):
    v=F[f]
    classes={}
    for j in group:classes.setdefault(frozenset(L[j]&v),[]).append(j)
    for seen,part in classes.items():
        h=known|seen
        if rank(h)==4 and f in allowed:continue
        if not t or not any(win(tuple(part),h,g,t-1) for g in to[f]):return False
    return True
def obstruction(hard,c):
    groups={}
    for i in hard:groups.setdefault(L[i]&F[c],[]).append(i)
    assert all(groups)
    for size in range(1,max(map(len,groups.values()))+1):
        for group in groups.values():
            for p in combinations(group,size):
                if not win(p,frozenset(),c,3):
                    return p
    raise AssertionError("no obstruction")
for i in (387,759,1212,2062,2936):
    words=0
    for path in runs(i,3):
        seen=set().union(*(F[j] for j in path))
        if any(seen.isdisjoint(l) for l in L):continue
        assert len(path)==4
        words+=1
        prev=set().union(*(F[j] for j in path[:-1]))
        hard=[n for n,l in enumerate(L) if prev.isdisjoint(l)]
        c=path[-1]
        witness=obstruction(hard,c)
        print(*path,'late',len(hard),'minimal',witness,'common',sorted(L[witness[0]]&F[c]))
    assert words
