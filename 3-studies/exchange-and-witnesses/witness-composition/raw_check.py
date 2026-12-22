"""Small, exhaustive checks for the raw comparison results."""
from itertools import combinations
from collections import Counter
from directions import Otherness, bits, parity, rank


def verify(n):
    edges = list(combinations(range(n),2))
    counts = Counter()
    for mask in range(1<<len(edges)):
        rows = [0]*n
        for i in bits(mask):
            a,b = edges[i]
            rows[a] |= 1<<b
            rows[b] |= 1<<a
        M = Otherness(rows)
        out = M.analyze()
        r = out.rank
        counts[r] += 1
        assert r == sum(rank(rows[i] for i in bits(c)) for c in out.components)
        if r == 0:
            assert mask == 0
            continue
        a,b = edges[next(bits(mask))]
        p,slots = M.exhibit(1<<a, 1<<b)
        assert len(slots) == r-2 and p == 1<<b
        assert all(not M.B(1<<a,x) and not M.B(p,x) for x,_ in slots)
        assert all(M.B(x,y)==(i==j) for i,(x,_) in enumerate(slots)
                   for j,(_,y) in enumerate(slots))
        # Check the parity test at every positive choice of the first edge.
        def edge(i,j):
            return (rows[i]>>j)&1
        for k in bits(mask):
            l,h = edges[k]
            new = [i for i in range(n) if i not in (l,h)]
            hit = any(edge(i,j) ^ (edge(i,l)&edge(j,h)) ^ (edge(i,h)&edge(j,l))
                      for i,j in combinations(new,2))
            assert hit == (r>=4)
            dual = all((1 ^ edge(l,j) ^ edge(i,h) ^ edge(i,j)) == (i==j)
                       for i in new for j in new)
            two_cliques = all(edge(l,i)==edge(i,h) for i in new) and all(
                edge(i,j)==(edge(l,i)==edge(l,j)) for i,j in combinations(new,2))
            assert dual == two_cliques
    print('Names', n, 'tables by rank',dict(sorted(counts.items())))
    return sum(counts.values())


def inequality(n):
    d = (1<<n)-1
    M = Otherness([d^(1<<i) for i in range(n)])
    assert M.analyze().rank == n
    for a,b in combinations(range(n),2):
        assert len(M.anchored(a,b)[1]) == n-2
    _,slots = M.anchored(0,1)
    for c,(u,v) in slots.items():
        def turn(t):
            return t ^ u ^ (d*M.B(t,v))
        for t in range(1<<n):
            if parity(t):
                assert turn(turn(t)) == t^d
                for i,(x,z) in slots.items():
                    if i != c:
                        assert turn(t^x) == turn(t)^x
                        assert turn(t^(d*M.B(t,z))) == turn(t)^(d*M.B(turn(t),z))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Please run with assertions enabled")
    total = sum(verify(n) for n in range(1,7))
    for n in [4,6,8,10]:
        inequality(n)
    print('PASS',total,'tables and all inequality tests')
