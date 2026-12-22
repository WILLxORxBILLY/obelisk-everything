"""Independent enumeration in F2. No third roots or rational null spaces."""
from itertools import product, combinations
from functools import reduce
from paired import stars


def mask(row):
    return sum(1 << j for j in row)


def show(name, rows, n):
    full = (1 << n) - 1
    tests = [mask(e) for e in rows]
    even = [x for x in range(full + 1) if all(bin(x & e).count('1') % 2 == 0 for e in tests)]
    best = {0: ()}
    for x in even:
        for a, words in list(best.items()):
            b = a | x
            if b not in best or len(words) + 1 < len(best[b]):
                best[b] = words + (x,)
    pairs = [(u, v) for u in even for v in even if (u | v) == full]
    assert len(pairs) % 6 == 0
    assert all({((u>>i)&1, (v>>i)&1) for i in row} == {(0,1),(1,0),(1,1)}
               for u, v in pairs for row in rows)
    coeff = [0] * len(even).bit_length()
    for forbidden in range(1 << n):
        size = sum((x & forbidden) == 0 for x in even)
        assert size > 0 and (size & (size - 1)) == 0
        coeff[size.bit_length() - 1] += (-1)**bin(forbidden).count("1")

    def count(q):
        return sum(a * q**i for i, a in enumerate(coeff))

    assert count(4) == len(pairs)
    for k in range(1, 4):
        assert count(2**k) == sum(1 for tup in product(even, repeat=k)
                                  if reduce(int.__or__, tup) == full)
    width = len(best[full]) if full in best else None
    print(f"{name}   even vectors {len(even)}   ordered covering pairs {len(pairs)}"
          f"   covering planes {len(pairs)//6}   minimum vectors {width}")
    print("  polynomial in ascending powers", coeff)
    print("  P(2), P(4), P(8)", count(2), count(4), count(8))
    if full in best:
        for w in best[full]:
            print("  " + ''.join(str((w>>i)&1) for i in range(n)))
    return len(even), len(pairs), width


if __name__ == '__main__':
    assert show("Pentagonal prism", stars(1), 15) == (64, 30, 2)
    assert show("Petersen", stars(2), 15) == (64, 0, 3)
    assert show("Four triples", list(combinations(range(4), 3)), 4) == (1, 0, None)
    print("Binary enumeration and minimum cover checks passed.")
