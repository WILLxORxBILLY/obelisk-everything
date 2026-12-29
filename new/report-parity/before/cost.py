"""Independent binary decision and polynomial checks on finite input banks."""
from itertools import combinations
from functools import cache


def table(bits):
    return sum(int(x) << i for i, x in enumerate(bits))


def span(gens):
    out = [0]
    for x in gens:
        out += [y ^ x for y in out]
    assert len(set(out)) == len(out)
    return out


def min_degree(q, y, full):
    pivots = {}

    def reduce(v):
        while v and v.bit_length() in pivots:
            v ^= pivots[v.bit_length()]
        return v

    for d in range(5):
        for monomial in combinations(q, d):
            col = full
            for x in monomial:
                col &= x
            r = reduce(col)
            if r:
                pivots[r.bit_length()] = r
        if not reduce(y):
            return d
    raise AssertionError("degree greater than four")


def adaptive(q, y, full, max_depth):
    # Sample sets are integers. Affine complements exchange child order.
    queries = span(q)[1:]
    @cache
    def can(cases, d):
        yes = cases & y
        if yes == 0 or yes == cases:
            return True
        if d == 0:
            return False
        if d == 1:
            return any((p & cases) in (yes, cases ^ yes) for p in queries)
        for p in queries:
            left = p & cases
            if left and left != cases and can(left, d-1) and can(cases ^ left, d-1):
                return True
        return False
    return next(d for d in range(max_depth+1) if can(full, d))


def pair_case(m, k):
    cases = list(combinations(range(m), 2))
    full = (1 << len(cases))-1
    cut = lambda mask: table(((mask >> i) ^ (mask >> j)) & 1 for i, j in cases)
    q = [cut((1 << i) | (1 << (m-1))) for i in range(m-2)]
    y = cut((1 << k)-1)
    deg = min_degree(q,y,full)
    assert deg == (4 if m % 4 == 0 else 2)
    codes = [0]*k+[1,2,4,8]+[15]*(m-k-4)
    assert len(codes) == m and (m-k-4) % 2
    for bit in range(4):
        c = table((x >> bit) & 1 for x in codes)
        assert c.bit_count() % 2 == 0
    decoded = table((codes[i]^codes[j]).bit_count() in (1,4) for i,j in cases)
    assert decoded == y
    d = adaptive(q,y,full,4) if m <= 10 else "-"
    if m <= 10:
        assert d == (3 if m == 6 else 4)
    print(m, k, len(cases), deg, d, "yes", flush=True)


def full_case(h, change):
    v = range(1,1 << (2*h))
    low = (1 << h)-1
    full = (1 << len(v))-1
    q = [table(x >> j & 1 for x in v) for j in range(2*h)]
    y = table(1 ^ (((x & low) & (x >> h)).bit_count() & 1) ^
              (((x ^ (x >> h)) & 1) & change) for x in v)
    deg = min_degree(q,y,full)
    assert deg == 2
    # An old linear probe list cannot have a shared nonzero blind vector.
    f = [None]+[(y >> i) & 1 for i in range(len(v))]
    assert all(any(x != r and f[x] != f[x ^ r] for x in v) for r in v)
    d = adaptive(q,y,full,h+1) if h <= 3 else "-"
    if h <= 3:
        assert d == h+1
    print(2*h, change, len(v), deg, d, flush=True)


if __name__ == "__main__":
    print("sites marked pairs degree adaptive_min four_fixed_work")
    for m in range(6,19,2):
        for k in range(1, m//2+1, 2):
            if m == 6 and k == 3:
                # Six sites is the full rank-four case, use four coordinates.
                cases = list(combinations(range(6), 2))
                full = (1 << 15)-1
                cut = lambda mask: table(((mask >> i) ^ (mask >> j)) & 1 for i,j in cases)
                q = [cut((1 << i) | 32) for i in range(4)]
                y = cut(7)
                assert min_degree(q,y,full) == 2 and adaptive(q,y,full,4) == 3
                assert len(set(tuple(x>>i & 1 for x in q) for i in range(15))) == 15
                print(6, 3, 15, 2, 3, "yes")
            else:
                pair_case(m,k)
    print("rank linear_shift nonzero degree adaptive_min")
    for h in range(2,6):
        for z in range(2):
            full_case(h,z)
    print("PASS")
