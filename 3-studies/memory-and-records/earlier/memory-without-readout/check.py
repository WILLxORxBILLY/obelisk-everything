"""Exact pair partitions. Each pass applies generators to a spanning forest."""
from itertools import combinations
from collections import Counter

def depth(X, maps, x, y):
    parent = {v:v for v in X}
    def root(v):
        while parent[v] != v:
            parent[v] = parent[parent[v]]
            v = parent[v]
        return v
    frontier = [(x,y)]
    parent[x] = y
    counts = [len(X)-1]
    while frontier and counts[-1]>1:
        nxt = []
        for a,b in frontier:
            for g in maps:
                u,v = root(g[a]),root(g[b])
                if u!=v:
                    parent[u] = v
                    nxt.append((g[a],g[b]))
        counts.append(counts[-1]-len(nxt))
        frontier = nxt
    return counts

def parity(v):
    return bin(v).count("1")%2

def check(d):
    X = [x for x in range(1,2**(d+1)) if not parity(x)]
    basis = [3<<i for i in range(d)]
    for name,D in [('all',X),('basis',basis),('minimum',basis+([15] if d>2 else []))]:
        maps = [{x:x^a if parity(x&a) else x for x in X} for a in D]
        hist = Counter()
        for x,y in combinations(X,2):
            c = depth(X,maps,x,y)
            if name=='all':
                q = 2**(d-2)
                expected = 2*q-1 if parity(x&y) else 3*q//2-2
                assert c[1]==expected and len(c)==(2 if d==2 else 3)
            hist[len(c)-1 if c[-1]==1 else -1] += 1
        assert (-1 in hist) == (name=='basis' and d>2)
        print(d,name,dict(sorted(hist.items())))
for d in (2,4,6):
    check(d)
for p in (3,5,7,11,13,17,19):
    X=range(p)
    assert all(len(depth(X,[[(i+1)%p for i in X]],a,b))==p-1
               for a,b in combinations(X,2))
print('Prime cycles passed through 19. -1 means disconnected at saturation.')

def census():
    X = [x for x in range(1,32) if not parity(x)]
    maps = {a:{x:x^a if parity(x&a) else x for x in X} for a in X}
    pairs = list(combinations(X,2))
    for k in range(5,16):
        best, winners, example = 100, 0, None
        for D in combinations(X,k):
            gs = [maps[a] for a in D]
            worst = 0
            for x,y in pairs:
                c = depth(X,gs,x,y)
                if c[-1]!=1 or len(c)-1>best:
                    break
                worst = max(worst,len(c)-1)
            else:
                if worst==2:
                    missing = set(X)-set(D)
                    assert all(not parity(a&b) for a,b in combinations(missing,2))
                if worst<best:
                    best, winners, example = worst, 0, D
                winners += 1
        print(k,best,winners,example,flush=True)
print('directions, optimal depth, number attaining it, first example')
census()

# Independently enumerate the predicted families for the optimum in d=4.
X4 = [x for x in range(1,32) if not parity(x)]
for k in range(4):
    assert sum(all(not parity(a&b) for a,b in combinations(M,2))
               for M in combinations(X4,k)) == [1,15,45,15][k]

# Coordinate pairs span a maximal totally isotropic subspace.
X6 = [x for x in range(1,128) if not parity(x)]
D6 = [a for a in X6 if any(parity(a&b) for b in (3,12,48))]
assert len(D6)==56
maps6 = [{x:x^a if parity(x&a) else x for x in X6} for a in D6]
assert all(depth(X6,maps6,x,y)[2:]==[1]
           for x,y in combinations(X6,2))
print('Maximal isotropic deletion passed in dimension six.')

