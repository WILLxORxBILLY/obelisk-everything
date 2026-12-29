"""Small extreme points of the four-direction test polytope. Standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError('Enable assertions')
V = range(8)
N = range(1, 16)
Y = (0, 1, 3, 6, 7, 4, 5, 2)
E = list(combinations(V, 2))


def dot(x, y):
    return (x & y).bit_count() % 2


def linear(a, b, c, s):
    return dot(s, 2*a + 4*b) + 2*dot(s, a + 4*c) + 4*dot(s, b + 2*c)


def add(u, v):
    return (u[0] ^ v[0], u[1] ^ v[1])


def Q(st):
    return dot(*st)


def balanced(law):
    for a, b in product(V, repeat=2):
        if not dot(a, b):
            assert sum(w*(-1)**(dot(a, s) ^ dot(b, t))
                       for (s, t), w in law.items()) == 8*int(a == b == 0)


def wedge(x, y):
    def w(i, j):
        return (((x >> i) & (y >> j)) ^ ((x >> j) & (y >> i))) & 1
    return w(0, 1)+2*w(0, 2)+4*w(0, 3), w(2, 3)+2*w(1, 3)+4*w(1, 2)


# A rank-two difference vanishes on the three hyperplanes normal to these points.
lines = {}
for x, y in combinations(N, 2):
    k = wedge(x, y)
    points = frozenset([x, y, x ^ y])
    assert lines.setdefault(k, points) == points
assert set(lines) == {k for k in product(V, repeat=2) if k != (0, 0) and not Q(k)}

# Normalize the distinguished isolated line by a change of the four probe coordinates.
first = (1, 0)
other = [k for k in lines if not lines[k] & lines[first]]
assert len(other) == 16


def retained(L):
    counts = Counter(i for k in L for i in lines[k])
    # Each point must be covered. If any line has a point to itself, its weight
    # fills the entire requirement, so all three of its points are exclusive.
    return len(counts) == 15 and all(len({counts[i] == 1 for i in lines[k]}) == 1
                                     for k in L)


def rank(rows):
    basis = {}
    for row in rows:
        w = list(map(Fraction, row))
        for i in range(len(w)):
            x = w[i]
            if not x:
                continue
            if i not in basis:
                basis[i] = [z/x for z in w]
                break
            w = [a-x*b for a, b in zip(w, basis[i])]
    return len(basis)


G = [{(s, Y[s] ^ linear(a, b, c, s)) for s in V} for a, b, c in product(range(2), repeat=3)]
for g in G:
    balanced(dict.fromkeys(g, 1))
edge = {}
for i, j in E:
    k, = (G[i] & G[j]) - {(0, 0)}
    edge[i, j] = k
assert set(edge.values()) == {k for k in product(V, repeat=2) if Q(k)}

# For every spread that occurs, select a graph lifting it. Its remaining three
# points are the three rank-four edges of one triangle in the eight-vertex model.
lifts = {}
for g in G:
    for t in range(1, 8):
        translated = {add(k, (0, t)) for k in g}
        balanced(dict.fromkeys(translated, 1))
        S = frozenset(k for k in translated if not Q(k))
        if len(S) != 5 or {i for k in S for i in lines[k]} != set(N):
            continue
        edges = {e for e in E if edge[e] in translated}
        triangle = {i for e in edges for i in e}
        assert len(triangle) == len(edges) == 3
        lifts.setdefault(S, triangle)


def check(L):
    k = len(L)
    spreads = [frozenset(S) for S in combinations(L, 5)
               if len({i for u in S for i in lines[u]}) == 15]
    assert len(spreads) == (1 if k == 5 else 2)
    assert set().union(*spreads) == set(L)
    m = rank([[int(i in lines[u]) for u in L] for i in N])
    assert k-m == len(spreads)-1
    triangles = [lifts[S] for S in spreads]
    if k == 5:
        T, = triangles
        # The only possible extreme ray here, from the written triangle argument.
        law = dict.fromkeys([(0, 0), *L], Fraction(1, 2))
        for i, j in E:
            if i not in T and j not in T:
                law[edge[i, j]] = Fraction(1, 2)
        assert len(law) == 16
        balanced(law)
        assert all(add(a, b) in law for a, b in product(law, repeat=2))
        annihilator = [(a, b) for a, b in product(V, repeat=2)
                       if all(dot(a, s) == dot(b, t) for s, t in law)]
        assert len(annihilator) == 4 and sum(map(Q, annihilator)) == 3
    common = len(set.intersection(*triangles))
    assert common == {5: 3, 8: 0, 9: 2}[k]
    return len(spreads), m, common


if __name__ == '__main__':
    print('Rank-two lines', len(lines), 'lines disjoint from the first', len(other))
    print('k, subsets, retained, types (spread count, incidence rank, common triangle vertices)')
    for k in range(5, 10):
        types = Counter()
        for rest in combinations(other, k-1):
            L = (first,) + rest
            if retained(L):
                types[check(L)] += 1
        assert sum(types.values()) == {5: 8, 6: 0, 7: 0, 8: 16, 9: 12}[k]
        print(k, comb(16, k-1), sum(types.values()), sorted(types.items()))
