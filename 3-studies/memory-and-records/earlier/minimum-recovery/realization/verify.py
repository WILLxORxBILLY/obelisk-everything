"""Exact finite checks of joint occurrence, restrictions and sharp counts."""
from collections import Counter
from itertools import combinations, permutations, product
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Checks require assertions")

R = tuple(range(4))
words = list(product(R, repeat=3))
cells = list(product(R, repeat=2))
slots = list(permutations(range(3), 2))
symbols = "0XZY"


def reports(row):
    a, b, c = row
    return a ^ b, b ^ c


def project(table, i, j):
    out = Counter()
    for row, m in table.items():
        out[row[i], row[j]] += m
    return out


def joint(table):
    out = Counter()
    for row, m in table.items():
        out[reports(row)] += m
    return out


def construct(n):
    # Positive integer multiplicities. The support alone needs no weights.
    first, second = Counter(), Counter()
    for pair in combinations(R, 2):
        for x in product(pair, repeat=n):
            first[x] += 2 ** (n - 2)
    for x in product(R, repeat=n):
        second[x] += 1
    for i in R:
        second[(i,) * n] += 2 ** (2 * n - 3)
    return first, second


def projection_checks():
    previous = None
    for n in range(2, 8):
        tables = construct(n)
        total = 3 * 4**n // 2
        for i, table in enumerate(tables):
            assert sum(table.values()) == total
            assert len(table) == (4 + 6*(2**n-2) if i == 0 else 4**n)
            for j, k in permutations(range(n), 2):
                view = project(table, j, k)
                assert all(Fraction(view[a, b],total) == (Fraction(1,8) if a==b else Fraction(1,24))
                           for a, b in cells)
            if previous is not None:
                for j in range(n):
                    cut = Counter()
                    for x, m in table.items():
                        cut[x[:j] + x[j+1:]] += m
                    assert cut == Counter({k:4*v for k,v in previous[i].items()})
        previous = tables
    print("All ordered pair projections and every one-slot deletion checked for 2 through 7 slots (deletions from 3 up).")


def family_checks():
    first, second = construct(3)
    baseline = {(p,q) for p,q in cells if not p or not q or p==q}
    assert len(baseline) == 10
    for idx, t in enumerate((first, second)):
        assert all(t[x] == ((6,2,0),(9,1,1))[idx][len(set(x))-1] for x in words)
        assert all(project(t, i, j) == Counter({(a,b):12 if a==b else 4 for a,b in cells})
                   for i,j in slots)
        assert all(tuple(f[r] for r in x) in t for f in product(R, repeat=4) for x in t)
        assert all(tuple(x[j] for j in sub) in t for sub in product(range(3),repeat=3) for x in t)
        assert all(t[tuple(f[x[j]] for j in g)] == t[x]
                   for f in permutations(R) for g in permutations(range(3)) for x in words)
        assert all(x in t for x in words if len(set(x)) <= 2)
        u = joint(t)
        assert set(u) == (baseline if idx==0 else set(cells))
        for a,b,c in t:
            assert ((a^b)^(b^c)) == a^c
        print("Collection",idx+1,":",sum(t.values()),"rows,",len(t),"distinct triples,",len(u),"joins")
        print("Joint counts. Rows AB. Columns BC. Order", ' '.join(symbols))
        for p in R:
            print(symbols[p],*(str(u[p,q]).rjust(2) for q in R))
        print("All distinct:",sum(m for x,m in t.items() if len(set(x))==3))
    assert all(first[k] != second[k] for k in words)
    print("Both supports closed under 256 common maps and 27 slot maps. Counts invariant under 24 x 6 renamings.")
    # All possible choices of the six cells outside the baseline.
    extra = sorted(set(cells)-baseline)
    surviving = []
    for mask in range(1<<6):
        take = baseline | {v for i,v in enumerate(extra) if (mask>>i)&1}
        allowed = {x for x in words if reports(x) in take}
        assert {reports(x) for x in allowed} == take
        if all(tuple(f[i] for i in x) in allowed for x in allowed for f in permutations(R)):
            surviving.append(len(take))
    assert surviving == [10,16]
    print("Of 64 extensions of the ten joins, just two respect all renamings.")


def exact_bounds():
    total = 0
    for n in range(16):
        feasible = set()
        for e in range(n+1):
            for a in range(n-e+1):
                for b in range(n-e-a+1):
                    for c in range(n-e-a-b+1):
                        z = n-e-a-b-c
                        feasible.add((a+b+z,b+c+z,a+c+z,z))
        assert len(feasible) == (n+1)*(n+2)*(n+3)*(n+4)//24
        for ab,bc,ac,z in product(range(n+1),repeat=4):
            t = ab+bc+ac
            good = t-2*n <= z <= t-2*max(ab,bc,ac) and z%2==t%2
            assert good == ((ab,bc,ac,z) in feasible)
            total += 1
    print("Bounds and parity checked on",total,"candidate counts for N from 0 to 15.")


if __name__ == "__main__":
    family_checks()
    projection_checks()
    exact_bounds()
