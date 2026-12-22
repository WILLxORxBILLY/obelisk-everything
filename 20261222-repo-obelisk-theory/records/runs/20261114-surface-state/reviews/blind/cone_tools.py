"""Exact decision: does a linear subspace L (given by a basis of row vectors) meet the
nonnegative orthant on chosen coordinates in a non-zero point? Float LP proposes, exact
arithmetic certifies (a strictly positive y orthogonal to L, or an exact non-zero witness)."""
from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
from lib import nullspace, rank, rref

def decide(Lbasis, coords):
    """Lbasis: list of vectors (Fractions) spanning L in R^U. coords: indices that must be >= 0
    (all others free). Returns ('zero', certificate) if L ∩ {x_coords >= 0} has x_coords = 0 only,
    or ('nonzero', witness)."""
    if not Lbasis:
        return ('zero', 'L = {0}')
    if len(Lbasis) == 1:  # exact: a line meets the orthant iff b or -b is >= 0 on coords
        b = Lbasis[0]
        for sg in (1, -1):
            if all(sg * b[k] >= 0 for k in coords) and any(b[k] != 0 for k in coords):
                return ('nonzero', [sg * v for v in b])
        return ('zero', 'line with mixed signs on the constrained coordinates')
    B = np.array([[float(v) for v in b] for b in Lbasis])  # d x U
    d = B.shape[0]
    # variables: coefficients c in R^d ; x = c B ; maximise sum_coords x  s.t. x_coords >= 0, sum <= 1
    S = B[:, coords]  # d x m
    res = linprog(-S.sum(axis=1), A_ub=np.vstack([-S.T, S.sum(axis=1)[None, :]]),
                  b_ub=np.concatenate([np.zeros(len(coords)), [1.0]]), bounds=[(None, None)] * d, method='highs')
    if res.status == 0 and -res.fun > 1e-9:
        c = res.x
        x = c @ B
        Z = [k for k in coords if abs(x[k]) < 1e-9]
        # exact: coefficients c with x_Z = 0 and sum_coords x = 1
        rows = [[b[k] for b in Lbasis] + [F(0)] for k in Z]
        rows.append([sum((b[k] for k in coords), F(0)) for b in Lbasis] + [F(1)])
        R, piv = rref(rows)
        if len(Lbasis) in piv:
            return ('unknown', 'exact witness system inconsistent')
        free = [j for j in range(len(Lbasis)) if j not in piv]
        cc = [F(0)] * len(Lbasis)
        for i, p in enumerate(piv):
            cc[p] = R[i][-1]
        xe = [sum((cc[j] * Lbasis[j][k] for j in range(len(Lbasis))), F(0)) for k in range(len(Lbasis[0]))]
        if all(xe[k] >= 0 for k in coords) and any(xe[k] != 0 for k in coords):
            return ('nonzero', xe)
        return ('unknown', ('float says nonzero; exact vertex not certified', free))
    # certificate of 'zero': y with y_k >= 1 on coords, y_k = 0 elsewhere, y ⊥ L.  Solve LP.
    m = len(coords)
    Aeq = S  # d x m : S y = 0
    res2 = linprog(np.ones(m), A_eq=Aeq, b_eq=np.zeros(d), bounds=[(1, None)] * m, method='highs')
    if res2.status != 0:
        return ('unknown', 'no float certificate')
    y = res2.x
    # exact: find rational y in the nullspace of S with y >= 1: rationalise and project exactly
    Sx = [[b[k] for k in coords] for b in Lbasis]
    N = nullspace(Sx) if any(any(v != 0 for v in r) for r in Sx) else [[F(int(i == j)) for i in range(m)] for j in range(m)]
    # express y in basis N by least squares, rationalise coefficients
    Nm = np.array([[float(v) for v in n] for n in N])
    a, *_ = np.linalg.lstsq(Nm.T, y, rcond=None)
    for den in [10, 100, 1000, 10 ** 4, 10 ** 6]:
        ar = [F(v).limit_denominator(den) for v in a]
        ye = [sum((ar[j] * N[j][k] for j in range(len(N))), F(0)) for k in range(m)]
        if all(v > 0 for v in ye):
            # verify y ⊥ L exactly
            ok = all(sum((b[coords[k]] * ye[k] for k in range(m)), F(0)) == 0 for b in Lbasis)
            if ok:
                return ('zero', ye)
    return ('unknown', 'certificate not rationalised')
