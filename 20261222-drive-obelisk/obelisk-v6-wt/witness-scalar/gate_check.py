#!/usr/bin/env python3
"""Exact eight-witness gate checks. Standalone Python 3.9+, no dependencies."""
from collections import Counter
from itertools import permutations, product


def B(u, v):
    # Same alternating comparison as cycle.py, pairing bits 1-2 and 3-4.
    return bin((((u & 10) >> 1) | ((u & 5) << 1)) & v).count("1") % 2


V = range(16)
d = 0b1000
F = tuple(t for t in V if B(d, t))
P = tuple(t for t in V if not B(d, t))
index = {t: i for i, t in enumerate(F)}
E = tuple(range(len(F)))


def perm(fn):
    p = tuple(index[fn(t)] for t in F)
    assert tuple(sorted(p)) == E
    return p


def add(v):
    return perm(lambda t: t ^ v)


def flip(v):
    return perm(lambda t: t ^ B(t, v) * v)


def compose(*ops):
    # Rightmost operation acts first.
    p = E
    for f in reversed(ops):
        p = tuple(f[j] for j in p)
    return p


def commutes(p, q):
    return compose(p, q) == compose(q, p)


def group(*generators):
    seen, queue = {E}, [E]
    for p in queue:
        for s in generators:
            q = compose(p, s)
            if q not in seen:
                seen.add(q)
                queue.append(q)
    return seen


J = add(d)
assert J == flip(d) and compose(J, J) == E
reps = tuple(t for t in F if t < (t ^ d))


def rank(rows):
    """Rational rank by fraction-free elimination with nonzero pivots."""
    basis = {}
    for values in rows:
        row = list(values)
        for j in range(len(row)):
            if not row[j]:
                continue
            if j not in basis:
                basis[j] = row
                break
            p = basis[j]
            row = [p[j] * x - row[j] * y for x, y in zip(row, p)]
    return len(basis)


def matrix(p):
    # Columns are images of the odd basis delta_t - delta_(t+d).
    # Equivalently this is the action on readings by inverse pullback.
    assert commutes(p, J)
    images = [F[p[index[t]]] for t in reps]
    return tuple(int(x == y) - int((x ^ d) == y) for y in reps for x in images)


def mult(m, n):
    return tuple(sum(m[4*i+k] * n[4*k+j] for k in range(4))
                 for i, j in product(range(4), repeat=2))


def centralizer_dimension(gates):
    # Nullity of the linear map A -> ([A,G])_G on all 4 by 4 matrices.
    def column(j):
        e = tuple(int(i == j) for i in range(16))
        return [x-y for g in gates for x, y in zip(mult(e, g), mult(g, e))]
    return 16 - rank(column(j) for j in range(16))


def check_algebra(X, Z, R, I, Y):
    small = group(X, Z)
    full = group(X, Z, I)
    assert len(small) == 8 and len(full) == 16 and group(X, Z, Y) == full
    assert group(I) == {p for p in full if all(commutes(p, s) for s in (X, Z, I))}
    M = {p: matrix(p) for p in full}
    assert len(set(M.values())) == 16
    assert M[J] == tuple(-x for x in M[E])
    for p, q in product(full, repeat=2):
        assert mult(M[p], M[q]) == M[compose(p, q)]
    # The centralizer of I is End_{Q(i)}(Q^4). Equality follows by dimension.
    assert rank(M.values()) == centralizer_dimension([M[I]]) == 8
    assert all(commutes(p, I) for p in full)
    basis = [M[compose(k, p)] for k in (E, I) for p in (E, X, Z, R)]
    assert rank(basis) == 8  # 1,X,Z,R are independent over Q(i).
    assert rank([M[E], M[I]]) == centralizer_dimension([M[X], M[Z], M[I]]) == 2
    assert rank(M[p] for p in small) == 4


def circuit(v, shift):
    # The commuting flips add B(t,v)d + B(t,d)v. On F the latter is v.
    gates = [add(shift ^ v), flip(d ^ v), flip(v), flip(d)]
    p = compose(*gates)
    assert all(compose(g, g) == E for g in gates)
    assert compose(*reversed(gates), p) == E
    return p


def root(a, b):
    return perm(lambda t: t ^ a ^ B(t, b) * d)


def check_pair(a, b, roots):
    X, Z = add(a), perm(lambda t: t ^ B(t, b) * d)
    R, I = root(a, b), root(b, a)
    assert compose(X, Z) == R == circuit(b, a)
    assert Z == circuit(b, 0) and I == circuit(a, b)
    assert R in roots and I in roots and compose(I, I) == J
    assert compose(R, R) == J and compose(Z, X) == compose(J, R)
    # Independently count every root by its two commutation tests.
    classes = Counter((commutes(p, X), commutes(p, Z)) for p in roots)
    assert classes == {(True, True): 2, (True, False): 2,
                       (False, True): 2, (False, False): 6}
    both = {p for p in roots if commutes(p, X) and commutes(p, Z)}
    assert both == {I, compose(J, I)}
    assert all(compose(p, q) == E for p, q in permutations(both))
    for k in both:
        Y = compose(k, X, Z)
        for g in (X, Y, Z):
            assert compose(g, g) == E and g != E and commutes(g, k)
        for g, h in permutations((X, Y, Z), 2):
            assert compose(g, h) == compose(J, h, g) != compose(h, g)
        assert compose(X, Y, Z) == k
    check_algebra(X, Z, R, I, compose(I, R))
    return classes


def main():
    if not __debug__:
        raise RuntimeError("Run without -O to enable the checks.")
    assert len(reps) == 4
    assert rank([[B(t,p) - B(t ^ d,p) for t in reps] for p in F]) == 4
    roots = {p for p in permutations(E) if compose(p, p) == J}
    pairs = [(a,b) for a,b in product(P, repeat=2) if B(a,b)]
    assert len(pairs) == 24 and len(roots) == 12
    assert Counter(root(a,b) for a,b in pairs) == {r: 2 for r in roots}
    assert all(B(t, F[r[i]]) != B(F[r[i]], t ^ d)
               for r in roots for i,t in enumerate(F))
    # Without the positive comparison the two basic gates commute.
    for a,b in product(P, repeat=2):
        if not B(a,b):
            assert compose(root(a,b), root(a,b)) == E
            assert commutes(add(a), root(0,b))
    # Outside d-perp a translation leaves F, a conditional d-shift loses a bit.
    for v in F:
        assert all(not B(d,t ^ v) for t in F)
        assert len({t ^ B(t,v)*d for t in F}) == 4
    assert (0b0010,0b0001) in pairs
    for a,b in pairs:
        check_pair(a,b,roots)
    assert len(group(*roots)) == 32
    print("8 witnesses, 24 ordered pairs, 12 roots, 2 presentations per root")
    print("Roots commuting with both / X only / Z only / neither = 2 / 2 / 2 / 6")
    print("Both choices I and JI give involutions X,Y,Z with XYZ equal to the chosen root")
    print("Group orders <X,Z> = 8, <X,Z,I> = 16, <all roots> = 32")
    print("Odd readings: dimension 4 over Q. Gate algebra: 8 over Q, 4 over Q(i). Center = Q[i]")
    print("PASS including reversible circuits, signed matrix products and negative controls")


if __name__ == "__main__":
    main()
