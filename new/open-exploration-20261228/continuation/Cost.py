"""Compare path-based live states and exact linear measurement counts."""
from collections import Counter
from itertools import product
from Check import basic
from Motion import cycle, join, laws, span


def check(law):
    c,e,w = law
    n = len(c)
    S = range(1 << n)
    def mul(x,y):
        z = 0
        for i,j in product(range(n),repeat=2):
            if (x >> i) & (y >> j) & 1:
                z ^= c[i][j]
        return z
    t = [[mul(x,y) for y in S] for x in S]
    v = [(x & w).bit_count() % 2 for x in S]
    rows,L = basic(t,e,v)
    D = {x for x in S if not L[x]}
    U = {x for x in S if e in t[x]}
    T = {x for x in S if not any(rows[x][d] for d in D)}
    k = len(T).bit_length()-1
    assert T == span(u^e for u in U)
    assert len(T)*len(D)==len(S) and D<=T and len(D)==len(span(D))
    assert (L in rows) == (n==2)
    assert any(all(rows[u][x]^v[x]==L[x] for x in S) for u in U)==(n==2)
    assert any(all(x!=t[x][u] if L[x] else x==t[x][u] for x in S)
               and all((x^t[x][u]) in (0, e^u) for x in S) for u in U)==(n==2)
    assert (len(span(U))==len(S))==(len(D)<=2)
    assert all(x==0 or L[x] or v[x] for x in S)==(len(D)<=2)
    if n<=4:
        # Exact search over intersections of zero-answer kernels.
        def cost(probes,goal):
            current = {frozenset(S)}
            reached = set(current)
            for i in range(n+1):
                if any(K<=goal for K in current): return i
                current = {frozenset(x for x in K if not rows[x][p])
                           for K in current for p in probes}-reached
                reached.update(current)
            return None
        assert cost(S,D)==k and cost(U,D)==k+int(len(D)>1)
        assert cost(S,{0})==n and cost(U,{0})==(n if len(D)<=2 else None)
    if 2*k == n:
        assert all(t[x][y]==0 for x,y in product(T,repeat=2))
        atoms = [x for x in S if t[x][x]==x and len(set(t[x]))==4]
        assert len(atoms)==k and all(t[x][y]==0 for x in atoms for y in atoms if x!=y)
        assert all(t[x][y]==t[y][x] for x in atoms for y in S)
        assert span(y for x in atoms for y in t[x])==set(S)
    return n,k,len(D)


if __name__ == '__main__':
    checked = Counter(check(g) for n in (2,4) for g in laws(n))
    print('XOR models (dimension, live query cost, dead count)',sorted(checked.items()))
    a = cycle(1,1)
    print('larger cases',[check(g) for g in (cycle(1,5), cycle(2,1),join(a,join(a,a)))])
