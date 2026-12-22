#!/usr/bin/env python3
"""Exact signed matrix constraints on the odd witness basis.

Uses only the binary comparison and span operations from common_check.
Each surviving connected component of matrix entries contributes one
real parameter. There is no enumeration of roots or floating-point rank.
"""
from collections import Counter
from itertools import product

from common_check import B, extend, perp


def dimensions(V, d, A, C, alternate=False):
    """Solve M = G M G^T for all marked signed permutations G.

    With basis e_t - e_(t+d), the other member of the pair negates the
    basis vector. Including both d and zero among the generators is
    harmless. The spans of the marked directions generate the same
    commuting constraints as the original marked directions.
    """
    reps = [t for t in V if B(t, d) and t < (t ^ d)]
    if alternate:
        reps = [t ^ d if i % 3 == 0 else t for i, t in enumerate(reps)]
    n = len(reps)
    index = {t ^ (flip * d): (i, 1 - 2 * flip)
             for i, t in enumerate(reps) for flip in (0, 1)}
    assert len(index) == 2 * n == len(V) // 2
    graph = [[] for _ in range(n * n)]

    def constrain(i, j, sign):
        # Entry i must equal sign times entry j.
        graph[i].append((j, sign))
        graph[j].append((i, sign))

    def commute(images):
        action = [index[s] for s in images]
        assert sorted(i for i, _ in action) == list(range(n))
        for i, (u, su) in enumerate(action):
            for j, (v, sv) in enumerate(action):
                constrain(i * n + j, u * n + v, su * sv)

    for a in A:
        commute(t ^ a for t in reps)
    for b in C:
        commute(t ^ (B(t, b) * d) for t in reps)

    def dimension():
        signs = [0] * len(graph)
        count = 0
        for start in range(len(graph)):
            if signs[start]:
                continue
            stack = [start]
            signs[start] = 1
            consistent = True
            while stack:
                i = stack.pop()
                for j, sign in graph[i]:
                    expected = signs[i] * sign
                    if signs[j] == 0:
                        signs[j] = expected
                        stack.append(j)
                    elif signs[j] != expected:
                        consistent = False  # A negative loop forces zero.
            count += consistent
        return count

    full = dimension()
    for i in range(n):
        for j in range(i, n):
            constrain(i * n + j, j * n + i, -1)
    return full, dimension()


def check(V, d, A, C):
    full, skew = dimensions(V, d, A, C)
    assert dimensions(V, d, A, C, alternate=True) == (full, skew)
    silent = perp(V, C)
    outside = silent - A
    assert (skew > 0) == bool(outside)
    # Independent comparison with the displacement and orbit counts.
    orbits = len(perp(V, [d])) // len(A)
    assert 2 * full == orbits * len(silent)
    assert 4 * skew == orbits * len(outside)
    return full, skew


def rank_four():
    V, d = range(16), 8
    H = perp(V, [d])
    pairs = [(a, b) for a, b in product(H, repeat=2) if B(a, b)]
    D = frozenset([0, d])
    records = Counter({(D, D): 1})
    for a, b in pairs:
        new = records.copy()
        for (A, C), count in records.items():
            new[extend(A, a), extend(C, b)] += count
        records = new
    assert len(pairs) == 24 and len(records) == 14
    assert sum(records.values()) == 2 ** 24
    by_record, by_subset = Counter(), Counter()
    for (A, C), count in records.items():
        dims = check(V, d, A, C)
        by_record[dims] += 1
        by_subset[dims] += count
    for full, skew in sorted(by_record, reverse=True):
        print(f"Rank 4: full={full}, skew={skew}, "
              f"records={by_record[full, skew]}, subsets={by_subset[full, skew]:,}")


def rank_six():
    V, d = range(64), 32
    pairs = [(8, 4), (4, 8), (2, 1), (1, 2)]
    expected = [(64, 28), (16, 6), (4, 1), (1, 0)]
    assert all(B(a, b) == (i == j) for i, (a, _) in enumerate(pairs)
               for j, (_, b) in enumerate(pairs))
    A = C = frozenset([0, d])
    for n, (a, b) in enumerate(pairs, 1):
        A, C = extend(A, a), extend(C, b)
        full, skew = check(V, d, A, C)
        assert (full, skew) == expected[n - 1]
        print(f"Rank 6, n={n}: full={full}, skew={skew}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    rank_four()
    rank_six()
    print("PASS exact real commutant and skew dimensions in both signed bases")
