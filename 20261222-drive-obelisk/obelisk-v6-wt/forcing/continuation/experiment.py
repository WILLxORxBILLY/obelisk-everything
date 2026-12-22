"""Exact finite audits of the infinite proofs. Run with python3 -B experiment.py."""
from itertools import product, combinations, permutations
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "frontier"))
from trace import echelon, reduce_class, returning
from index_check import H, bag

A,B,S,T = map(bag, "abst")
ZERO = bag("")
V = bag("bbs")

def add(x,y):
    return tuple(i+j for i,j in zip(x,y))

def scale(n,x):
    return tuple(n*i for i in x)

def det(x,y):
    a,b,s,t = x
    p,q,u,v = y
    return a*q-b*p+s*v-t*u, (t-s)*p+(s+t)*q+(a-b)*u+(-b-a)*v

def silent(x,y):
    return det(x,y) == (0,0)

def coords(x):
    a,b,s,t = x
    return (b-a,-t),(s+t,-a)

def record(u,v):
    return (-v[1],u[0]-v[1],v[0]+u[1],-u[1])

def chart(k,x):
    u,v = coords(x)
    if u[0]*v[1] == u[1]*v[0]:
        return record(add(u,scale(k,v)),v)
    return x

def combine(k,x,y):
    return chart(-k,add(chart(k,x),chart(k,y)))

def charge(x):
    a,b,s,_ = x
    return (a+s)%2,(b+s)%2

def f(x):
    norm = x[0]**2+2*x[1]**2
    while norm and norm % 11 == 0:
        norm //= 11
        x = scale(-1,x)
    return x

def twist(x):
    return record(*map(f,coords(x)))

def compare(x,y):
    u,v = coords(x)
    p,q = coords(y)
    return (u==p, v==q, add(u,v)==add(p,q))

def audit():
    points = list(product(range(-1,2),repeat=4))
    x,y = record((3,0),(0,0)),record((0,1),(0,0))
    points += [x,y,add(x,y),V,bag('bbt')]
    assert twist(add(twist(x),twist(y))) != add(x,y)
    for p,q in product(points,repeat=2):
        assert twist(twist(p)) == p and twist(H(p)) == H(twist(p))
        assert charge(twist(p)) == charge(p)
        assert silent(p,q) == silent(twist(p),twist(q))
        assert compare(p,q)[:2] == compare(twist(p),twist(q))[:2]
    print('Two comparisons survive a nonadditive twist.',len(points)**2,'ordered pairs checked.')
    for k in (-4,-2,0,2,4):
        for p in points:
            assert chart(-k,chart(k,p)) == p and chart(k,H(p)) == H(chart(k,p))
            for q in points:
                w = combine(k,p,q)
                assert silent(p,q) == silent(chart(k,p),chart(k,q))
                assert charge(w) == charge(add(p,q))
                if silent(p,q) or (not any((p[0],p[3],q[0],q[3]))):
                    assert w == add(p,q)
                assert coords(p)[1] == coords(chart(k,p))[1]
        print('k =',k,'passed',len(points)**2,'pairs.')
    for k in range(-20,21):
        m = 2+k
        n = 1+2*m*m
        assert combine(k,combine(k,B,B),S) == V
        z,v = chart(k,A),chart(k,V)
        cols = echelon(z,v)
        assert returning(z,v) == n
        states = [reduce_class(scale(i,B),cols) for i in range(n)]
        assert len(set(states)) == n and reduce_class(scale(n,B),cols) == ZERO
        for i,j,h in product(range(10),range(4),range(3)):
            p = add(scale(i,B),add(scale(j,chart(k,S)),scale(h,T)))
            assert reduce_class(p,cols) == states[(i-2*j+m*h)%n]
    print('41 shifts, 4920 plotted word endpoints and all b periods checked by integer elimination.')

def graph(n):
    # Erase all three edge colors, recover long lines via common neighbors of triples.
    points = list(product(range(n),repeat=2))
    def triple(p):
        return (*p,(-sum(p))%n)
    adj = {p:{q for q in points if any(a==b for a,b in zip(triple(p),triple(q)))} for p in points}
    lines = set()
    for p,q,r in combinations(points,3):
        if q in adj[p] and r in adj[p] and r in adj[q]:
            s = frozenset(adj[p]&adj[q]&adj[r])
            if len(s)>=5 and all(s<=adj[u] for u in s):
                lines.add(s)
    assert len(lines)==3*n
    families = {frozenset(d for d in lines if c==d or c.isdisjoint(d)) for c in lines}
    assert len(families)==3
    origin=(0,0)
    for perm in permutations(families):
        a,b,c = [{p:next(d for d in fam if p in d) for p in points} for fam in perm]
        def meet(f,x,g,y):
            z, = f[x]&g[y]
            return z
        def component(f,g,x,y):
            u = meet(f,y,g,origin)
            v = meet(f,origin,c,u)
            w = meet(f,x,g,v)
            return meet(g,origin,c,w)
        for p,q in product(points,repeat=2):
            z = meet(a,component(a,b,p,q),b,component(b,a,p,q))
            assert z == tuple(i%n for i in add(p,q))
    print('Order',n,'recovered',len(lines),'lines and all',6*n**4,'sums across all family orders.')

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit("Assertions must be enabled.")
    audit()
    for n in (5,6,7):
        graph(n)
