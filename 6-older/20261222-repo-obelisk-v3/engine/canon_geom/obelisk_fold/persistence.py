"""Candidate persistence adapters, not canonical field or measurement laws.

Finite diagrams are multisets of (birth, death) pairs. Diagonal points carry
no barcode information. Essential H0 births are retained separately, never
clipped to fit the cone. Integers/Fractions stay exact; floats stay numeric.
"""

from dataclasses import dataclass
from fractions import Fraction
from math import isfinite, inf
from numbers import Rational, Real


def _finite(value):
    if isinstance(value, bool) or not isinstance(value, Real) or not isfinite(value):
        raise ValueError("coordinates must be finite real numbers")
    return value


def _bars(points):
    result = []
    for birth, death in points:
        _finite(birth)
        _finite(death)
        if death < birth:
            raise ValueError("death must be at least birth")
        if death > birth:
            result.append((birth, death))
    return tuple(result)


def _half(value):
    return Fraction(value, 2) if isinstance(value, Rational) else value / 2


def cell_to_bar(r, h):
    """Fixed-meridian chart: (r,h) -> (birth,death)=(1-r,h)."""
    _finite(r)
    _finite(h)
    if not (0 <= h < 1 and 1 - h <= r <= 1):
        raise ValueError("expected an admissible Obelisk cell")
    return (1 - r, h)


def bar_to_cell(birth, death):
    """Inverse point chart; theta and any feature labels must be kept outside."""
    _finite(birth)
    _finite(death)
    if not 0 <= birth <= death < 1:
        raise ValueError("bar does not fit the bounded cell chart")
    return (1 - birth, death)


def contract_bars(points, factor):
    """Push finite bars through canonical apex contraction T_factor."""
    _finite(factor)
    if not 0 < factor <= 1:
        raise ValueError("contraction factor must be in (0,1]")
    return tuple((1 - factor + factor * b, 1 - factor + factor * d)
                 for b, d in _bars(points))


def bottleneck(left, right):
    """Exact candidate-cost matching for finite bars, using the L-infinity norm.

    Supports deletion to the diagonal with cost (death-birth)/2. Multiplicity
    is retained. This small-diagram implementation uses bipartite augmenting
    paths and binary search, not nearest-neighbor matching.
    """
    left, right = _bars(left), _bars(right)
    n, m = len(left), len(right)
    size = n + m
    if not size:
        return 0
    costs = [[0 for _ in range(size)] for _ in range(size)]
    for i, (b, d) in enumerate(left):
        for j, (x, y) in enumerate(right):
            costs[i][j] = max(abs(b - x), abs(d - y))
        for j in range(m, size):
            costs[i][j] = _half(d - b)
    for i in range(n, size):
        for j, (b, d) in enumerate(right):
            costs[i][j] = _half(d - b)
    candidates = sorted({v for row in costs for v in row})

    def feasible(bound):
        matched = [-1] * size

        def augment(i, seen):
            for j, cost in enumerate(costs[i]):
                if cost <= bound and j not in seen:
                    seen.add(j)
                    if matched[j] < 0 or augment(matched[j], seen):
                        matched[j] = i
                        return True
            return False

        return all(augment(i, set()) for i in range(size))

    low, high = 0, len(candidates) - 1
    while low < high:
        mid = (low + high) // 2
        if feasible(candidates[mid]):
            high = mid
        else:
            low = mid + 1
    return candidates[low]


@dataclass(frozen=True)
class H0Diagram:
    finite: tuple
    essential: tuple


def lower_star_h0(values, edges):
    """H0 of a fixed finite graph with vertex values and max-endpoint edges.

    Vertices enter before edges at tied thresholds. Elder-rule merges yield
    [birth,death) bars; zero-duration bars are omitted. One essential birth
    survives per connected component. No higher homology is computed.
    """
    values = tuple(_finite(v) for v in values)
    n = len(values)
    edge_set = set()
    for u, v in edges:
        if type(u) is not int or type(v) is not int or not (0 <= u < n and 0 <= v < n):
            raise ValueError("edge endpoints must index vertices")
        if u == v:
            raise ValueError("expected a graph without self loops")
        edge_set.add(tuple(sorted((u, v))))
    events = [(v, 0, i, i) for i, v in enumerate(values)]
    events += [(max(values[u], values[v]), 1, u, v) for u, v in edge_set]
    parent = list(range(n))
    births = list(values)
    finite = []

    def root(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    for threshold, kind, u, v in sorted(events):
        if kind == 0:
            continue
        u, v = root(u), root(v)
        if u == v:
            continue
        if (births[u], u) > (births[v], v):
            u, v = v, u
        if births[v] < threshold:
            finite.append((births[v], threshold))
        parent[v] = u
    essential = tuple(sorted(births[i] for i in range(n) if root(i) == i))
    return H0Diagram(tuple(sorted(finite)), essential)


def h0_distance(left, right):
    """Bottleneck with essential bars matched only to other essential bars."""
    if len(left.essential) != len(right.essential):
        return inf
    essential = max((abs(a - b) for a, b in
                     zip(sorted(left.essential), sorted(right.essential))), default=0)
    return max(bottleneck(left.finite, right.finite), essential)
