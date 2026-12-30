"""Independent tables. Index bit 0 = u, 1 = v, 2 = w, rest are z."""
from itertools import product


def anf(values, n):
    a = list(values)
    assert len(a) == 1 << n
    for i in range(n):
        b = 1 << i
        for j in range(1 << n):
            if j & b:
                a[j] ^= a[j ^ b]
    return a


def rank(cols):
    pivots = {}
    for col in cols:
        while col:
            b = col.bit_length()
            if b in pivots:
                col ^= pivots[b]
            else:
                pivots[b] = col
                break
    return len(pivots)


def law(g, y, n):
    # Include the empty target product. Y is two bits.
    columns = [anf([a & ((b & s) == s) for a, b in zip(g, y, strict=True)], n)
               for s in range(4)]
    for d in range(n + 1):
        cols = [sum(v << i for i, v in enumerate(row) if i.bit_count() >= n-d)
                for row in columns]
        if rank(cols) > rank(cols[:3]):
            return d
    return None


def table(n):
    vals = range(1 << n)
    j, k, y = [], [], []
    for a in vals:
        u, v, w = ((a >> i) & 1 for i in range(3))
        t = v & w
        b = t
        for i in range(3, n):
            b &= (a >> i) & 1
        c = u & (v ^ w ^ t ^ b)
        j.append(c)
        k.append(c ^ 1 ^ u)
        y.append(u * (v + 2*w))
        assert c == (u and (v or w) and a != (1 << n)-1)
    assert anf(j, n)[-1] == anf(k, n)[-1] == 1
    for r in range(2):
        gj, gk = [[int(a == r) for a in panel] for panel in (j, k)]
        def words(g):
            return {b for a, b in zip(g, y, strict=True) if a}
        assert words(gj) == ({1, 2, 3} if r else {0, 3})
        assert words(gk) == (set(range(4)) if r else {0, 3})
        assert law(gj, y, n) is None
        assert law(gk, y, n) == (n - 1 if r else None)
        for b in range(4):
            diff = [(a ^ c) & (e == b) for a,c,e in zip(gj,gk,y,strict=True)]
            by_mask = anf(diff[::-1], n)[::-1]
            if n == 4:
                assert by_mask == [sum(diff[x] for x in vals if x & s == s) % 2 for s in vals]
            assert [i for i, z in enumerate(by_mask) if z] == ([2**n-2] if b == 0 else [])
    print(f"n={n:2d}  cost={n-1:2d}  first distinguishing raw degree={n-1:2d}  "
          f"J misses, K full at 1, first common weight degree={n-1:2d}")


def small():
    N = 0
    for y in product(range(4), repeat=4):
        for g in product(range(2), repeat=4):
            d = law(g, y, 2)
            best = 3
            for p in product(range(2), repeat=4):
                if all(sum(i*j for i,j,k in zip(p,g,y,strict=True) if k == a) % 2
                       for a in range(4)):
                    best = min(best, max(i.bit_count() for i,e in enumerate(anf(p,2)) if e))
            assert d == (None if best == 3 else best)
            N += 1
    print(N, "small tables match direct search of every weight")


if __name__ == "__main__":
    small()
    for n in range(4,13):
        table(n)
    print("PASS")
