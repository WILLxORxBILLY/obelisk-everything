"""Test the shear classification against exact linear equivalence.
Binary alternating profile spaces of dimensions two and four.
Zero actors and repeats are deliberately retained.
"""
import sys
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")
print('Python',sys.version.split()[0])


def b(x, y):
    return ((((x >> 1) & y) ^ ((y >> 1) & x)) & 5).bit_count() & 1


def execute(word, target):
    initial = target
    ans = 0
    for i in reversed(range(len(word))):
        if b(word[i], target):
            target ^= word[i]
            ans |= 1 << i
    return target ^ initial, ans


def presentation(word):
    n = len(word)
    a, l = [0], [0]  # value and row of L on the corresponding subset
    for i, x in enumerate(word):
        row = (1 << i) + sum(b(x, word[j]) << j for j in range(i+1, n))
        a += [z ^ x for z in a]
        l += [z ^ row for z in l]
    return a, l


def key(word, dim):
    a, l = presentation(word)
    k = {i for i, x in enumerate(a) if x == 0}
    c = {j for j in range(len(a)) if all((l[i] & j).bit_count() % 2 == 0 for i in k)}
    h = k & c
    outs = [execute(word, x) for x in range(1 << dim)]
    assert c == {s for _, s in outs}
    assert h == {s for y, s in outs if y == 0}
    assert all(a[s] == y for y, s in outs)
    assert len(set(a)) == len(c) == len(h)*len({y for y, _ in outs})
    assert all((l[s] & t).bit_count() % 2 == b(y, z)
               for y, s in outs for z, (_, t) in enumerate(outs))
    alt = all((l[i] & i).bit_count() % 2 == 0 for i in k)
    quad = frozenset((x, (l[i] & i).bit_count() % 2) for i, x in enumerate(a))
    assert alt == (len(quad) == len(set(a)))
    return (frozenset(a), tuple(y for y, _ in outs), len(k)//len(h), alt,
            quad if alt else None)


def linear_orbit(word):
    # Pick columns of P in order. The triangular test forces independence.
    # The skew relation then forces each strict upper entry of the new L.
    a, l = presentation(word)
    eligible = [i for i, row in enumerate(l) if (row & i).bit_count() % 2]

    def extend(prefix, choices):
        if len(prefix) == len(word):
            yield prefix
            return
        for p in choices:
            yield from extend(prefix+(a[p],),
                              [v for v in choices if (l[v] & p).bit_count() % 2 == 0])
    return set(extend((), eligible))


for dim, bound in [(2, 5), (4, 3)]:
    for n in range(bound+1):
        groups = {}
        for word in product(range(1 << dim), repeat=n):
            groups.setdefault(key(word, dim), set()).add(word)
        for block in groups.values():
            assert linear_orbit(min(block)) == block
        print('dimension', dim, 'length', n, 'words', 1 << (dim*n),
              'classes', len(groups), 'largest', max(map(len, groups.values())))
