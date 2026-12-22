"""Exact positive-edge witnesses for the second and third gaps, Python 3.9+.

No input files or third-party libraries. Each construction verifies all
pair distances and computes the coefficients directly on the full table.
Both signed patterns at absolute sum 7/3 occur already on 144 profiles.
Absolute sum 5/2 is attained on 64 profiles and independently on 256.
"""

from collections import Counter
from fractions import Fraction
from itertools import combinations


if not __debug__:
    raise RuntimeError("Run without -O so all verification checks execute.")


def times(x, y):
    assert len(x) == len(y)
    return tuple(a * b for a, b in zip(x, y))


def check_hadamard(rows):
    assert all(len(row) == len(rows) and set(row) <= {-1, 1} for row in rows)
    assert all(sum(times(x, y)) == 0 for x, y in combinations(rows, 2))


def seed():
    # Two special columns, followed by the ten edges of K5 in lexicographic
    # order. The first row selects the special columns. The next five select
    # the four edges through each vertex. The last six select the second
    # special column and a five-cycle. Minus signs mark selected columns.
    edges = list(combinations(range(5), 2))
    cycles = ("01589", "02678", "03479", "12469", "13567", "23458")
    rows = [(-1, -1) + (1,) * 10]
    for vertex in range(5):
        rows.append((1, 1) + tuple(-1 if vertex in e else 1 for e in edges))
    for cycle in cycles:
        rows.append((1, -1) + tuple(-1 if str(i) in cycle else 1 for i in range(10)))
    check_hadamard(rows)
    assert list(map(sum, rows)) == [8] + [4] * 5 + [0] * 6
    return rows


def weight(x):
    return bin(x).count("1")


def walsh(d):
    return [tuple((-1) ** weight(i & j) for j in range(d)) for i in range(d)]


def lift(blocks):
    # H[(i,j),(p,q)] = K_i[j,p] K_p[q,i]. For rows from different
    # blocks the sum over q vanishes by column orthogonality in K_p.
    # Within one block the sum over p vanishes by row orthogonality.
    d = len(blocks)
    assert all(len(block) == d for block in blocks)
    for block in blocks:
        check_hadamard(block)
    labels = [divmod(x, d) for x in range(d * d)]
    rows = [
        sum(1 << t for t, (p, q) in enumerate(labels)
            if blocks[i][j][p] != blocks[p][q][i])
        for i, j in labels
    ]
    return rows, labels


def within_block(k0, u):
    # In block b make the first two rows 1 and u. Since u and row 1
    # of k0 are balanced and start at +1, a permutation fixing 0 suffices.
    d = len(k0)
    b = u.index(-1)
    source = sorted(range(d), key=lambda i: k0[1][i])
    target = sorted(range(d), key=lambda i: u[i])
    perm = dict(zip(target, source))
    kb = [tuple(row[perm[i]] for i in range(d)) for row in k0]
    assert kb[0] == (1,) * d and kb[1] == u
    blocks = [k0] * d
    blocks[b] = kb
    rows, labels = lift(blocks)
    # The two chosen rows have product u(p), independent of q. All
    # coefficients therefore vanish outside the block indexed by zero.
    x, y = d * b, d * b + 1
    assert all(1 - 2 * (((rows[x] ^ rows[y]) >> t) & 1) == u[p]
               for t, (p, _) in enumerate(labels))
    return rows, labels, x, y


def verify(origin, check=None):
    # In the silent block normalize the seed by row 6, then dephase at
    # the selected column. Its original row 6 becomes the all-positive row.
    m = seed()
    cols = list(range(12))
    cols[origin], cols[0] = cols[0], cols[origin]
    u = tuple(m[6][i] * m[6][origin] for i in cols)
    base = [tuple(row[i] * row[origin] for i in cols) for row in m]
    k0 = [times(row, u) for row in base]
    k0[0], k0[6] = k0[6], k0[0]
    (check or check_table)(*within_block(k0, u), origin=origin)


def third_256(check=None):
    # Interchange one -1 and one +1 in Walsh row 1. Its correlation
    # with the original row is 12/16. Seven other correlations have
    # size 4/16, coming from the other rows that distinguish 1 and 2.
    w = walsh(16)
    u = list(w[1])
    u[1], u[2] = u[2], u[1]
    (check or check_table)(*within_block(w, tuple(u)))


def third_64(check=None):
    # In blocks 0 and 7 exchange columns 3 and 4 of the Walsh basis.
    # The row product at (1,2),(2,0) uses the column indexed by 3
    # for six values of p, and the column indexed by 4 for two.
    # Thus the two nonempty blocks give respectively one coefficient
    # of size 6/8 and three of size 2/8, then four of size 2/8.
    w = walsh(8)
    changed = [tuple(row[i] for i in (0, 1, 2, 4, 3, 5, 6, 7)) for row in w]
    blocks = [changed if p in (0, 7) else w for p in range(8)]
    rows, labels = lift(blocks)
    (check or check_table)(rows, labels, 10, 16)
    # The second endpoint pattern. Exchange the same two columns in
    # four blocks, and additionally swap 6 and 7 in the third block.
    blocks = [changed if p in (0, 3, 4, 7) else w for p in range(8)]
    blocks[3] = [tuple(row[i] for i in (0, 1, 2, 3, 4, 5, 7, 6)) for row in changed]
    rows, labels = lift(blocks)
    (check or check_table)(rows, labels, 10, 16, split=True)


def check_table(rows, labels, x, y, origin=None, split=False):
    n = len(rows)
    assert n in (64, 144, 256)
    assert rows[0] == 0 and rows.count(0) == 1
    assert all((r >> i) & 1 == 0 for i, r in enumerate(rows))
    for i, j in combinations(range(n), 2):
        assert ((rows[i] >> j) & 1) == ((rows[j] >> i) & 1)
        assert weight(rows[i] ^ rows[j]) == n // 2
    assert (rows[x] >> y) & 1 == 1
    diff = rows[x] ^ rows[y]
    assert diff not in rows
    raw = [n - 2 * weight(diff ^ row) for row in rows]
    assert sum(raw) == n and sum(v * v for v in raw) == n * n
    norm = Fraction(sum(map(abs, raw)), n)
    if origin is not None:
        assert n == 144 and norm == Fraction(7, 3)
        unit = n // 3
        assert Counter(raw) == (
            Counter({0: n - 6, -2 * unit: 1, unit: 5}) if origin == 0 else
            Counter({0: n - 6, 2 * unit: 1, -unit: 2, unit: 3})
        )
    else:
        assert norm == Fraction(5, 2)
        unit = n // 4
        expected = ({0: n - 7, 2 * unit: 3, unit: 4} if split else
                    {0: n - 8, 3 * unit: 1, unit: 7})
        assert Counter(map(abs, raw)) == Counter(expected)
    terms = [(z, v) for z, v in enumerate(raw) if v]
    prefix = f"origin={origin}, " if origin is not None else ""
    print(f"{prefix}n={n}, silent=0, all {n*(n-1)//2} distances={n//2}")
    print(f"  positive edge ({x}, {y}) = {labels[x]}, {labels[y]}, no representing row")
    print(f"  nonzero (row, T) = {terms}, absolute sum = {norm}")


if __name__ == "__main__":
    verify(0)
    verify(2)
    third_64()
    third_256()
