#!/usr/bin/env python3
"""Shared scalar test on every rank-four marking and a rank-six dual basis."""
from collections import Counter
from itertools import permutations, product


def B(u, v):
    # Swap adjacent bits before taking the dot product, up to six bits.
    return bin((((u & 42) >> 1) | ((u & 21) << 1)) & v).count("1") % 2


def extend(space, v):
    return space | frozenset(t ^ v for t in space)


def perp(V, space):
    return {t for t in V if all(not B(t, s) for s in space)}


def root(f, F, d):
    return set(f.values()) == set(F) and all(f[f[t]] == t ^ d for t in F)


def commutes(f, a, b, d):
    def Z(t):
        return t ^ (B(t, b) * d)
    return all(f[t ^ a] == f[t] ^ a and f[Z(t)] == Z(f[t]) for t in f)


def rank_four():
    V, d = range(16), 8
    F = tuple(t for t in V if B(t, d))
    P = perp(V, [d])
    pairs = [(a, b) for a, b in product(P, repeat=2) if B(a, b)]
    roots = []
    for images in permutations(F):
        f = dict(zip(F, images))
        if root(f, F, d):
            roots.append(f)
    assert (len(F), len(pairs), len(roots)) == (8, 24, 12)

    # Each subset either skips or includes the next pair. Merge only
    # identical spans AND identical surviving permutation sets.
    D = frozenset([0, d])
    states = Counter({(D, D, frozenset(range(len(roots)))): 1})
    for a, b in pairs:
        keep = frozenset(i for i, f in enumerate(roots) if commutes(f, a, b, d))
        assert len(keep) == 2
        more = states.copy()
        for (A, C, candidates), count in states.items():
            more[extend(A, a), extend(C, b), candidates & keep] += count
        states = more
    totals = Counter()
    for (A, C, candidates), count in states.items():
        assert bool(candidates) == (not perp(V, C) <= A)
        totals[len(candidates)] += count
    assert sum(totals.values()) == 2 ** len(pairs)
    print(f"Rank 4: {len(roots)} roots, {len(pairs)} marked pairs, "
          f"{sum(totals.values()):,} subsets, {len(states)} distinct records")
    for size in sorted(totals):
        print(f"  Subsets with {size} common roots: {totals[size]:,}")


def rank_six():
    V, d = range(64), 32
    F = tuple(t for t in V if B(t, d))
    pairs = [(8, 4), (4, 8), (2, 1), (1, 2)]
    assert all(B(a, b) == (i == j) for i, (a, _) in enumerate(pairs)
               for j, (_, b) in enumerate(pairs))
    A = C = frozenset([0, d])
    for n, (a, b) in enumerate(pairs, 1):
        A, C = extend(A, a), extend(C, b)
        outside = perp(V, C) - A
        assert bool(outside) == (n < 4)
        if outside:
            u, v = pairs[n]  # Next unused dual pair.
            assert u in outside and v in perp(V, A)
            f = {t: t ^ u ^ (B(t, v) * d) for t in F}
            assert root(f, F, d)
            assert all(commutes(f, x, z, d) for x, z in pairs[:n])
            print(f"Rank 6, n={n}: common root tested on all {len(F)} witnesses")
        else:
            # Every root commutes with J. Along with the four X gates
            # these translations reach all witnesses. Fixing f(t0)=y
            # forces f(t)=y+t0+t, so this list exhausts the candidates.
            assert A == perp(V, [d]) and {F[0] ^ a for a in A} == set(F)
            assert all(not root({t: y ^ F[0] ^ t for t in F}, F, d) for y in F)
            print(f"Rank 6, n={n}: all {len(F)} possible initial images ruled out")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    rank_four()
    rank_six()
    print("PASS shared scalar criterion")
