"""Exact checks on every subspace and one-actor enlargement in two binary pairs."""

from collections import Counter
from itertools import product

if not __debug__:
    raise SystemExit("run with assertions enabled")


def c(x, y):
    """Choose either two split pairs or two quaternion pairs."""
    return (-1) ** (((x >> 2) & y).bit_count() + skew*(x & y).bit_count())


def seen(x, y):
    return c(x, y) != c(y, x)


def add(W, a):
    return W | frozenset(x ^ a for x in W)


def radical(W):
    return {x for x in W if all(not seen(x, y) for y in W)}


def rephase(R):
    # Construct commuting Hermitian involutions from a basis.
    # Entries are Gaussian units. Python complex operations below use only
    # exact binary integers smaller than 2^20 in each coordinate.
    words = [0]
    phase = {0: 1}
    for a in sorted(R):
        if a not in phase:
            z = 1j if c(a, a) == -1 else 1
            for w in words[:]:
                words.append(w ^ a)
                phase[w ^ a] = z * phase[w] * c(w, a)
    assert set(words) == R
    for i, x in enumerate(words):
        assert phase[x].conjugate() * c(x, x) == phase[x]
        for j, y in enumerate(words):
            assert x ^ y == words[i ^ j]
            assert phase[x] * phase[y] * c(x, y) == phase[x ^ y]
    return words, phase


def main():
    V = frozenset(range(16))
    for x, y, z in product(V, repeat=3):
        assert c(x, y) * c(x ^ y, z) == c(y, z) * c(x, y ^ z)
    spaces = {frozenset({0})}
    for a in sorted(V):
        spaces |= {add(W, a) for W in spaces}
    assert len(spaces) == 67
    count = Counter()
    for W in spaces:
        R = radical(W)
        # Solve the coefficient constraints directly on (a,x), without Walsh.
        for A in spaces:
            if A <= W:
                forced_zero = {a ^ x for a in A for x in W if c(a, x) != c(x, a)}
                K = {w for w in W if all(not seen(w, a) for a in A)}
                assert W - forced_zero == K
                count["actor subspaces inside live spaces"] += 1
        words, z = rephase(R)
        I = range(len(words))
        chars = [[(-1)**((i & j).bit_count()) for j in I] for i in I]
        # Numerator of the minimal central projector. Resolve each product
        # in the signed U basis, keeping all phases before cancellations.
        P = [{w: chars[i][j] * z[w] for j, w in enumerate(words)} for i in I]
        for i in I:
            for a in W:
                assert all(P[i][w] * c(a, w) == P[i][w] * c(w, a) for w in R)
            for j in I:
                for w in R:
                    val = sum(P[i][x]*P[j][x ^ w]*c(x, x ^ w) for x in R)
                    assert val == (len(R)*P[i][w] if i == j else 0)
            count["central sectors"] += 1
        # Complex-conjugation pairs reproduce the real symmetric sector count.
        bcc = chars.index([c(x, x) for x in words])
        assert len({min(i, i ^ bcc) for i in I}) == sum(c(x, x) == 1 for x in R)
        for i in I:
            assert all(P[i][x].conjugate() == P[i ^ bcc][x] for x in R)
        for a in V - W:
            R2 = radical(add(W, a))
            tail = [(-1)**seen(a, w) for w in words]
            b = chars.index(tail)
            if b:
                assert R2 == {w for w in R if not seen(a, w)}
                assert len(R) == 2 * len(R2)
                count["one-actor enlargements cutting radical"] += 1
            else:
                assert R < R2 and len(R2) == 2 * len(R)
                count["one-actor enlargements growing radical"] += 1
            for p in product(range(3), repeat=len(R)):
                if not any(p):
                    continue
                moments = [sum(p[i]*chars[i][j] for i in I) for j in I]
                assert all(sum(moments[j]*chars[i][j] for j in I)
                           == len(R)*p[i] for i in I)
                extends = all(moments[j] == 0 for j in I if words[j] not in R2)
                assert extends == all(p[i] == p[i ^ b] for i in I)
                count["nonzero sector mass vectors tested across enlargements"] += 1
    print("live subspaces", len(spaces))
    for name, value in sorted(count.items()):
        print(name, value)
    print("PASS")


if __name__ == "__main__":
    for skew in (0, 1):
        print("quaternion pairs" if skew else "split pairs")
        main()
