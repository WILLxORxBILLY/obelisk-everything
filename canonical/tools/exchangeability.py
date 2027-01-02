"""Exact observable total variation for Core XCI. Python standard library only."""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from math import prod

vertices = range(5)
edges = list(combinations(vertices, 2))


def coefficients():
    # A negative majority sign marks an edge of the design.
    even = set()
    for p in permutations(vertices):
        if sum(p[i] > p[j] for i, j in edges) % 2:
            continue
        cycle = {tuple(sorted((p[i - 1], p[i]))) for i in vertices}
        even.add(tuple(1 if e in cycle else -1 for e in edges))
    odd = {tuple(-v for v in u) for u in even}
    fair = set()
    for u in product((-1, 1), repeat=10):
        rows = [tuple(s if i in edge else -s for i in vertices)
                for edge, s in zip(edges, u)]
        if any(map(sum, zip(*rows))):
            continue
        fair.add(u)
        assert all(sum(z[i] * z[j] for z in rows) == -2 for i, j in edges)
        assert all(sum(prod(z[i] for i in vertices if i not in edge) for z in rows)
                   == -4 * s for edge, s in zip(edges, u))
    assert len(even) == 6 and len(fair) == 12 and fair == even | odd
    moments = Counter(Fraction(sum(prod(-2*u[i] for i in s) for u in even), 6*125)
                      for s in combinations(range(10), 3))
    assert moments[Fraction(-16, 375)] and moments[Fraction(16, 375)]
    sums = []
    for d in range(11):
        total = 0
        for subset in combinations(range(10), d):
            def counts(orbit):
                return Counter(tuple(u[i] for i in subset) for u in orbit)
            a, b = counts(even), counts(odd)
            total += sum(abs(a[k] - b[k]) for k in a.keys() | b.keys())
        sums.append(total)
    return sums


def factors(kmax):
    sums = coefficients()
    onto = [1] + [0]*10
    for k in range(1, kmax+1):
        onto = [0] + [d*(onto[d] + onto[d-1]) for d in range(1, 11)]
        yield Fraction(sum(a*b for a, b in zip(onto, sums)), 12*10**k)


if __name__ == '__main__':
    values = list(factors(30))
    assert values[:2] == [0, 0] and values[2] > 0
    assert all(a <= b < 1 for a, b in zip(values, values[1:]))
    print('Numerators by number of observed edges', coefficients())
    for k in (1, 2, 3, 4, 5, 9, 10, 30):
        print(k, values[k-1])
