"""Smallest flip tests and the matrix algebra. Run with Python 3.9+."""
from itertools import combinations, product
from collections import Counter
from verify import dot, pairing, mul, plus

V = list(product(range(4), repeat=2))
nonzero = V[1:]


def mask(s):
    return sum(1 << (int(i) - 1) for i in s)


def coordinates(p):
    x, z = p
    return ((mask("12") if x & 1 else 0) ^ (mask("23") if z & 1 else 0)
            ^ (mask("45") if x & 2 else 0) ^ (mask("1234") if z & 2 else 0))


def close(tests):
    current = set(tests)
    while True:
        more = {plus(a, b) for a, b in combinations(current, 2) if pairing(a, b)}
        if more <= current:
            return current
        current |= more


def sharp():
    inv = {coordinates(v): v for v in V}
    assert len(inv) == 16
    assert all(dot(a, a) == 0 and dot(a, b) == pairing(inv[a], inv[b])
               for a, b in product(inv, repeat=2))
    tests = [inv[mask(s)] for s in ("12", "23", "34", "45", "1235")]
    d = inv[mask("24")]
    assert all(pairing(v, d) for v in tests)
    assert close(tests) == set(nonzero)
    print("12, 23, 34, 45, 1235 witness 24 and generate 15 directions")
    # If c is orthogonal to all tests, the inversion action of V on C3
    # via pairing(c,-) is nontrivial and each tested flip preserves it.
    # Otherwise use a square rule q=1 on the tested basis in verify.py.
    counts = Counter()
    for k in range(5):
        for s in combinations(nonzero, k):
            c = next((v for v in nonzero if not any(pairing(v, a) for a in s)), None)
            if c is not None:
                assert any(pairing(c, v) for v in V)
                assert all(pairing(c, plus(v, a) if pairing(v, a) else v) == pairing(c, v)
                           for a in s for v in V)
                counts["C3"] += 1
            else:
                assert k == 4
                good = [w for w in V if all(dot(*a) ^ pairing(w, a) for a in s)]
                assert len(good) == 1
                counts["C2"] += 1
            assert close(s) != set(nonzero)
    assert counts == {"C3": 1101, "C2": 840}
    print("All 1,941 sets of at most four directions admit smaller covers", dict(counts))
    print("Five-direction sets generating every direction:",
          sum(len(close(s)) == 15 for s in combinations(nonzero, 5)), "of 3003")


def matrices():
    # A column t of i^k X^x Z^z has one entry at row t+x.
    # Its phase is an integer mod 4. No floating-point arithmetic.
    G = [(x, z, k) for x, z in V for k in range(4)]
    def column(g, t):
        x, z, k = g
        return t ^ x, (k + 2 * dot(t, z)) % 4
    assert len({tuple(column(g, t) for t in range(4)) for g in G}) == 64
    for g, h, t in product(G, G, range(4)):
        u, k = column(h, t)
        v, l = column(g, u)
        assert (v, (k + l) % 4) == column(mul(g, h), t)
    # The 16 X^x Z^z have pairwise zero trace inner product, norm squared 4.
    for a, b in product(V, repeat=2):
        ip = sum((-1)**(dot(a[1], t) ^ dot(b[1], t)) for t in range(4) if a[0] == b[0])
        assert ip == 4 * (a == b)
    print("64 distinct matrices, all products verified on 4 columns, 16 orthogonal basis matrices")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O so all assertions are checked.")
    sharp()
    matrices()
    print("PASS")
