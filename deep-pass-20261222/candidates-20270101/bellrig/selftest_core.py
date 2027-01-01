"""selftest_core.py -- sanity checks of bellcore.py (run: python3 selftest_core.py)."""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from bellcore import *  # noqa

ok = 0


def check(cond, msg):
    global ok
    assert cond, msg
    ok += 1


# field
check(cmul(I_UNIT, I_UNIT) == cint(-1), "i^2=-1")
check(cmul(OMEGA, cmul(OMEGA, OMEGA)) == ONE, "omega^3=1")
check(cadd(cadd(ONE, OMEGA), cmul(OMEGA, OMEGA)) == ZERO, "1+w+w^2=0")
check(cmul(ZETA8, ZETA8) == I_UNIT, "zeta8^2=i")
check(cconj(I_UNIT) == cneg(I_UNIT), "conj i")
check(cmul(OMEGA, cconj(OMEGA)) == ONE, "|omega|=1")
for k in range(24):
    check(cmul(POW[k], cconj(POW[k])) == ONE, "unit")

# Pauli algebra: P_u P_v = +/- (i^?) P_{u+v}; commutation sign = (-1)^[u,v]; P^T = (-1)^kappa P
for n in (1, 2):
    d = 1 << n
    basis = [[ONE if j == k else ZERO for j in range(d)] for k in range(d)]
    N = 1 << (2 * n)

    def mat(v):
        cols = [pauli_apply(v, e, n) for e in basis]
        return [[cols[c][r] for c in range(d)] for r in range(d)]

    mats = [mat(v) for v in range(N)]
    for v in range(N):
        M = mats[v]
        # Hermitian
        check(all(M[r][c] == cconj(M[c][r]) for r in range(d) for c in range(d)), "hermitian")
        # transpose rule
        sgn = -1 if kappa(v, n) else 1
        check(all(M[c][r] == cscale(M[r][c], sgn) for r in range(d) for c in range(d)), "P^T rule")
    for u in range(N):
        for v in range(N):
            A, B = mats[u], mats[v]
            AB = [[sum_ for sum_ in [ZERO]] for _ in range(d)]
            AB = [[ZERO] * d for _ in range(d)]
            BA = [[ZERO] * d for _ in range(d)]
            for r in range(d):
                for c in range(d):
                    s1 = ZERO
                    s2 = ZERO
                    for k in range(d):
                        s1 = cadd(s1, cmul(A[r][k], B[k][c]))
                        s2 = cadd(s2, cmul(B[r][k], A[k][c]))
                    AB[r][c], BA[r][c] = s1, s2
            sg = -1 if symp(u, v, n) else 1
            check(all(AB[r][c] == cscale(BA[r][c], sg) for r in range(d) for c in range(d)), "commutation")

# Fourier formula vs projection formula for partial swaps, n = 1, 2, 3
for n in (1, 2, 3):
    subs = nondegenerate_subspaces(n)
    for W in subs:
        if len(W) == 1:
            continue
        check(swap_poly(W, n) == swap_poly_via_projection(W, n), "s_W two ways")
    expected = {1: 2, 2: 1 + 1 + 20, 3: 1 + 1 + 336 + 336}[n]
    check(len(subs) == expected, f"number of nondegenerate subspaces n={n}: {len(subs)}")

# physical qubit swap polynomial equals kappa_A
for n in (1, 2, 3):
    for q in range(n):
        b = n - 1 - q
        W = span_of([lab(1 << b, 0, n), lab(0, 1 << b, n)])
        check(swap_poly(W, n) == tt_from_func(lambda v: kappa_A(v, n, [q]), n), "kappa_A")
    check(swap_poly(frozenset(range(1 << (2 * n))), n) == tt_from_func(lambda v: kappa(v, n), n), "global")

print(f"selftest_core: {ok} checks passed")
