"""Finite action checks on extra markings. Run python3 -IB witness.py."""
from collections import Counter
from itertools import combinations
from math import comb


def parity(v):
    return v.bit_count() & 1


def orbits(states, generators):
    todo = set(states)
    out = []
    while todo:
        seed = todo.pop()
        orbit = [seed]
        for x in orbit:
            for gen in generators:
                y = gen(x)
                if y in todo:
                    todo.remove(y)
                    orbit.append(y)
        out.append(orbit)
    return out


def singleton_counts(states, groups):
    return [sum(len(o) == 1 for o in orbits(states, gs)) for gs in groups]


def pair_geometry(m):
    # Normalize each odd colouring to zero at site 0.
    full = (1 << m) - 1
    labels = [x for x in range(0, full, 2) if parity(x)]

    def swap(i, j):
        p = (1 << i) | (1 << j)

        def act(x):
            if parity(x & p):
                x ^= p
            return x ^ full if x & 1 else x
        return act

    def adjacent(first):
        return [swap(i, i+1) for i in range(first, m-1)]

    # Anchors 01,02. Adjacent swaps generate each indicated symmetric group.
    ordered = adjacent(3)
    actions = [adjacent(0), [swap(0, 1)] + adjacent(2), ordered,
               [swap(1, 2)] + ordered, [swap(0, 1), swap(1, 2)] + ordered]
    counts = singleton_counts(labels, actions)
    assert counts == [0, 0, 4, 2, 1]
    obs = orbits(labels, ordered)
    assert len(obs) == 2*(m-2)
    for orbit in obs:
        values = {(x >> 1 & 3, (x >> 3).bit_count()) for x in orbit}
        assert len(values) == 1
        ab, k = values.pop()
        assert (k + ab.bit_count()) % 2 and len(orbit) == comb(m-3, k)
    fixed = [o[0] for o in obs if len(o) == 1]
    assert sorted(x >> 1 & 3 for x in fixed) == list(range(4))
    print("pairs", m, len(labels), *counts, len(obs), min(map(len, obs)))


def full_geometry(d):
    # Consecutive even, odd coordinates make a symplectic pair.
    unit = [1 << i for i in range(d)]
    even = sum(unit[::2])
    words = range(1 << d)
    dual = [((x & even) << 1) | ((x >> 1) & even) for x in words]
    pure = [parity(x & (x >> 1) & even) for x in words]
    # The label on nonzero vectors is one plus the refinement.
    q = [bytes(pure[x] ^ parity(linear & x) for x in words) for linear in words]

    def turn(t):
        # Read the pulled-back quadratic on the original coordinate basis.
        columns = [e ^ t if dual[t] & e else e for e in unit]
        return lambda l: sum(q[l][x] << i for i, x in enumerate(columns))

    def pointwise(k):
        return [turn(t) for t in words if t and not dual[t] & ((1 << k)-1)]

    # Anchors e0,e1. Turning by their sum swaps them. Include e0 for S3.
    ordered = pointwise(2)
    actions = [pointwise(0), pointwise(1), ordered,
               [turn(3)] + ordered, [turn(3), turn(1)] + ordered]
    counts = singleton_counts(words, actions)
    assert counts == ([0, 0, 4, 2, 1] if d == 4 else [0]*5)
    obs = orbits(words, ordered)
    s = 1 << (d//2 - 2)
    assert Counter(map(len, obs)) == {s*(2*s-1): 4, s*(2*s+1): 4}
    assert len({(o[0] & 3, sum(q[o[0]])) for o in obs}) == 8
    for orbit in obs:
        assert len({(x & 3, sum(q[x])) for x in orbit}) == 1
    # Prefixes of the coordinate basis, including codimension one and zero.
    for k in range(d+1):
        fixed = [o[0] for o in orbits(words, pointwise(k)) if len(o) == 1]
        assert len(fixed) == (1 << k if d-k <= 2 else 0)
    # Isotropic complement of dimension two. Force every vector orthogonal
    # to e0 and e2 fixed pointwise. Its stabilizer contains these turns.
    assert singleton_counts(words, [[turn(1), turn(4), turn(5)]]) == [0]
    print("full", d, len(words), *counts, len(obs), min(map(len, obs)))


if __name__ == "__main__":
    print("kind sites_or_rank markings none one ordered unordered triangle ordered_orbits smallest")
    for m in range(6, 17, 2):
        pair_geometry(m)
    for d in (4, 6, 8):
        full_geometry(d)
    print("PASS")
