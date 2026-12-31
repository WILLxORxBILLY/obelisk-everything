"""Exact control on the installed six-dimensional transport. No occurrence claim."""
from collections import Counter
from fractions import Fraction as Q
from functools import reduce
from itertools import product
from operator import xor

if not __debug__:
    raise RuntimeError("Enable assertions")
B = [36, 20, 11, 4, 2, 1]
D = [32, 16, 8, 52, 10, 9]
F = [1, 1, 2, 4, 8, 8]


def apply(columns, z):
    return reduce(xor, (v for i, v in enumerate(columns) if z >> i & 1), 0)


def pair(x, z):
    return (apply(B, x) & z).bit_count() % 2


def delta(x, z):
    return pair(x, z) ^ pair(apply(D, x), apply(D, z))


def check(t):
    before_after = Counter()
    tags = Counter()
    signed = Counter()
    mixed = Counter()
    for a, b, c in product((0, 1), repeat=3):
        z = 2 + 4*a + 32*b + 16*c
        w = (1 + (-1)**c*t)/8
        y = pair(1, z)
        post = pair(apply(D, 1), apply(D, z))
        tag = apply(F, z)
        assert (y, post, tag) == (a ^ b, b, 1 + 2*a + 8*(b ^ c))
        assert delta(9, z) == y ^ c
        before_after[y, post] += w
        tags[tag] += w
        signed[tag] += w * (-1)**y
        for x in range(64):
            mixed[x] += w * (-1)**(y ^ delta(x, z))
    assert set(before_after.values()) == set(tags.values()) == {Q(1, 4)}
    for x in range(64):
        f = apply(F, x)
        assert mixed[x] == ((-t if f & 2 else t) if f & 5 == 5 else 0)
    price = sum(signed[e]**2 / tags[e] for e in tags)
    assert price == t**2 == sum(v**2 for v in mixed.values()) / 16
    return 1-price, mixed[9]


for j in range(65):
    t = Q(j, 64)
    residual, bias = check(t)
    if j in [0, 32, 64]:
        print(f"t={t}  single=1  full={residual}  mixed[9]={bias}")
print("65 laws x 8 inputs x 64 characters passed")
