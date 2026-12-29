"""Exact census of the labelled response laws on 48 equally counted visits.
All joins and extremal comparisons use integers. Logs only format the result.
"""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, product
from math import log2, prod

if not __debug__:
    raise RuntimeError('Enable assertions.')

V = range(8)
X = range(4)
P = (6, 5, 5, 4)
Q = tuple(6 - p for p in P)


def compositions(n):
    for a in range(n + 1):
        for b in range(n - a + 1):
            for c in range(n - a - b + 1):
                yield (a, b, c, n - a - b - c)


def sign(i, j):
    return (-1) ** ((i & j).bit_count() % 2)


def spectra(n):
    return {row: tuple(sum(k * sign(v, y) for y, k in enumerate(row))
                       for v in X) for row in compositions(n)}


def partner(a, A, b, B):
    return (-b, -A, -a, -B)


def blocks(x):
    # Signature towards x' at v=x XOR x'.  The z=0 and z=1 rows
    # are conditioned on w=z (P) and w!=z (Q), then reassembled.
    p = spectra(P[x])
    q = spectra(Q[x])
    for r0, r1, t0, t1 in product(p, p, q, q):
        sig = [None] * 4
        for j in X:
            if j == x:
                continue
            v = j ^ x
            a = (p[r0][v] + p[r1][v]) // 2
            A = (p[r0][v] - p[r1][v]) // 2
            b = (q[t0][v] + q[t1][v]) // 2
            B = (q[t0][v] - q[t1][v]) // 2
            # No truncation since both Walsh sums have the parity of the mass.
            # The partner's signed totals are -b±A, -a±B and must fit its rows.
            if abs(b) + abs(A) > P[j] or abs(a) + abs(B) > Q[j]:
                break
            if (b + A - P[j]) % 2 or (a + B - Q[j]) % 2:
                break
            sig[j] = (a, A, b, B)
        else:
            yield tuple(sig), (r0 + t0, t1 + r1)


def laws(order=(0, 1, 2, 3), verbose=False):
    # For each block the signatures to earlier x's provide the join key.
    # All assigned edges have been tested exactly once when the fourth
    # block is attached.
    index = {}
    for n, x in enumerate(order):
        tab = defaultdict(list)
        for sig, rows in blocks(x):
            tab[tuple(sig[j] for j in order[:n])].append((sig, rows))
        index[x] = tab
        if verbose:
            print('x', x, 'blocks after local capacity and parity',
                  sum(map(len, tab.values())), 'keys', len(tab))

    def visit(chosen):
        n = len(chosen)
        if n == 4:
            lookup = dict(zip(order, chosen))
            yield tuple(lookup[s % 4][1][s // 4] for s in V)
            return
        x = order[n]
        key = tuple(partner(*sig[x]) for sig, _ in chosen)
        for block in index[x].get(key, ()):
            yield from visit(chosen + [block])

    yield from visit([])


def score(rows):
    return prod(k ** k for row in rows for k in row if k)


def support(rows):
    return sum(k > 0 for row in rows for k in row)


# Independent nonnegative row and Fourier tests, applied to every output.
# Precompute the Walsh transform of each possible row only once.
def transforms():
    candidates = set()
    for p in P:
        for r, t in product(compositions(p), compositions(6 - p)):
            candidates.update((r + t, t + r))
    return {row: tuple(sum(k * sign(b, t) for t, k in enumerate(row))
                       for b in V) for row in candidates}


def verify(tables):
    walsh = transforms()
    tests = [(b, [s for s in V if sign(a, s) > 0],
              [s for s in V if sign(a, s) < 0])
             for a, b in product(V, repeat=2)
             if (a or b) and sign(a, b) == 1]
    assert len(tests) == 35
    for rows in tables:
        transform = [walsh[r] for r in rows]
        for s, char in enumerate(transform):
            assert char[0] == 6
            assert char[4] == (-1)**(s // 4) * (P[s % 4] - Q[s % 4])
        for b, plus, minus in tests:
            assert sum(transform[s][b] for s in plus) == sum(
                transform[s][b] for s in minus)


def counts(table):
    return tuple(sorted(Counter(k for row in table for k in row if k).items()))


def describe(label, tables):
    # Lexicographically first labelled array among all ties.
    witness = min(tables)
    assert len({score(t) for t in tables}) == 1
    value = score(witness)
    print(label, 'attainers', len(tables))
    print('product', value, 'bits', format(log2(48) - log2(value) / 48, '.12f'))
    print('count patterns (multiplicity, number of atoms)',
          sorted(Counter(map(counts, tables)).items()))
    print('first table in lexicographic order (R rows, T columns)')
    for row in witness:
        print(*row)
    return witness


def radial_candidates(n):
    # n equally counted occurrences per R, strict product, U=1/2.
    return [r for r in combinations_with_replacement(range(n, 0, -2), 4)
            if sum(i ** 2 for i in r) == 2 * n * n]


def main():
    assert [radial_candidates(n) for n in range(1, 7)] == [
        [], [], [], [], [], [(6, 4, 4, 2)]]
    print('Absolute bias numerators for 6 visits per record',
          radial_candidates(6))
    print('No strictly positive product at U=1/2 for 1 to 5 visits per record')
    tables = list(laws(verbose=True))
    assert len(set(tables)) == len(tables) == 28960
    assert sorted(laws((3, 2, 1, 0))) == sorted(tables)
    verify(tables)
    hist = Counter(map(support, tables))
    print('N=48 fixed f=(1,2/3,2/3,1/3) labelled laws', len(tables))
    print('Forward and reverse joins identical. All 35 low tests checked per law.')
    print('Support histogram', sorted(hist.items()))
    print('Distinct information products', len(set(map(score, tables))))
    # Entropy is log2(48) - log2(product n_i^n_i)/48, so smaller H
    # means larger integer product. No floating comparison is used.
    best = max(map(score, tables))
    worst = min(map(score, tables))
    sparse = describe('Minimum support',
                      [t for t in tables if support(t) == min(hist)])
    low = describe('Minimum entropy', [t for t in tables if score(t) == best])
    high = describe('Maximum entropy', [t for t in tables if score(t) == worst])
    assert [support(t) for t in (sparse, low, high)] == [24, 25, 40]
    print('All 12 permutations and 8 even sign choices', 12 * 8 * len(tables))
    return sparse, low, high


if __name__ == '__main__':
    main()
