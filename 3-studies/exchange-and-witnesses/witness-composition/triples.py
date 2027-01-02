#!/usr/bin/env python3
"""Enumerate scalar pairs and unordered dual bases in the rank-six quotient.

The ambient rank is six. Removing the two directions associated with d
leaves E of dimension four. Each pair (a,b) keeps its translation and
control roles. Only the order among the three pairs is forgotten.
"""
from collections import Counter
from itertools import combinations, product
from math import factorial


E = range(16)


def B(x, y):
    """Alternating form for successive coordinate pairs, in any even rank."""
    value = 0
    while x and y:
        value ^= ((x >> 1) & y & 1) ^ (x & (y >> 1) & 1)
        x >>= 2
        y >>= 2
    return value


def span(directions):
    result = {0}
    for x in directions:
        result.update([t ^ x for t in result])
    return result


def perp(*directions):
    return {x for x in E if all(not B(x, y) for y in directions)}


def symplectic_maps():
    # Every table symmetry fixes zero and preserves addition by separation.
    # Thus its four basis images determine the whole permutation.
    maps = set()
    for u, v in product(E, repeat=2):
        if not B(u, v):
            continue
        C = perp(u, v)
        for w, z in product(C, repeat=2):
            if not B(w, z):
                continue
            g = tuple((u if x & 1 else 0) ^ (v if x & 2 else 0)
                      ^ (w if x & 4 else 0) ^ (z if x & 8 else 0) for x in E)
            assert set(g) == set(E)
            assert all(B(g[x], g[y]) == B(x, y) for x, y in product(E, repeat=2))
            maps.add(g)
    assert len(maps) == 720
    return maps


def dual_bases(U, V):
    """Enumerate bases and solve for duals without using the proposed triple."""
    result = set()
    for basis in combinations(sorted(U - {0}), 3):
        if span(basis) != U:
            continue
        dual = []
        for a in basis:
            b, = [x for x in V if all(B(y, x) == (a == y) for y in basis)]
            dual.append(b)
        assert span(dual) == V
        result.add(frozenset(zip(basis, dual)))
    return result


def image(g, basis):
    return frozenset((g[a], g[b]) for a, b in basis)


def orbit_sizes(family, maps):
    remaining = set(family)
    sizes = []
    while remaining:
        representative = next(iter(remaining))
        orbit = {image(g, representative) for g in maps}
        assert orbit <= remaining
        remaining -= orbit
        sizes.append(len(orbit))
    return sorted(sizes)


def triple(u, v):
    return frozenset((v ^ c, u ^ c) for c in perp(u, v) - {0})


def rank_six():
    maps = symplectic_maps()
    choices = {(u, v) for u, v in product(E, repeat=2) if B(u, v)}
    assert len(choices) == 120
    assert {(g[1], g[2]) for g in maps} == choices
    all_bases, distinguished = set(), set()
    patterns = Counter()
    for u, v in sorted(choices):
        stabilizer = {g for g in maps if g[u] == u and g[v] == v}
        assert len(stabilizer) == 6
        U, V = perp(v), perp(u)
        bases = dual_bases(U, V)
        assert len(bases) == 28
        all_bases.update(bases)
        candidate = triple(u, v)
        assert len(candidate) == 3
        assert all(B(a, y) == (a == x and b == y)
                   for (a, b), (x, y) in product(candidate, repeat=2))
        assert span(a for a, _ in candidate) == U
        assert span(b for _, b in candidate) == V
        fixed = {F for F in bases if all(image(g, F) == F for g in stabilizer)}
        assert fixed == {candidate}
        # This same orbit is detectable from the pairs alone.
        assert {F for F in bases if len({a ^ b for a, b in F}) == 1} == fixed
        (a, b), (x, y), (p, q) = candidate
        assert (a ^ x ^ p, b ^ y ^ q) == (v, u)
        distinguished.add(candidate)
        sizes = tuple(orbit_sizes(bases, stabilizer))
        assert sizes == (1, 3, 3, 3, 6, 6, 6)
        patterns[sizes] += 1
        # All permutations of the distinguished pairs occur. No labeling
        # of the three members is fixed even with u and v both marked.
        actions = {tuple((g[a], g[b]) for a, b in sorted(candidate)) for g in stabilizer}
        assert len(actions) == factorial(3)
        assert all(image(g, candidate) == triple(g[u], g[v]) for g in maps)

    assert len(all_bases) == 3360 and len(distinguished) == 120
    assert orbit_sizes(distinguished, maps) == [120]
    global_sizes = orbit_sizes(all_bases, maps)
    assert global_sizes == [120, 360, 360, 360, 720, 720, 720]
    assert 1 not in global_sizes
    print(f"Rank 6: {len(maps)} symmetries, {len(choices)} ordered scalar pairs")
    for sizes, count in patterns.items():
        print(f"  {count} stabilizers, each of order 6: 28 bases, orbits {sizes}")
    print("  Unique fixed unordered basis per pair; no fixed ordering")
    print(f"  {len(all_bases)} bases across all pairs, global orbits {global_sizes}")
    print("  The 120 fixed-basis assignments form one equivariant orbit")


def scale_check(k):
    """Check the orbit-size obstruction on projections for dim(C)=k.

    For fixed u,v, the stabilizer acts on C by all symplectic maps.
    Its orbits on nonzero U are {v}, nonzero C and v + nonzero C.
    Here we check the orbits via transvections fixing the marked pair.
    Any invariant dual basis must project to an invariant basis of U.
    """
    u, v = 1, 2
    C = set(range(0, 1 << (k + 2), 4))
    U = C | {v ^ c for c in C}
    remaining = U - {0}
    orbits = []
    while remaining:
        stack = [remaining.pop()]
        orbit = set(stack)
        while stack:
            x = stack.pop()
            for c in C:
                y = x ^ c if B(x, c) else x
                if y not in orbit:
                    remaining.remove(y)
                    orbit.add(y)
                    stack.append(y)
        orbits.append(orbit)
    sizes = sorted(map(len, orbits))
    assert sizes == ([1] if not k else [1, (1 << k) - 1, (1 << k) - 1])
    count = 0
    for flags in product([False, True], repeat=len(orbits)):
        subset = set().union(*(O for O, include in zip(orbits, flags) if include))
        if len(subset) == k + 1 and span(subset) == U:
            count += 1
    assert count == int(k in (0, 2))
    print(f"Ambient rank {k+4}: U basis size {k+1}, "
          f"nonzero orbits {sizes}, invariant bases {count}")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    rank_six()
    for k in (0, 2, 4, 6, 8):
        scale_check(k)
    print("PASS dual triples and stabilizer orbits")
