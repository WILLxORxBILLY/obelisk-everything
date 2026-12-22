"""Statement S12 (secondary): the unfolded table of places as a matrix.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics; adopts nothing.

Unfold a pattern e on the places to the symmetric n x n table E with E[k][k] = e(k,k) and
E[i][j] = E[j][i] = e(i,j)/2.  Its row sums are the even-split Two-points reading.  Under the
medium of S1 with w = 1/2 and theta = 0 (the records' fold, C-072 item 5):
    dE/dt = L E + E L^T      (L the one-line law on patterns),
so E(t) = exp(tL) E(0) exp(tL)^T: the table changes by a congruence.  By Sylvester's law of
inertia the numbers of positive, zero and negative eigenvalues of E never change.

Checks: (1) the identity dE/dt = L E + E L^T, exactly; (2) the inertia along the flow (floats);
(3) the records' all-at-once step changes the inertia of a product pattern (exact determinant);
(4) with a contact term theta the table does not move by a congruence (inertia changes).

Run:  python -B check_table.py
"""
import random
import sys
from fractions import Fraction as F

import numpy as np
from scipy.linalg import expm

from exact import matvec, matmul, transpose
from lattice import places, medium, two_points, Tally

random.seed(20261114)


def unfold(n, e):
    P = places(n)
    E = [[F(0)] * n for _ in range(n)]
    for (i, j), v in zip(P, e):
        if i == j:
            E[i][i] = v
        else:
            E[i][j] = E[j][i] = v / 2
    return E


def fold_rate(n, p, q, theta=None):
    th = theta or [F(0)] * n

    def rate(x, lab):
        i, j = x
        if i == j:
            return 2 * p[i] if lab == 'i+' else 2 * q[j]
        if lab == 'i+':
            return p[i]
        if lab == 'j-':
            return q[j]
        if i >= j + 2:
            return q[i] if lab == 'i-' else p[j]
        return q[j + 1] + th[j] / 2 if lab == 'i-' else p[j] + th[j] / 2
    return rate


def one_line(n, p, q):
    """L on patterns of one line of cells: forward rates p_k (k -> k+1), back rates q_k (k -> k-1)."""
    L = [[F(0)] * n for _ in range(n)]
    for k in range(n):
        if k + 1 < n:
            L[k + 1][k] += p[k]
            L[k][k] -= p[k]
        if k >= 1:
            L[k - 1][k] += q[k]
            L[k][k] -= q[k]
    return L


def inertia(M, tol):
    w = np.linalg.eigvalsh(M)
    return (int(np.sum(w > tol)), int(np.sum(np.abs(w) <= tol)), int(np.sum(w < -tol)))


