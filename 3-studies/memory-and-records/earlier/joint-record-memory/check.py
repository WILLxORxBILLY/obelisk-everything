"""Check the constant exactly and the finite matrix identities numerically.

Run with Python 3 and NumPy. The finite model uses all centers, a fixed
placement and a cutoff of one. It tests algebra, not an asymptotic rate.
Run with --constant for the rational certificate alone (standard library).
"""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, sqrt
import sys


def log_bounds(x, terms=24):
    """Bounds on ln x for 1 <= x <= 2 from the atanh series."""
    assert 1 <= x <= 2
    v = (x - 1) / (x + 1)
    low = 2 * sum(v**j / j for j in range(1, 2 * terms, 2))
    high = low + 2 * v**(2 * terms + 1) / ((2 * terms + 1) * (1 - v*v))
    return low, high


def entropy_bounds(p):
    den_lo, den_hi = log_bounds(F(2))
    lo = hi = F(0)
    for x in (p, 1-p):
        shift = 0
        while x * 2**shift < 1:
            shift += 1
        a, b = log_bounds(x * 2**shift)
        lo += x * (shift - b/den_lo)
        hi += x * (shift - a/den_hi)
    return lo, hi


def certificate():
    p, q = F(58, 125), F(39, 2000)
    hp, hq = entropy_bounds(p), entropy_bounds(q)
    low, high = F("0.20447004670611292"), F("0.20447004670611293")
    assert low**2 < 4*(1-p)*q < high**2
    cmin = (hp[0] - hq[1]) / (1-low)
    cmax = (hp[1] - hq[0]) / (1-high)
    assert F("1.0780654865233300") < cmin < cmax < F("1.0780654865233302")
    assert F("0.9275874355507987") < 1/cmax < 1/cmin < F("0.9275874355507989")
    print("Certified with rational arithmetic")
    print("1.0780654865233300 < savings factor < 1.0780654865233302")
    print("0.9275874355507987 < reciprocal     < 0.9275874355507989")


