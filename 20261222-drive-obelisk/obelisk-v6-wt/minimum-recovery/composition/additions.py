"""Exact identities and finite controls for additive contexts. Run with python3 -B."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, product
from math import lcm
import sympy as sp

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def Q(x):
    return sum(x) ** 2 - sum(a * a for a in x)


def add(x, y):
    return tuple(a + b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def dot(x, y):
    return sum(a * b for a, b in zip(x, y))


def axis(i, size=1):
    return tuple(size if i == j else 0 for j in range(4))


def symbolic():
    # Clear the common denominator R before comparing polynomials.
    p, b = sp.symbols("p:4"), sp.symbols("b:4")
    t, s = sum(p), sum(b)
    T, d = t + s, sub(p, b)
    R = 3 * s * T
    U = [R + 2 * Q(add(d, axis(i, s))) for i in range(4)]
    mean = sum(U) / 4
    dev = [sp.expand(z - mean) for z in U]
    for i in range(4):
        assert sp.expand(dev[i] + s * (4 * d[i] - (t - s))) == 0
    assert sp.expand(mean - 2 * (Q(d) + 3 * t * s)) == 0
    assert sp.expand(mean - 2 * (Q(p) + Q(b) + t * s + 2 * dot(p, b))) == 0
    # T * (1 - (3/4) sum (k_i - mean(k))^2) = 2s * mean(k).
    assert sp.expand(4 * R**2 - 3 * dot(dev, dev) - 24 * s**2 * mean) == 0
    g, v = sp.symbols("g:4"), sp.symbols("v:4")
    assert sp.expand(Q(add(g, v)) - Q(sub(g, v))
                     - 4 * (sum(g) * sum(v) - dot(g, v))) == 0


def score(p, b, c):
    x = add(p, c)
    return 1 + F(2 * Q(sub(x, b)), 3 * sum(x) * sum(b))


def profile(p, b, probes):
    return tuple(score(p, b, c) for c in probes)


def recover(k, b):
    mean = sum(k) / 4
    dev = [z - mean for z in k]
    D = 1 - F(3, 4) * dot(dev, dev)
    assert mean > 0 and D > 0
    s = sum(b)
    T = 2 * s * mean / D
    return tuple(x + (T - 2 * s) / 4 - 3 * T * y / 4 for x, y in zip(b, dev))


def collision(b, probes):
    c, d, e = probes
    matrix = sp.Matrix([[1] * 4, sub(d, c), sub(e, c)])
    w = matrix.nullspace()[0]
    scale = lcm(*(int(x.q) for x in w))
    v = tuple(int(x * scale) for x in w)
    assert any(v) and sum(v) == dot(v, sub(d, c)) == dot(v, sub(e, c)) == 0
    L = 1 + max(ci - bi + abs(vi) for ci, bi, vi in zip(c, b, v))
    center = add(sub(b, c), (L,) * 4)
    p, q = add(center, v), sub(center, v)
    assert p != q and min(p + q) > 0 and sum(p) == sum(q)
    assert profile(p, b, probes) == profile(q, b, probes)
    return p, q


def show(k):
    return "(" + ", ".join(map(str, k)) + ")"


def main():
    print("SymPy", sp.__version__)
    symbolic()
    print("Symbolic checks passed for the inverse identities and the reflection difference.")
    b = (12, 4, 1, 1)
    probes = tuple(axis(i, sum(b)) for i in range(4))
    units = tuple(axis(i) for i in range(4))
    zero = (0,) * 4
    for p in [(30, 4, 1, 1), (6, 4, 1, 1)]:
        k = profile(p, b, probes)
        assert recover(k, b) == p
        print(p, "baseline", score(p, b, zero), "one token", show(profile(p, b, units)),
              "full probes", show(k))
    half = tuple(x - F(1, 2) for x in b)
    assert profile(b, b, units) == profile(half, b, units) == (1,) * 4
    print("One-token probes alone collide on b and b minus half in each bin.")
    for n, p in enumerate(product(range(1, 10), repeat=4), 1):
        assert recover(profile(p, b, probes), b) == p
    print("Recovered", n, "integer records with all entries from 1 to 9.")
    small = [zero, *units, *(add(x, y) for x, y in combinations_with_replacement(units, 2))]
    for n, triple in enumerate(combinations_with_replacement(small, 3), 1):
        p, q = collision(b, triple)
        assert profile(p, b, probes) != profile(q, b, probes)
    print("Explicit collisions checked for", n, "triples of additions of size at most two.")
    for triple in combinations(probes, 3):
        p, q = collision(b, triple)
        assert profile(p, b, probes) != profile(q, b, probes)
    print("Deleting each one of the four full probes produces an integer collision.")


if __name__ == "__main__":
    main()
