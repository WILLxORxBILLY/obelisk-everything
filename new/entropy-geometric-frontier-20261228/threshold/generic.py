"""Generic support threshold from the classification through size 23.
Run beside unions.py.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from pathlib import Path
import runpy
import sys

if not __debug__:
    raise RuntimeError('Enable assertions')

root = Path(__file__).resolve().parent
u = runpy.run_path(str(root / 'unions.py'))
laws = u['build']()  # bitmask to three times its signed profile


@lru_cache(None)
def independent(profiles):
    """Affine independence over the rationals by integer elimination."""
    last = profiles[-1]
    rows = [[x-y for x, y in zip(p, last)] for p in profiles[:-1]]
    for i in range(4):
        pivot = next((k for k, row in enumerate(rows) if row[i]), None)
        if pivot is None:
            continue
        p = rows.pop(pivot)
        rows = [[x*p[i] - y*row[i] for x, y in zip(row, p)] for row in rows]
    return not rows


def lower(vertices, record=None):
    # Any face with at most 27 responses and profile dimension at least four
    # has low-test column rank <= 23. Its vertices therefore occur in laws.
    # A full image requires five affinely independent profiles. Every prefix
    # of such a collection stays independent and has union of size <= 27.
    later = [{j for j in range(i+1, len(vertices))
              if (x | vertices[j]).bit_count() <= 27}
             for i, x in enumerate(vertices)]
    counts = Counter()

    def visit(mask, possible, profiles, selected=()):
        for i in possible:
            combined = mask | vertices[i]
            n = combined.bit_count()
            if n > 27:
                continue
            trial = tuple(sorted(profiles + (laws[vertices[i]],)))
            if independent(trial):
                counts[len(trial), n] += 1
                assert len(trial) < 5
                group = selected + (vertices[i],)
                if record is not None:
                    record(trial, n, group)
                visit(combined, possible & later[i], trial, group)

    visit(0, set(range(len(vertices))), ())
    return counts


# The first four masks are single-minus graphs e_0,...,e_3.
# Add the opposite of e_0 below the cut, the all-plus flat above it.
masks = (0x2040800104080210, 0x8010024004082001,
         0x1008402004800201, 0x0420108040080201,
         0x0204081040802001, 0x9060906006090609)


def upper():
    fmt = u['fmt']
    assert [fmt(laws[k]) for k in masks] == ['-+++', '+-++', '++-+', '+++-', '+---', '++++']
    assert [k.bit_count() for k in masks] == [8]*5 + [16]
    common = masks[0] | masks[1] | masks[2] | masks[3]
    assert common.bit_count() == 24
    print('Masks, bit index 8R+T')
    for k in masks:
        print(fmt(laws[k]), format(k, '016x'))
    for fifth in masks[4:]:
        assert (common | fifth).bit_count() == 28
        assert independent(tuple(laws[k] for k in (*masks[:4], fifth)))
    print('Two independent simplices, 24 common responses, 28 on each side')


def realize(n, h):
    """An exact integer witness in the normalized chamber."""
    assert n >= h[0] >= h[1] >= h[2] >= abs(h[3]) and n > 0
    s = sum(h)
    assert all((n-x) % 2 == 0 for x in h) and (s-2*n) % 4 == 0
    if s <= 2*n:
        c = [(s-2*x)//4 for x in h]
        d = n-sum(abs(y) for y in c)
        assert d >= 0 and d % 2 == 0
        copies = [max(c[0], 0)+d//2, *c[1:], max(-c[0], 0)+d//2, 0]
    else:
        copies = [(n-x)//2 for x in h] + [0, s//2-n]
    assert min(copies) >= 0 and sum(copies) == n and copies[-1] % 2 == 0
    per_point = copies[:5] + [copies[-1]//2]
    table = [sum(c for c, k in zip(per_point, masks) if k >> i & 1) for i in range(64)]
    assert sum(t > 0 for t in table) <= 28
    assert all(sum(table[8*s:8*s+8]) == n for s in range(8))
    assert all(sum(table[8*s:8*s+4]) - sum(table[8*s+4:8*s+8]) == (-1)**(s//4)*h[s%4]
               for s in range(8))
    # Each summand already passed all low tests in unions.build().
    return table


if __name__ == '__main__':
    c = lower(list(laws))
    assert c == lower(list(reversed(laws)))
    print('Independent profile collections by cardinality and union size')
    for k in range(1, 6):
        print(k, sorted((n, v) for (j, n), v in c.items() if j == k))
    print('Both traversal orders agree')
    upper()
    sample = 0
    for n in range(1, 25):
        for h in product(range(n, -1, -2), repeat=4):
            if h[0] >= h[1] >= h[2] >= h[3]:
                for last in sorted({h[3], -h[3]}):
                    v = h[:3] + (last,)
                    if (sum(v)-2*n) % 4 == 0:
                        realize(n, v)
                        sample += 1
    print('Normalized count profiles checked through 24 visits per record', sample)
    # In any support of size <= 27, at least one profile row depends on
    # independent low rows and at most three other profile rows. All these
    # rows have entries 0 or +/-1, so each r-by-r minor is <= r^(r/2).
    # At f_i = t^(i+1), the relation gives a nonzero integer polynomial.
    # The leading coefficient is a nonconstant term and is itself a minor.
    b = 2**65
    assert 27**27 < b*b
    n = 4*b**4
    h = tuple(n//b**i for i in range(1, 5))
    assert (sum(h)//2 - n) % 4 != 0
    table = realize(n, h)
    assert sum(t > 0 for t in table) == 28
    print('Sharp rational profile t,t^2,t^3,t^4 at t=2^-65, n=2^262, 28 responses')
