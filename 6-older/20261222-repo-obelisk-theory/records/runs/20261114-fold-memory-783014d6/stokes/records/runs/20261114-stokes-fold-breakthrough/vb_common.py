"""Shared harness for verify_breakthrough.py (tracker #225).

Agent-written, 2026-11-14. Checked numbers show the arithmetic is right; they do not show that
any model here is the theory.

Every claimed formula lives in one place, the `Formulas` object below. A check computes the same
quantity by a route that does not use the claimed formula and compares. A planted error replaces
one claimed formula by a wrong one; the checks named for it must then fail.
"""
from __future__ import annotations

import math
from fractions import Fraction as Fr

import numpy as np


# --------------------------------------------------------------------------------------------
# exact complex rationals (no symbolic algebra system is installed here)
# --------------------------------------------------------------------------------------------
class Q2:
    """A complex number with rational real and imaginary parts."""

    __slots__ = ("re", "im")

    def __init__(self, re=0, im=0):
        self.re = Fr(re)
        self.im = Fr(im)

    @staticmethod
    def of(x):
        return x if isinstance(x, Q2) else Q2(x)

    def __add__(self, o):
        o = Q2.of(o)
        return Q2(self.re + o.re, self.im + o.im)

    __radd__ = __add__

    def __neg__(self):
        return Q2(-self.re, -self.im)

    def __sub__(self, o):
        return self + (-Q2.of(o))

    def __rsub__(self, o):
        return Q2.of(o) - self

    def __mul__(self, o):
        o = Q2.of(o)
        return Q2(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re)

    __rmul__ = __mul__

    def conj(self):
        return Q2(self.re, -self.im)

    def normsq(self):
        return self.re * self.re + self.im * self.im

    def __eq__(self, o):
        o = Q2.of(o)
        return self.re == o.re and self.im == o.im

    def __hash__(self):
        return hash((self.re, self.im))

    def __repr__(self):
        return f"({self.re}+{self.im}i)"


def qmat_mul(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum((A[i][k] * B[k][j] for k in range(m)), Q2(0)) for j in range(p)] for i in range(n)]


def qmat_add(A, B, sign=1):
    return [[A[i][j] + sign * B[i][j] for j in range(len(A[0]))] for i in range(len(A))]


def qmat_scale(c, A):
    return [[Q2.of(c) * A[i][j] for j in range(len(A[0]))] for i in range(len(A))]


def qmat_dag(A):
    return [[A[j][i].conj() for j in range(len(A))] for i in range(len(A[0]))]


def qmat_eq(A, B):
    return all(A[i][j] == B[i][j] for i in range(len(A)) for j in range(len(A[0])))


def qdet2(A):
    return A[0][0] * A[1][1] - A[0][1] * A[1][0]


def qtrace(A):
    return sum((A[i][i] for i in range(len(A))), Q2(0))


QI = [[Q2(1), Q2(0)], [Q2(0), Q2(1)]]


def rand_fr(rng, lo=-5, hi=5, den=7):
    return Fr(rng.randint(lo * den, hi * den), den)


def rank_exact(rows):
    """Rank of a matrix of Fractions by exact elimination."""
    M = [list(map(Fr, r)) for r in rows]
    rank, ncol = 0, (len(M[0]) if M else 0)
    for c in range(ncol):
        piv = next((i for i in range(rank, len(M)) if M[i][c] != 0), None)
        if piv is None:
            continue
        M[rank], M[piv] = M[piv], M[rank]
        pv = M[rank][c]
        M[rank] = [x / pv for x in M[rank]]
        for i in range(len(M)):
            if i != rank and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[rank])]
        rank += 1
    return rank


# --------------------------------------------------------------------------------------------
# small numeric helpers
# --------------------------------------------------------------------------------------------
SIG = [
    np.eye(2, dtype=complex),
    np.array([[0, 1], [1, 0]], dtype=complex),
    np.array([[0, -1j], [1j, 0]], dtype=complex),
    np.array([[1, 0], [0, -1]], dtype=complex),
]


def stokes_of(M):
    """The four numbers of a Hermitian 2x2 matrix, read off by traces against the Pauli
    matrices. This is the independent route: it never uses the claimed matrix formula."""
    return np.array([np.trace(M @ SIG[k]).real for k in range(4)])


def h2(p):
    """Binary entropy in bits, with 0 log 0 = 0."""
    p = float(p)
    out = 0.0
    for x in (p, 1.0 - p):
        if x > 0.0:
            out -= x * math.log2(x)
    return out


def vn_entropy_bits(rho):
    ev = np.linalg.eigvalsh((rho + rho.conj().T) / 2)
    return float(sum(-x * math.log2(x) for x in ev if x > 1e-300))


def langevin(x):
    """coth(x) - 1/x, with its series near zero."""
    x = float(x)
    if abs(x) < 1e-4:
        return x / 3.0 - x ** 3 / 45.0
    return 1.0 / math.tanh(x) - 1.0 / x


def gauss_legendre(n, a=0.0, b=1.0):
    x, w = np.polynomial.legendre.leggauss(n)
    return 0.5 * (b - a) * x + 0.5 * (b + a), 0.5 * (b - a) * w


# --------------------------------------------------------------------------------------------
# the claimed formulas (one place; planted errors overwrite single entries)
# --------------------------------------------------------------------------------------------
class Formulas:
    """Every formula the write-up claims. Stage modules add their own entries in `install`."""

    def copy(self):
        g = Formulas()
        g.__dict__.update(self.__dict__)
        return g


# --------------------------------------------------------------------------------------------
# the check registry
# --------------------------------------------------------------------------------------------
class Recorder:
    def __init__(self, quiet=False):
        self.rows = []
        self.quiet = quiet

    def check(self, cid, ok, detail=""):
        ok = bool(ok)
        self.rows.append((cid, ok, detail))
        if not self.quiet:
            print(f"{'PASS' if ok else 'FAIL'}  {cid}  {detail}")
        return ok

    def close(self, cid, got, want, tol, detail=""):
        got = np.asarray(got, dtype=float)
        want = np.asarray(want, dtype=float)
        err = float(np.max(np.abs(got - want))) if got.size else 0.0
        if not np.all(np.isfinite(got)) or not np.all(np.isfinite(want)):
            err = float("inf")
        return self.check(cid, err <= tol, f"{detail} max|diff|={err:.3e} (tol {tol:.0e})")

    def failed(self):
        return [r for r in self.rows if not r[1]]

    def ids_failed(self):
        return {r[0] for r in self.rows if not r[1]}
