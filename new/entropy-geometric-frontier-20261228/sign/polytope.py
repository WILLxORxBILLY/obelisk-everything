"""Exact proof of the local lower bound. Integer arithmetic throughout."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd, prod
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")
D = range(4)


def sign(d, y):
    return (-1) ** (d & y).bit_count()


def dot(a, b):
    return sum(i*j for i, j in zip(a, b, strict=True))


def initial():
    # Homogeneous representatives of the p=q and q=0 endpoints.
    for n in (2, 4):
        for choices in product(D, repeat=n):
            yield tuple(int(i < n and choices[i] == y) for i in D for y in D)


def cuts():
    # Rows P0, P1, Q0, Q1. Both bounds multiplied by two.
    for d in (1, 2, 3):
        for a, b in product((-1, 1), repeat=2):
            for offsets, mult in [((0, 0, 1, 1), (a, a, b, -b)),
                                  ((1, 1, 0, 0), (a, -a, b, b))]:
                yield tuple(offsets[i]+mult[i]*sign(d, y) for i in D for y in D)


def vertices(reverse=False, trace=False):
    # An entry is a ray scaled to primitive nonnegative integer coordinates.
    # Its mask lists all tight inequalities, including the initial ones.
    V = list(initial())
    planes = [tuple(int(i == j) for i in range(16)) for j in range(16)]
    planes.append((1,)*8 + (-1,)*8)
    def mask(v):
        return sum(1 << i for i, c in enumerate(planes) if dot(v, c) == 0)
    masks = [mask(v) for v in V]
    history = [len(V)]
    for c in list(cuts())[::(-1 if reverse else 1)]:
        values = [dot(v, c) for v in V]
        inside = [i for i, f in enumerate(values) if f > 0]
        outside = [i for i, f in enumerate(values) if f < 0]
        # For each constraint, a bit set of all vertices saturating it.
        tight = [sum(1 << i for i, m in enumerate(masks) if m >> j & 1)
                 for j in range(len(planes))]
        bit = 1 << len(planes)
        W = [(v, m | (bit if f == 0 else 0))
             for v, m, f in zip(V, masks, values, strict=True) if f >= 0]
        for i, j in product(inside, outside):
            common = masks[i] & masks[j]
            # A 13-dimensional polytope needs at least 12 tight planes
            # on any edge. Omit this acceleration on the reverse replay.
            if not reverse and common.bit_count() < 12:
                continue
            shared = (1 << len(V))-1
            bits = common
            while bits:
                lo = bits & -bits
                shared &= tight[lo.bit_length()-1]
                bits -= lo
            if shared != (1 << i) | (1 << j):
                continue
            x = [values[i]*b-values[j]*a for a, b in zip(V[i], V[j])]
            scale = gcd(*x)
            W.append((tuple(u//scale for u in x), common | bit))
        planes.append(c)
        V, masks = zip(*W)
        assert len(set(V)) == len(V)
        history.append(len(V))
    if trace:
        print("Cut counts", *history)
    out = []
    for v, m in zip(V, masks):
        assert m == mask(v) and all(dot(v, c) >= 0 for c in planes)
        assert sum(v[:4]) == sum(v[4:8]) and sum(v[8:12]) == sum(v[12:])
        assert 24 % sum(v) == 0
        out.append(tuple(x*(24//sum(v)) for x in v))
    return sorted(out)


def level(v):
    # b = 6 beta. Each four-row block has total mass 24.
    return sum(v[:4])-6


def spectra(b):
    # B is the branch joining the two ends. A changes formula at b=3.
    c = min(b, 6-b)
    return {"B": (6, 6, b, b, 6-b, 6-b),
            "A": (6+c, 6-2*c, c, c, c, 6-c, 6-c)}


def exceptional(v):
    return level(v) == 3 and max(v) == 9


def power(v):
    return prod(x**x for x in v if x)


def signature(v, w):
    return tuple(sorted((a, b) for a, b in zip(v, w, strict=True) if a+b))


def hinge(S, n, d):
    return sum(max(0, d*a-n*b) for a, b in S)


def check_pair(v, w):
    # Endpoints use the same labels. Sorting is only of PAIRS of masses.
    l, h = level(v), level(w)
    assert l < h
    branch = "A" if exceptional(v) or exceptional(w) else "B"
    assert branch == "B" or h == 3 or l == 3
    a, b = spectra(l)[branch], spectra(h)[branch]
    assert power(v) <= power(a) and power(w) <= power(b)
    S, T = signature(v, w), signature(a, b)
    strict = False
    for n, d in set(S+T):
        if d:
            diff = hinge(S, n, d)-hinge(T, n, d)
            assert diff >= 0
            strict |= diff > 0
    assert strict or S == T
    return None if strict else branch


def certify(V, trace=False):
    types = Counter((level(v), tuple(sorted(x for x in v if x))) for v in V)
    assert Counter(map(level, V)) == {0: 64, 2: 192, 3: 128, 6: 6}
    for b, t in types:
        assert sum(t) == 24
        assert power(t) <= max(map(power, spectra(b).values()))
        if trace:
            print("Vertex", b, t, types[b, t])
    # Any single-level convex combination is a mixture of individual
    # vertices at the level and interpolations of pairs bracketing it.
    cache = {}
    winners = defaultdict(list)
    pairs = 0
    for v, w in combinations(sorted(V, key=level), 2):
        l, h = level(v), level(w)
        if l == h:
            continue
        pairs += 1
        key = (l, h, signature(v, w))
        if key not in cache:
            cache[key] = check_pair(v, w)
        if cache[key]:
            winners[cache[key], l, h].append((v, w))
    assert pairs == 47360 and len(cache) == 110
    sizes = {k: len(w) for k, w in winners.items()}
    assert sizes == {("A", 0, 3): 224, ("A", 3, 6): 96, ("B", 0, 6): 96}
    if trace:
        print("Different-level pairs", pairs, "paired spectra", len(cache))
        print("All hinge and endpoint inequalities verified")
        print("Exact equality families", sizes)
    return winners


if __name__ == "__main__":
    print("Python", sys.version.split()[0])
    V = vertices(trace=True)
    assert vertices(reverse=True, trace=True) == V
    print("Same primitive vertices after reverse cuts", len(V))
    certify(V, trace=True)