def main():
    T = Tally("check_table")
    print("S12 the unfolded table of places")
    rnd = lambda: F(random.randint(1, 9), random.randint(1, 9))
    for n in range(2, 7):
        P = len(places(n))
        p = [rnd() for _ in range(n - 1)] + [F(0)]
        q = [F(0)] + [rnd() for _ in range(n - 1)]
        Q = medium(n, fold_rate(n, p, q))
        L = one_line(n, p, q)
        ok = True
        for _ in range(5):
            e = [F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(P)]
            E = unfold(n, e)
            lhs = unfold(n, matvec(Q, e))
            LE = matmul(L, E)
            rhs = [[LE[a][b] + LE[b][a] for b in range(n)] for a in range(n)]
            ok &= (lhs == rhs)
            ok &= ([sum(r) for r in E] == matvec(two_points(n), e))
        T.check(f"S12 n={n}: unfolding of the rate of change = L E + E L^T, and row sums = the even-split reading (exact)", ok)

    rng = np.random.default_rng(5)
    ok = True
    seen = set()
    for n in (3, 5, 7):
        p = rng.uniform(0.5, 2, n)
        q = rng.uniform(0.5, 2, n)
        L = np.zeros((n, n))
        for k in range(n):
            if k + 1 < n:
                L[k + 1, k] += p[k]; L[k, k] -= p[k]
            if k >= 1:
                L[k - 1, k] += q[k]; L[k, k] -= q[k]
        for trial in range(20):
            B = rng.normal(size=(n, rng.integers(1, n + 1)))
            C = rng.normal(size=(n, rng.integers(0, n)))
            E0 = B @ B.T - (C @ C.T if C.shape[1] else 0)            # symmetric, any inertia
            i0 = inertia(E0, 1e-9 * np.abs(E0).max())
            seen.add(i0)
            for t in (0.05, 0.3, 1.0):
                G = expm(t * L)
                Et = G @ E0 @ G.T
                ok &= (inertia(Et, 1e-9 * np.abs(Et).max()) == i0)
    T.check(f"S12 inertia is kept along the flow (60 tables, {len(seen)} different inertias, times 0.05, 0.3, 1; floats, "
            f"eigenvalues below 1e-9 of the largest entry counted as zero)", ok)

    # the records' all-at-once step from a product (C-081 item 5): rank one becomes indefinite
    n = 2
    L = one_line(2, [F(1), F(0)], [F(0), F(1)])
    E = [[F(1), F(2)], [F(2), F(4)]]
    tau = F(1, 10)
    LE = matmul(L, E)
    E1 = [[E[a][b] + tau * (LE[a][b] + LE[b][a]) for b in range(2)] for a in range(2)]
    det0 = E[0][0] * E[1][1] - E[0][1] * E[1][0]
    det1 = E1[0][0] * E1[1][1] - E1[0][1] * E1[1][0]
    T.check(f"S12 the all-at-once step is not a congruence: from the product (1,2;2,4), determinant {det0}, to determinant {det1} "
            f"(the records' value -9/100), a negative direction appears", det0 == 0 and det1 == F(-9, 100))
    M = [[F(int(a == b)) + tau * L[a][b] for b in range(2)] for a in range(2)]
    E2 = matmul(matmul(M, E), transpose(M))
    det2 = E2[0][0] * E2[1][1] - E2[0][1] * E2[1][0]
    T.check("S12 the sweep step (I + tau L) E (I + tau L)^T is a congruence: the product stays a product (determinant 0)", det2 == 0)

    # with a contact term the motion is not a congruence: the inertia of a table changes
    n = 3
    p = [F(1), F(1), F(0)]
    q = [F(0), F(1), F(1)]
    Qc = np.array([[float(x) for x in r] for r in medium(n, fold_rate(n, p, q, [F(3), F(3), F(0)]))])
    prod = [F(1), F(4), F(4), F(4), F(8), F(4)]                                   # the folded product of u = (1, 2, 2)
    e0 = np.array([float(x) for x in prod])
    E0 = np.array([[float(x) for x in r] for r in unfold(n, prod)])
    et = expm(0.3 * Qc) @ e0
    Et = np.array([[float(x) for x in r] for r in unfold(n, [F(float(v)).limit_denominator(10 ** 9) for v in et])])
    i0, i1 = inertia(E0, 1e-9), inertia(Et, 1e-9)
    T.check(f"S12 boundary: with a contact term the table does not move by a congruence (a product, inertia {i0}, becomes {i1})", i0 == (1, 2, 0) and i0 != i1)
    T.planted("S12 with the claim 'the inertia is kept under a contact term too'", i0 == i1)
    # the contact term's own contribution: a sum of squares of differences of neighbouring cells, exactly
    ok = True
    for n in range(3, 7):
        P = len(places(n))
        p = [rnd() for _ in range(n - 1)] + [F(0)]
        q = [F(0)] + [rnd() for _ in range(n - 1)]
        th = [F(random.randint(-5, 5), 3) for _ in range(n - 1)] + [F(0)]
        Q0 = medium(n, fold_rate(n, p, q))
        Q1 = medium(n, fold_rate(n, p, q, th))
        e = [F(random.randint(1, 9), random.randint(1, 5)) for _ in range(P)]
        diff = unfold(n, [a - b for a, b in zip(matvec(Q1, e), matvec(Q0, e))])
        want = [[F(0)] * n for _ in range(n)]
        idx = {x: t for t, x in enumerate(places(n))}
        for j in range(n - 1):
            c = th[j] / 2 * e[idx[(j + 1, j)]]
            want[j][j] += c; want[j + 1][j + 1] += c; want[j][j + 1] -= c; want[j + 1][j] -= c
        ok &= (diff == want)
    T.check("S12 the contact term adds (theta_j/2) e(j+1,j) (d_j d_j^T), d_j the difference of cells j and j+1 (exact, n=3..6)", ok)
    ok = True
    for n in (3, 4, 6):
        p = [F(1)] * (n - 1) + [F(0)]
        q = [F(0)] + [F(1)] * (n - 1)
        for sign in (1, -1):
            Qc = np.array([[float(x) for x in r] for r in medium(n, fold_rate(n, p, q, [F(sign)] * (n - 1) + [F(0)]))])
            u = rng.uniform(0.5, 2, n)
            e0 = np.array([u[i] * u[j] * (1 if i == j else 2) for (i, j) in places(n)])
            for t in (0.05, 1.0):
                et = expm(t * Qc) @ e0
                Et = np.zeros((n, n))
                for (i, j), v in zip(places(n), et):
                    if i == j:
                        Et[i, i] = v
                    else:
                        Et[i, j] = Et[j, i] = v / 2
                ok &= (inertia(Et, 1e-9) == ((n, 0, 0) if sign > 0 else (1, 0, n - 1)))
    T.check("S12 from a positive product: contact that draws the two cast points together makes every eigenvalue positive; "
            "contact that keeps them apart leaves one positive and n-1 negative (computed, floats, n=3,4,6, t=0.05 and 1)", ok)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
