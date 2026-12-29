"""Exhaust the positive origins and all possible spans of the marks plus p.
Direct finite closure under the common operations for each hidden pair.
"""
from collections import Counter, defaultdict
import json
from itertools import product

def audit(n):
    V = range(1 << n)
    def bil(x,y):
        return sum(((x >> i) & 1) * ((y >> (i ^ 1)) & 1) for i in range(n)) % 2
    B = [[bil(x,y) for y in V] for x in V]
    T = [[y ^ (x * B[x][y]) for y in V] for x in V]
    F = [[(x ^ y) * B[x][y] for y in V] for x in V]
    def extend(S,x):
        return S.union(y ^ x for y in S)
    spaces = {frozenset([0])}
    for x in V:
        spaces |= {extend(S,x) for S in spaces}
    cases = [(x,y) for x in V for y in V if B[x][y]]
    c = Counter(subspaces=len(spaces), positive_pairs=len(cases))
    for S in sorted(spaces,key=sorted):
        tests = {x:tuple(B[m][x] for m in sorted(S)) for x in V}
        K = {x for x in V if tests[x] == tests[0]}
        groups = defaultdict(set)
        for t,y in cases:
            groups[tests[t],tests[y]].add((t,y))
        for p,a in cases:
            if p not in S:
                continue
            c['contexts'] += 1
            group = groups[tests[p],tests[a]]
            identifies = all(t == p for t,y in group)
            assert identifies == all(B[a][k] for k in K if k)
            assert (identifies and (p,a^p) in group) == (K == {0,p})
            if not identifies:
                c['first_ambiguous'] += 1
                continue
            if len(group) == 1:
                assert K == {0}
                c['both_identified'] += 1
                continue
            c['two_partners'] += 1
            assert len(group) == 2
            ((t,y),) = group - {(p,a)}
            z = a ^ y
            assert K == {0,z} and z in S and B[a][y]
            assert T[z][a] == y and T[z][y] == a
            c['own_swap' if z == p else 'other_swap'] += 1
            # Fixed point of all pairs of evaluations of one common term.
            G = {(m,m) for m in S} | {(a,y)}
            while True:
                R = set(G)
                for u,v in G:
                    R.add((T[p][u],T[p][v]))
                    for w,r in G:
                        assert B[u][w] == B[v][r]
                        R.add((u^w,v^r))
                        R.add((T[u][w],T[v][r]))
                        R.add((F[u][w],F[v][r]))
                if R == G: break
                G = R
            outcomes = set()
            for (u,v),(w,r) in product(G,repeat=2):
                if (u,w) in group:
                    assert u == v == p and (v,r) in group
                    outcomes.add((w,r))
                    c['preserving_image_pairs'] += 1
            assert outcomes == {(a,y),(y,a)}
            c['image_pairs_checked'] += len(G)**2
    assert c['own_swap'] == len(cases)
    return dict(sorted(c.items()))

if __name__ == '__main__':
    if not __debug__: raise ValueError('Run without -O')
    print(json.dumps({n:audit(n) for n in (2,4)},indent=2))
