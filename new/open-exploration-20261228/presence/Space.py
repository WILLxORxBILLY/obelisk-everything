"""Check every actual XOR and temporary lifetime in the one-position construction."""
from itertools import combinations
from collections import Counter

def bitset(xs):
    return sum(1<<i for i in xs)


def positive(x,y):
    return (x&y).bit_count()%2


def run(n):
    tail = list(range(2,n+1))
    H = {t for t in range(1<<(n+1)) if t&3 in (1,2) and t.bit_count()%2==0}
    p = 3
    X = H|{p}
    k = 1<<(n-2)
    base = {p}|{1|(1<<i) for i in tail}
    assert len(base)==n and len(X)==2*k+1
    assert len({tuple(positive(x,y) for y in base) for x in X})==len(X)
    # All present triangles are exactly the k containing p.
    tri = {tuple(sorted((x,y,x^y))) for x,y in combinations(X,2)
           if positive(x,y) and x^y in X}
    assert len(tri)==k and all(p in t for t in tri)
    assert Counter(x for row in tri for x in row)==Counter({x:(k if x==p else 1) for x in X})
    if n==4:
        minima = []
        for m in range(1<<len(X)):
            S = {x for j,x in enumerate(sorted(X)) if m>>j&1}
            def generates(U):
                Y=set(U)
                while True:
                    Z=Y|{x^y for x,y in combinations(Y,2) if positive(x,y) and x^y in X}
                    if Y==Z: return Z==X
                    Y=Z
            if generates(S) and not any(generates(S-{x}) for x in S):
                minima.append(S)
        assert len(minima)==2**k+k*2**(k-1) and all(len(S)==k+1 for S in minima)
    A = set(base)|{1|bitset(tail[:3])}
    assert len(A)==n+1 and A<=X
    scratch = None
    used = 0
    def append(x,y):
        nonlocal scratch,used
        assert (x in A or x==scratch) and (y in A or y==scratch)
        assert positive(x,y)
        z = x^y
        if z in X:
            assert z not in A
            A.add(z)
        else:
            assert scratch is None
            scratch=z
            used+=1
        return z
    def via(x,y,w,z):
        nonlocal scratch
        assert scratch is None
        t = append(x,y)
        assert t==scratch
        assert append(t,w)==z
        scratch=None
    for i in tail: append(p,1|(1<<i))
    # Grow triples in order of their distance from the first three tails.
    initial = set(tail[:3])
    for t in sorted(combinations(tail,3),key=lambda t:len(set(t)-initial)):
        target = bitset(t)|1
        if set(t)!=initial:
            i = min(initial-set(t))
            j = min(set(t)-initial)
            w = target^(1<<i)^(1<<j)
            via(1|(1<<i),1|(1<<j),w,target)
        append(p,target)
    for m in range(5,n,2):
        for t in combinations(tail,m):
            x = 1|bitset(t[:-2])
            y = 2|bitset([t[0],t[-2],t[-1]])
            w = 2|(1<<t[0])
            target = 1|bitset(t)
            via(x,y,w,target)
            append(p,target)
    assert A==X and scratch is None and used==k-n
    print('rank, items, minimal persistent supply, one scratch supply, temporary uses',
          n,len(X),k+1,len(base)+1,used)


if __name__=='__main__':
    for n in [4,6,8,10,12]: run(n)


def reuse(n):
    """A separate plan. Keep each temporary for a whole batch of products."""
    p = 3
    tail = list(range(2,n+1))
    A = {p,1|bitset(tail[:3])}|{1|(1<<i) for i in tail}
    def produce(x,y,scratch=None):
        assert x in A and (y in A or y==scratch) and positive(x,y)
        assert (x^y)&3 in (1,2) and x^y not in A
        A.add(x^y)
    for x in list(A-{p}): produce(x,p)
    def layer(U):
        return {e|bitset(t) for k in range(1,len(U)+1,2) for t in combinations(U,k) for e in (1,2)}
    def batch(x,y):
        assert x in A and y in A and positive(x,y)
        t=x^y
        assert t&3 in (0,3) and t!=p
        for z in list(A-{p}):
            if positive(z,t) and z^t not in A: produce(z,t,t)
    a,b,c=(1<<j for j in tail[:3])
    assert layer(tail[:3])<=A
    for j,i in enumerate(tail[3:],3):
        u=1<<i
        batch(1|u,1|a)
        batch(1|u,1|b)
        batch(1|u|a|c,2|c)
        assert layer(tail[:j+1])<=A
    assert A=={p}|layer(tail)
    print('reused, rank, lower and upper lifetimes',n,
          max(0,n-2-((n+1).bit_length()-1)),3*(n-4))


if __name__=='__main__':
    for n in [4,6,8,10,12]: reuse(n)
