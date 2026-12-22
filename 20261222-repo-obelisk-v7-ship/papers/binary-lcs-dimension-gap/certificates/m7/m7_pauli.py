"""Certificate: explicit signed Pauli matrices for every exchange matrix used in
the m = 7 proof.

 (a) the 358 planar-branch certificates of certs7.json (m7_cases.py);
 (b) the nonplanar templates: K_{3,3}, K_{3,3} with one edge subdivided, K_5,
     and K_5 with one subdividing vertex, two on one edge, two on disjoint edges,
     two on adjacent edges (each placed on vertices 0..6, all other columns
     absent); for these the least rank of an odd admissible form is computed
     exhaustively (4 for the K33 family, 6 for the K5 family).

For each exchange matrix K: symplectic Gram-Schmidt gives labels (x,z) on
q = rank/2 qubits; the Hermitian Pauli word i^{x.z} X^x Z^z is formed as an
explicit 2^q x 2^q matrix over the Gaussian integers (real and imaginary
parts as int64 arrays; all arithmetic exact).  Checked: W^2 = I, W Hermitian, W_i W_j = (-1)^{K_ij}
W_j W_i for all pairs, variables sharing an equation commute, every equation
product (increasing variable order) is +I or -I, and the product of the seven
signs is -1.  Then sign correction: for the target signs (1,0,0,0,0,0,0) a set
of variables to negate is found by F2 elimination over the columns, the
operators are negated and all seven equations are re-checked exactly.  If the
columns of the certificate alone do not span all even sign changes (the graph
part may be disconnected) this step is reported as 'needs other columns of S'
(in S the rank is 6, so Lemma s-lem:signs applies with the remaining columns).
Run:  python3 -B m7_pauli.py > m7_pauli.out   (after m7_cases.py)
"""
import json
from functools import reduce
from itertools import combinations
from collections import Counter
import numpy as np
from m7lib import (VERTS, ebit, edges_of, popcount, symplectic_labels,
                   min_rank_odd, check_form)

# Matrices over the Gaussian integers, stored as pairs (real, imaginary) of
# int64 arrays; products use integer matrix multiplication (exact, no BLAS).
def g_eye(D):
    return (np.eye(D, dtype=np.int64), np.zeros((D, D), dtype=np.int64))


def g_mul(A, B):
    return (A[0] @ B[0] - A[1] @ B[1], A[0] @ B[1] + A[1] @ B[0])


def g_neg(A):
    return (-A[0], -A[1])


def g_eq(A, B):
    return np.array_equal(A[0], B[0]) and np.array_equal(A[1], B[1])


def g_adj(A):
    return (A[0].T.copy(), -A[1].T.copy())


def g_kron(A, B):
    return (np.kron(A[0], B[0]) - np.kron(A[1], B[1]),
            np.kron(A[0], B[1]) + np.kron(A[1], B[0]))


X = (np.array([[0, 1], [1, 0]], dtype=np.int64), np.zeros((2, 2), dtype=np.int64))
Z = (np.array([[1, 0], [0, -1]], dtype=np.int64), np.zeros((2, 2), dtype=np.int64))
I2 = g_eye(2)
PHASE = [(1, 0), (0, 1), (-1, 0), (0, -1)]       # i^p as (re, im)


def word(q, x, z):
    m = g_eye(1)
    for k in range(q):
        f = I2
        if x >> k & 1:
            f = X
        if z >> k & 1:
            f = g_mul(f, Z)
        m = g_kron(m, f)
    re, im = PHASE[popcount(x & z) % 4]
    return (re * m[0] - im * m[1], re * m[1] + im * m[0])


