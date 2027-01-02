#!/usr/bin/env python3
"""check_ideal.py -- Proposition 3 (main.tex line 42), rational ideal part, by a method different from
the manuscript script (which evaluates at random integer points and takes ranks mod two primes).

Object (script lines 395-450): coordinates b_q = |psi^T P_q psi|^2 for the N_sym = 2^{n-1}(2^n+1) labels q
with kappa(q) = 0; I_2 = degree-2 homogeneous rational polynomials in the b_q vanishing on the whole
family (all complex psi, or all real psi).  dim I_2 = #monomials - rank{ b_q b_q' }.

Method here:
 * Exact polynomial algebra.  s_q(psi) = psi^T P_q psi has integer coefficients (P_q real for kappa(q)=0).
 * Complex family: b_q b_q' = F(psi) F(conj psi) with F = s_q s_q' (a quartic).  In the independent
   variables (psi, conj psi) these are the vectors F (x) F.  Their span has the same dimension as the
   span of the integer Gram matrix G_ij = (F_i . F_j)^2 (Gram matrix of F_i (x) F_i).  Exact rational
   rank for n = 1, 2 (Fractions on the coefficient vectors) and rank of G modulo two primes for
   n = 1, 2, 3; full rank mod p certifies full rational rank.
 * Real family: b_q b_q' = s_q^2 s_q'^2, exact rational rank of the coefficient vectors (n = 1, 2).
Run: python3 check_ideal.py   (writes check_ideal.log)
"""
import os
import sys
import time
from fractions import Fraction
from itertools import combinations_with_replacement

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import kappa, xz, popcount  # noqa: E402

LOG = []


def log(*a):
    s = " ".join(str(x) for x in a)
    print(s, flush=True)
    LOG.append(s)


def s_poly(q, n):
    """psi^T P_q psi as {exponent tuple: int}, P_q = i^{x.z} X^x Z^z with x.z even (real)."""
    x, z = xz(q, n)
    d = 1 << n
    ph = popcount(x & z) % 4
    assert ph in (0, 2)
    sign0 = -1 if ph == 2 else 1
    poly = {}
    for j in range(d):
        k = j ^ x
        # (P_q psi)[j] = sign0 * (-1)^{z.k} psi[k]; term psi[j] * that
        c = sign0 * (-1 if popcount(z & k) & 1 else 1)
        e = [0] * d
        e[j] += 1
        e[k] += 1
        e = tuple(e)
        poly[e] = poly.get(e, 0) + c
    return {e: c for e, c in poly.items() if c}


def pmul(a, b):
    out = {}
    for ea, ca in a.items():
        for eb, cb in b.items():
            e = tuple(i + j for i, j in zip(ea, eb))
            out[e] = out.get(e, 0) + ca * cb
    return {e: c for e, c in out.items() if c}


def exact_rank(rows):
    """Rank over Q of sparse integer rows (dicts)."""
    piv = {}
    rank = 0
    for r in rows:
        v = {k: Fraction(c) for k, c in r.items()}
        while v:
            key = max(v)
            if key in piv:
                pv = piv[key]
                f = v[key] / pv[key]
                for kk, cc in pv.items():
                    nv = v.get(kk, 0) - f * cc
                    if nv:
                        v[kk] = nv
                    else:
                        v.pop(kk, None)
            else:
                piv[key] = v
                rank += 1
                break
    return rank


def rank_mod_p(M, p):
    A = np.array(M, dtype=object)
    A = np.vectorize(lambda t: int(t) % p)(A).astype(np.int64)
    rows, cols = A.shape
    r = 0
    for c in range(cols):
        nz = np.nonzero(A[r:, c])[0]
        if nz.size == 0:
            continue
        i = r + nz[0]
        if i != r:
            A[[r, i]] = A[[i, r]]
        inv = pow(int(A[r, c]), p - 2, p)
        A[r] = (A[r] * inv) % p
        col = A[:, c].copy()
        col[r] = 0
        nzr = np.nonzero(col)[0]
        if nzr.size:
            A[nzr] = (A[nzr] - np.outer(col[nzr], A[r])) % p
        r += 1
        if r == rows:
            break
    return r


def main():
    t0 = time.time()
    log("check_ideal.py  Proposition 3 ideal dimensions, exact polynomial method")
    claims = {(1, "complex"): 0, (2, "complex"): 0, (3, "complex"): 0, (1, "real"): 3, (2, "real"): 40}
    P1, P2 = 2147483629, 2147483587   # primes < 2^31 (so products fit in int64)
    for n in (1, 2, 3):
        qs = [q for q in range(1 << (2 * n)) if kappa(q, n) == 0]
        Ns = len(qs)
        assert Ns == (1 << (n - 1)) * ((1 << n) + 1)
        S = [s_poly(q, n) for q in qs]
        pairs = list(combinations_with_replacement(range(Ns), 2))
        nm = len(pairs)
        F = [pmul(S[a], S[b]) for a, b in pairs]
        # complex: Gram matrix
        keys = sorted({e for f in F for e in f})
        idx = {e: i for i, e in enumerate(keys)}
        dense = np.zeros((nm, len(keys)), dtype=object)
        for i, f in enumerate(F):
            for e, c in f.items():
                dense[i, idx[e]] = c
        dots = dense.dot(dense.T)
        G = [[int(dots[i, j]) ** 2 for j in range(nm)] for i in range(nm)]
        r1, r2 = rank_mod_p(G, P1), rank_mod_p(G, P2)
        line = f"  n={n} complex: N_sym={Ns}, monomials={nm}, rank(Gram) mod p1={r1}, mod p2={r2}"
        if n <= 2:
            rows = []
            for f in F:
                row = {}
                for e1, c1 in f.items():
                    for e2, c2 in f.items():
                        row[(e1, e2)] = c1 * c2
                rows.append(row)
            rq = exact_rank(rows)
            line += f", exact rational rank of F(x)conjF = {rq}"
            rc = rq
        else:
            rc = r1 if r1 == nm else None
        dimI = nm - rc if rc is not None else None
        line += f"  =>  dim I_2 = {dimI}  (claim {claims[(n, 'complex')]})"
        log(line)
        if n <= 2:
            rows = [pmul(pmul(S[a], S[a]), pmul(S[b], S[b])) for a, b in pairs]
            rr = exact_rank(rows)
            log(f"  n={n} real   : N_sym={Ns}, monomials={nm}, exact rational rank = {rr}  =>  dim I_2 = {nm - rr}"
                f"  (claim {claims[(n, 'real')]})")
        log(f"     ({time.time() - t0:.1f}s)")
    with open(os.path.join(HERE, "check_ideal.log"), "w") as fh:
        fh.write("\n".join(LOG) + "\n")


if __name__ == "__main__":
    main()
