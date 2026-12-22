#!/usr/bin/env python3
"""Identify an involution by its order-agreement tests on eight records.

S is the identity permutation. Each record in gates.py is 4*x+2*k+y
and corresponds to the original witness k1xy. Products act right to left.
"""
from collections import Counter
from itertools import permutations, product

from gates import GENERATORS, I, S, X, Z, commutes, group, phase


def mul(f, g):
    return tuple(f[i] for i in g)


def signed_orders(f, g, j):
    return mul(f, g) in (mul(g, f), mul(j, mul(g, f)))


def closure(gens):
    seen, queue = {S}, [S]
    for h in queue:
        for g in gens:
            p = mul(g, h)
            if p not in seen:
                seen.add(p)
                queue.append(p)
    return frozenset(seen)


def intermediate_groups(x, z, W):
    base = closure([x, z])
    assert len(base) == 8 and base <= W
    seen, queue = {base}, [base]
    for H in queue:
        for g in W - H:
            # Each extra coset doubles H: W contains the central j
            # and all squares and commutators have values in {S,j}.
            K = H | frozenset(mul(g, h) for h in H)
            if K not in seen:
                assert all(mul(f, h) in K for f, h in product(K, repeat=2))
                queue.append(K)
                seen.add(K)
    return seen


def match(y, r, H):
    return mul(y, y) == S and all(commutes(y, h) == commutes(r, h) for h in H)


def select(x, z, candidates):
    r = mul(x, z)
    j = mul(r, r)
    W = {g for g in candidates if signed_orders(g, x, j) and signed_orders(g, z, j)}
    assert all(mul(g, g) in (S, j) for g in W)
    assert all(signed_orders(g, h, j) for g, h in product(W, repeat=2))
    groups = intermediate_groups(x, z, W)
    selected = {}
    for H in groups:
        turns = {g for g in H if mul(g, g) == j and all(commutes(g, h) for h in H)}
        solutions = {y for y in H if match(y, r, H)}
        assert solutions == {mul(g, r) for g in turns}
        assert turns == {mul(y, r) for y in solutions}
        if solutions:
            assert len(H) == 16 and len(solutions) == 2
            assert all(closure([x, z, y]) == H for y in solutions)
            selected[H] = solutions
    return W, groups, selected


def B(t, s):
    x, y, k = t >> 2, t & 1, (t >> 1) & 1
    a, b, c = s >> 2, s & 1, (s >> 1) & 1
    return k ^ c ^ (x & b) ^ (y & a)


def isometry(g):
    return all(B(g[t], g[s]) == B(t, s) for t, s in product(S, repeat=2))


def marked():
    r, j = mul(X, Z), phase(2)
    assert mul(r, r) == j
    W, groups, selected = select(X, Z, permutations(S))
    assert W == group(GENERATORS[2]) and len(W) == 32
    assert Counter(map(len, groups)) == {8: 1, 16: 3, 32: 1}
    (H, solutions), = selected.items()
    assert H == group(GENERATORS[0])
    assert solutions == {mul(I, r), mul(j, mul(I, r))}
    assert all(isometry(y) for y in solutions)
    assert not any(isometry(g) for g in (X, Z, I, r))
    assert not any(match(y, r, W) for y in W)
    # Even allowing y outside W does not restore the full profile.
    outside = [y for y in permutations(S) if match(y, r, W)]
    assert not outside
    print("Marked X,Z: 40320 permutations -> 32 signed gates -> 5 intermediate groups")
    print("  Unique selected group <X,Z,I> of order 16, two isometric involutions")
    print("  No matching involution for the full group, even in S8")


def arbitrary():
    # R^2 fixed-point-free and involutive forces precisely two four-cycles.
    # Take the existing R as normal form. Every factorization is obtained
    # by an involution x reversing R and z=xR, since then z^2=identity.
    r = mul(X, Z)
    j = mul(r, r)
    assert all(r[r[i]] != i and r[r[r[r[i]]]] == i for i in S)
    inverse = mul(r, j)
    # A gate commuting up to j with x,z necessarily commutes with (xz)^2.
    pool = [g for g in permutations(S) if commutes(g, j)]
    assert len(pool) == 384
    counts = Counter()
    for x in permutations(S):
        if mul(x, x) != S or mul(x, r) != mul(inverse, x):
            continue
        z = mul(x, r)
        assert mul(z, z) == S and mul(x, z) == r
        W, groups, selected = select(x, z, pool)
        fixed = tuple(sum(f[i] == i for i in S) for f in (x, z))
        counts[fixed, len(W), len(groups), len(selected)] += 1
    print("All involution factorizations of a fixed R with two four-cycles:")
    for (fixed, order, groups, choices), count in sorted(counts.items()):
        print(f"  fixed points {fixed}: {count} pairs, {order} gates, "
              f"{groups} groups, {choices} selected")
    assert counts == {((4, 0), 32, 5, 1): 4, ((0, 4), 32, 5, 1): 4,
                      ((0, 0), 32, 5, 1): 4, ((2, 2), 16, 2, 0): 8}


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    marked()
    arbitrary()
    print("PASS order-agreement selection")