def realize(sup, rows, target=None):
    n = len(sup)
    q, lab = symplectic_labels(rows)
    D = 2 ** q
    Id = g_eye(D)
    W = [word(q, x, z) for (x, z) in lab]
    for i in range(n):
        assert g_eq(W[i], g_adj(W[i]))
        assert g_eq(g_mul(W[i], W[i]), Id)
    for i in range(n):
        for j in range(i + 1, n):
            a = g_mul(W[i], W[j])
            b = g_mul(W[j], W[i])
            if rows[i] >> j & 1:
                assert g_eq(a, g_neg(b))
            else:
                assert g_eq(a, b)
            if sup[i] & sup[j]:
                assert g_eq(a, b)

    def signs(Ws):
        out = []
        for v in VERTS:
            idx = [j for j in range(n) if v in sup[j]]
            P = reduce(g_mul, [Ws[j] for j in idx], Id)
            if g_eq(P, Id):
                out.append(0)
            elif g_eq(P, g_neg(Id)):
                out.append(1)
            else:
                raise AssertionError("equation product not +-I")
        return out
    s = signs(W)
    assert sum(s) % 2 == 1
    corrected = None
    if target is not None:
        delta = sum((s[v] ^ target[v]) << v for v in VERTS)
        cols = [sum(1 << v for v in sup[j]) for j in range(n)]
        # solve sum of chosen columns = delta over F2
        piv = {}
        for j, c in enumerate(cols):
            comb = 1 << j
            while c:
                h = c.bit_length() - 1
                if h in piv:
                    c ^= piv[h][0]
                    comb ^= piv[h][1]
                else:
                    piv[h] = (c, comb)
                    break
        c, comb = delta, 0
        while c:
            h = c.bit_length() - 1
            if h not in piv:
                break
            c ^= piv[h][0]
            comb ^= piv[h][1]
        if c == 0:
            W2 = [(g_neg(W[j]) if comb >> j & 1 else W[j]) for j in range(n)]
            assert signs(W2) == list(target)
            corrected = True
        else:
            corrected = False
    return q, s, corrected


target = (1, 0, 0, 0, 0, 0, 0)
C = Counter()
certs = json.load(open("certs7.json"))
for c in certs:
    g = c["g"]
    sel = [tuple(t) for t in c["tris"]]
    sup = ([frozenset(e) for e in edges_of(g)] +
           [frozenset(set(VERTS) - set(t)) for t in sel])
    rows = c["rows"]
    assert check_form(sup, rows)
    q, s, corr = realize(sup, rows, target)
    C[("qubits", q)] += 1
    C[("sign-corrected in place" if corr else "needs other columns of S")] += 1
print("planar-branch certificates realized:", len(certs))
print(sorted(C.items(), key=str))


def k33(A, B):
    return sum(ebit(a, b) for a in A for b in B)


def k5(S):
    return sum(ebit(a, b) for a, b in combinations(S, 2))


def sub(g, a, b, z):
    return (g ^ ebit(a, b)) | ebit(a, z) | ebit(z, b)


base33 = k33((0, 1, 2), (3, 4, 5))
base5 = k5((0, 1, 2, 3, 4))
templates = [
    ("K33", base33, 4),
    ("K33, edge 03 subdivided by 6", sub(base33, 0, 3, 6), 4),
    ("K5", base5, 6),
    ("K5, edge 01 subdivided by 5", sub(base5, 0, 1, 5), 6),
    ("K5, path 0-5-6-1", sub(sub(base5, 0, 1, 5), 5, 1, 6), 6),
    ("K5, edges 01 and 23 subdivided", sub(sub(base5, 0, 1, 5), 2, 3, 6), 6),
    ("K5, edges 01 and 02 subdivided", sub(sub(base5, 0, 1, 5), 0, 2, 6), 6),
]
for name, g, expect in templates:
    sup = [frozenset(e) for e in edges_of(g)]
    r, rows = min_rank_odd(sup)
    assert r == expect, (name, r)
    assert check_form(sup, rows)
    q, s, corr = realize(sup, rows, target)
    print("template %-34s least rank %d, realized on %d qubits, signs %s, corrected: %s"
          % (name, r, q, s, corr))
print("PASS m7_pauli")