def matrix_check(m, parity):
    import numpy as np
    from functools import reduce

    pairs = [(0, 3), (6, 1), (4, 2)]
    L, g = len(pairs), 7
    p, q = 58/125, 39/2000
    r, beta = sqrt(q/p), 2*sqrt((1-p)*q)
    D = 2**(m-1)
    eye = np.eye(D, dtype=complex)
    unit = np.eye(2, dtype=complex)
    X = np.array([[0, 1], [1, 0]], dtype=complex)
    Y = np.array([[0, -1j], [1j, 0]])
    Z = np.diag([1., -1.])
    gamma = [reduce(np.kron, [Z]*j + [P] + [unit]*(m-1-j))
             for j in range(m) for P in (X, Y)]
    idx = [i for i in range(2**m) if bin(i).count("1") % 2 == parity]
    select = np.ix_(idx, idx)
    keep = lambda B: B[select]
    residuals = []

    def check(left, right):
        residual = float(np.max(np.abs(left - right)))
        residuals.append(residual)
        assert residual < 1e-11, residual

    def mm(*factors):
        # Explicit contractions keep this small check independent of BLAS.
        return reduce(lambda left, right: np.einsum("ij,jk->ik", left, right), factors)

    number, flips, damp = [], [], [eye]
    for u, v in pairs:
        a = (gamma[u] + 1j*gamma[v])/2
        n = keep(mm(a.conj().T, a))
        number.append(n)
        flips.append(keep(1j*mm(gamma[g], gamma[u])))
        first = eye - (1-r)*n
        second = sqrt(1-r*r)*keep(mm(gamma[g], a))
        check(mm(first.conj().T, first) + mm(second.conj().T, second), eye)
        damp = [mm(K, B) for K in (first, second) for B in damp]

    def dual(kraus, A):
        return sum(mm(B.conj().T, A, B) for B in kraus)

    check(dual(damp, eye), eye)
    strings = list(product((0, 1), repeat=L))
    proj = {x: reduce(mm, [n if bit else eye-n
                                  for bit, n in zip(x, number)]) for x in strings}
    check(sum(proj.values()), eye)
    for x, P in proj.items():
        check(np.trace(P), 2**(m-L-1))
        check(mm(P, P), P)
    for count in range(L+1):
        effect = sum(P for x, P in proj.items() if sum(x) == count)
        check(dual(damp, effect),
              sum(comb(sum(x), count) * (r*r)**count *
                  (1-r*r)**(sum(x)-count) * P
                  for x, P in proj.items() if sum(x) >= count))

    # Directly build the compression Kraus matrices, replacing failures
    # by the first vector in the small memory. V is the decoder inclusion.
    Q = sum(P for x, P in proj.items() if sum(x) <= 1)
    eig, vec = np.linalg.eigh(Q)
    V = vec[:, eig > .5]
    check(mm(V, V.conj().T), Q)
    k = V.shape[1]
    assert k == (L+1)*2**(m-L-1)
    cut = [V.conj().T] + [np.outer(np.eye(k)[:, 0], b.conj())
                          for b in vec[:, eig < .5].T]
    check(dual(cut, np.eye(k)), eye)
    ideal, decoded, tp = [], [], np.zeros_like(eye)
    for c in strings:
        # All centers and exact Bernoulli weights, without the typical window.
        F = reduce(mm, [A for bit, A in zip(c, flips) if bit], eye)
        check(mm(F.conj().T, F), eye)
        D_c = np.zeros_like(eye)
        for x in strings:
            y = tuple(i^j for i, j in zip(x, c))
            check(mm(F, proj[x], F.conj().T), proj[y])
            D_c += sqrt(p**sum(y)*(1-p)**(L-sum(y))) * proj[x]
        before = [mm(B, F, D_c) for B in damp]
        ideal.extend(mm(F.conj().T, B) for B in before)
        encoder_branch = [mm(C, B) for C in cut for B in before]
        decoder_branch = mm(F.conj().T, V)
        check(mm(decoder_branch.conj().T, decoder_branch), np.eye(k))
        tp += dual(encoder_branch, np.eye(k))
        decoded.extend(mm(decoder_branch, B) for B in encoder_branch)
    check(tp, eye)
    check(dual(decoded, eye), eye)

    # Representatives of all even sets modulo complement omit g.
    basis = {}
    good = 0
    for w in range(0, 2*m+1, 2):
        for S in combinations(range(2*m), w):
            if g in S:
                continue
            P = keep(1j**(w*(w-1)//2) *
                     reduce(mm, (gamma[i] for i in S), np.eye(2**m)))
            check(P.conj().T, P)
            check(mm(P, P), eye)
            basis[S] = P
            hits = [len(set(S).intersection(pair)) for pair in pairs]
            if max(hits) <= 1:
                good += 1
                check(dual(damp, P), r**sum(hits)*P)
                check(dual(ideal, P), beta**sum(hits)*P)
    assert len(basis) == D*D
    rows = np.array(list(basis.values())).reshape(D*D, -1)
    check(mm(rows, rows.conj().T), D*np.eye(D*D))
    coeff = mm(rows.conj(), np.array(decoded).reshape(len(decoded), -1).T) / D
    pi = np.sum(abs(coeff)**2, axis=1)
    check(pi.sum(), 1.)
    for S, P in basis.items():
        signs = [(-1)**len(set(S).intersection(U)) for U in basis]
        check(np.trace(mm(P, dual(decoded, P)))/D, sum(pi * signs))
    print(f"m={m} parity={parity} good={good} Bell tests={len(basis)} "
          f"checks={len(residuals)} max entrywise residual={max(residuals):.2g}")


if __name__ == "__main__":
    certificate()
    if "--constant" not in sys.argv:
        for size in (4, 5):
            for sign in (0, 1):
                matrix_check(size, sign)
