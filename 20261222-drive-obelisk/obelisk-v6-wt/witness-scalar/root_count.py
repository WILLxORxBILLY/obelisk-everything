#!/usr/bin/env python3
"""Check the counting formula by generating actual four-cycles on rank six."""
from collections import Counter
from itertools import permutations, product
from math import factorial
from common_check import B, extend, perp, root, commutes


def count(V, d, A, C):
    D = perp(V, C)
    h = len(A & D)
    s = len(D) // h
    m = len(perp(V, [d])) // len(A)
    if s == 1:
        return 0
    matchings = factorial(s) // (2 ** (s // 2) * factorial(s // 2))
    return (matchings * h ** (s // 2)) ** (m // s)


def rank_four():
    V, d = range(16), 8
    F = tuple(t for t in V if B(t, d))
    P = perp(V, [d])
    roots = [f for images in permutations(F)
             if root(f := dict(zip(F, images)), F, d)]
    D = frozenset([0, d])
    states = Counter({(D, D, frozenset(range(len(roots)))): 1})
    for a, b in product(P, repeat=2):
        if not B(a, b):
            continue
        keep = frozenset(i for i, f in enumerate(roots) if commutes(f, a, b, d))
        more = states.copy()
        for (A, C, candidates), multiplicity in states.items():
            more[extend(A, a), extend(C, b), candidates & keep] += multiplicity
        states = more
    for (A, C, candidates) in states:
        assert len(candidates) == count(V, d, A, C)
    assert sum(states.values()) == 2 ** 24
    print('Rank 4: counts match all 14 records')


def rank_six():
    V, d = range(64), 32
    F = tuple(t for t in V if B(t, d))
    pairs = [(8, 4), (4, 8), (2, 1), (1, 2)]
    A = C = frozenset([0, d])
    for n, (a, b) in enumerate(pairs, 1):
        A, C = extend(A, a), extend(C, b)
        # x=0, k=0 representatives of the residual labels.
        reps = [t for t in F if t < d and all(not B(t, j) for _, j in pairs[:n])]
        labels = {t ^ u: (t, u) for t in reps for u in A}
        assert set(labels) == set(F) and len(F) == len(reps) * len(A)
        total = 0
        for images in permutations(reps):
            p = dict(zip(reps, images))
            if any(p[t] == t or p[p[t]] != t for t in reps):
                continue
            # Each swap has two choices of which direction changes sign.
            for choices in product([0, d], repeat=len(reps)//2):
                flips = dict(zip([t for t in reps if t < p[t]], choices))
                flips.update({p[t]: k ^ d for t, k in flips.items()})
                f = {z: p[t] ^ u ^ flips[t] for z, (t, u) in labels.items()}
                assert root(f, F, d)
                assert all(commutes(f, x, z, d) for x, z in pairs[:n])
                total += 1
        assert total == count(V, d, A, C) == [1680, 12, 2, 0][n-1]
        print(f'Rank 6, n={n}: {total} distinct common permutation roots')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    rank_four()
    rank_six()
    print('PASS common-root counts')
