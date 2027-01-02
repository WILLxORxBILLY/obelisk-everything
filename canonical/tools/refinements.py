"""Independent J8 sign, local gauge and incomplete-panel controls for C87."""
from collections import Counter
from itertools import product

ROWS = (22, 41, 73, 134, 97, 146, 148, 104)


def pairing(x, y):
    return sum((r & y).bit_count() for i, r in enumerate(ROWS) if x >> i & 1) % 2


def base(x):
    # Add the lowest occupied axis, with square 0, to the remaining axes.
    if not x:
        return 0
    u = x & -x
    return base(x ^ u) ^ pairing(u, x ^ u)


def main():
    grades = range(256)
    q = [base(x) for x in grades]
    forms = [[pairing(x, y) for y in grades] for x in grades]
    assert all(q[x ^ y] == q[x] ^ q[y] ^ forms[x][y] for x, y in product(grades, repeat=2))
    # The overlapping cut has L = low five bits and R = high five bits.
    # Split each linear perturbation into two functions of the readings.
    axes = set()
    gauss = Counter()
    for a in grades:
        left, right = a & 31, a & 224
        axes.add(tuple(forms[a][1 << i] for i in range(8)))
        sign = [q[x] ^ forms[a][x] for x in grades]
        gauss[256 - 2 * sum(sign)] += 1
        assert all(sign[x] == q[x] ^ forms[left][x] ^ forms[right][x] for x in grades)
    assert len(axes) == 256 and gauss == {16: 136, -16: 120}

    # Enumerate subspaces of the first four coordinates. Test descent by
    # comparing all coset representatives independently of polarization.
    spaces = {frozenset([0])}
    for v in range(1, 16):
        spaces |= {s | {x ^ v for x in s} for s in spaces}
    counts = Counter()
    for X in spaces:
        for K in spaces:
            if not K <= X:
                continue
            radical = not any(forms[k][x] for k in K for x in X)
            for mask in range(16):
                f = [q[x] ^ ((x & mask).bit_count() % 2) for x in range(16)]
                zero = not any(f[k] for k in K)
                descends = all(f[x] == f[x ^ k] for k in K for x in X)
                assert descends == (zero and radical)
                counts['descends' if descends else 'odd kernel' if not zero else 'cross term'] += 1
    assert len(spaces) == 67 and len(counts) == 3
    print('Gauss sums', dict(gauss), 'descent tests', dict(counts))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    main()
