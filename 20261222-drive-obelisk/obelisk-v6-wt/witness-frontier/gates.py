#!/usr/bin/env python3
"""Faithful quotients under independent local gates, on actual records.

A record is 4*x+p with p=2*k+y. Faithfulness means that no two inputs
differing in exactly one slot are identified. Insertion includes every
choice of spectator position. Cancellation requires the original
relation when the spectator on the two inputs is the same.
"""
from itertools import combinations, permutations, product

S = tuple(range(8))


def turn(r, u):
    return (r & 4) | ((r + u) % 4)


def phase(u):
    return tuple(turn(r, u) for r in S)


X = tuple(r ^ 4 for r in S)
Z = tuple(r ^ (2 * (r >> 2)) for r in S)
I = phase(1)
C = tuple((r & 4) | (-r % 4) for r in S)
Y = tuple(r ^ 1 for r in S)
Zy = tuple(r ^ (2 * (r & 1)) for r in S)
GENERATORS = ((X, Z, I), (X, Z, I, C), (X, Y, Z, Zy))


def group(gens):
    seen, queue = {S}, [S]
    for p in queue:
        for g in gens:
            q = tuple(g[p[r]] for r in S)
            if q not in seen:
                seen.add(q)
                queue.append(q)
    assert {g[0] for g in seen} == set(S)
    return seen


def commutes(p, g):
    return all(p[g[r]] == g[p[r]] for r in S)


def fixed_points(G):
    return tuple(r for r in S if all(g[r] == r for g in G if g[0] == 0))


def pair_relations(G, fixed):
    # The block through (0,0) is stable under the two point stabilizers.
    # Moving only one coordinate violates faithfulness unless it stays
    # fixed. Hence this block is a partial matching on the fixed points.
    # No subgroup or displacement law is assumed in this search.
    for k in range(len(fixed)):
        for left in combinations(fixed[1:], k):
            for right in permutations(fixed[1:], k):
                H = frozenset([(0, 0)] + list(zip(left, right)))
                blocks = {frozenset((f[x], g[y]) for x, y in H)
                          for f, g in product(G, repeat=2)}
                # Transitivity gives coverage. This equality gives disjointness.
                if len(blocks) * len(H) != 64:
                    continue
                assert set().union(*blocks) == set(product(S, repeat=2))
                for block in blocks:
                    for x, y in block:
                        assert block == {(turn(x, i), turn(y, j)) for i, j in H}
                yield H


def add(x, y):
    return tuple((a + b) % 4 for a, b in zip(x, y))


def extend(H, x):
    coset, result = H, set(H)
    while True:
        coset = {add(y, x) for y in coset}
        if coset <= result:
            return frozenset(result)
        result.update(coset)


def faithful(H):
    return all(sum(t != 0 for t in h) != 1 for h in H)


def triples(fixed):
    # The same point-stabilizer argument puts every triple block through
    # zero inside fixed^3. The commuting phase shifts realizing all those
    # points belong to G. Translating a block to any member preserves it,
    # so these blocks are exactly the faithful subgroups of fixed^3.
    zero = frozenset([(0, 0, 0)])
    seen, queue = {zero}, [zero]
    for H in queue:
        for h in product(fixed, repeat=3):
            if h in H:
                continue
            K = extend(H, h)
            if K not in seen and faithful(K):
                queue.append(K)
                seen.add(K)
    return seen


def restrict(H, i):
    return frozenset(h[:i] + h[i+1:] for h in H if h[i] == 0)


def symmetric(H):
    return all(set(permutations(h)) <= H for h in H)


def insert(H):
    # Least equivalence relation containing the input on all subtuples.
    n = len(next(iter(H))) + 1
    K = frozenset([(0,) * n])
    for h in H:
        for i in range(n):
            x = h[:i] + (0,) + h[i:]
            if x not in K:
                K = extend(K, x)
    return K


def cancels(H, K):
    return all(restrict(K, i) == H for i in range(len(next(iter(K)))))


def check(index, gens):
    G = group(gens)
    fixed = fixed_points(G)
    centralizer = {p for p in permutations(S) if all(commutes(p, g) for g in gens)}
    assert fixed == ((0, 1, 2, 3) if index == 0 else (0, 2))
    assert centralizer == {phase(u) for u in fixed} <= G
    pairs = set(pair_relations(G, fixed))
    expected = {'identity': frozenset([(0, 0)]),
                'sign': frozenset([(0, 0), (2, 2)])}
    if index == 0:
        expected['phase'] = frozenset((i, -i % 4) for i in range(4))
        expected['opposite'] = frozenset((i, i) for i in range(4))
    assert pairs == set(expected.values())
    all_three = triples(fixed)
    print(f"G{index}: order {len(G)}, centralizer shifts {fixed}, "
          f"faithful pair relations {len(pairs)}, faithful triple relations {len(all_three)}")
    coherent = []
    for name, H in expected.items():
        assert symmetric(H)
        minimal = insert(H)
        extensions = {K for K in all_three if symmetric(K) and cancels(H, K)}
        assert all(minimal <= K for K in extensions)
        assert bool(extensions) == (faithful(minimal) and cancels(H, minimal))
        # Triple-only diagonal relations may pass one cancellation test.
        # Any fourth level must contain the least four-slot extension.
        stable = {K for K in extensions if cancels(K, insert(K))}
        if name == 'opposite':
            assert not extensions and (2, 0, 0) in minimal
        else:
            assert stable == {minimal}
            coherent.append(name)
        print(f"  {name}: pair classes {64 // len(H)}, least triple classes "
              f"{512 // len(minimal)}, symmetric cancelling extensions "
              f"{len(extensions)}, surviving one more insertion {len(stable)}")
    assert len(coherent) == (3 if index == 0 else 2)
    return G


def descent():
    # For a graph of a cyclic identification, keeping the other slot
    # unchanged forces the local map to commute with the generator. The
    # image of one representative per free cycle determines any such map.
    for label, u, cycles, expected in [('sign', 2, 4, 384), ('phase', 1, 2, 32)]:
        allowed = {p for p in permutations(S) if commutes(p, phase(u))}
        assert len(allowed) == expected
        reps = (0, 1, 4, 5) if u == 2 else (0, 4)
        maps = 0
        for values in product(S, repeat=cycles):
            f = {turn(r, j): turn(v, j) for r, v in zip(reps, values)
                 for j in range(0, 4, u)}
            assert len(f) == 8 and commutes(f, phase(u))
            maps += 1
        assert maps == 8 ** cycles
        print(f"{label} quotient: {maps} descending one-slot maps, "
              f"{len(allowed)} permutations")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    g0, g1, g2 = [check(i, gens) for i, gens in enumerate(GENERATORS)]
    assert C == Zy and g0 < g1 == g2 and (len(g0), len(g1)) == (16, 32)
    descent()
    print("PASS local-gate quotients and spectator cancellation")
