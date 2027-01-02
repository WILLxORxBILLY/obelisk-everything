"""Claim 2: near P = I.  P = I - eps Q, W = eps W1, W1 = Q^1/2 Theta Q^1/2.
Claim: G - Tr(P-P^2)/4 = (eps^2/16)(3||Q||_F^2 + ||W1||_F^2) + O(eps^3).
(a) symbolic series with sympy in n = 2 and n = 3 (generic symmetric Q, generic antisymmetric W1; the identity does not
    need W1 = Q^1/2 Theta Q^1/2, only that W1 is antisymmetric and W = eps W1);
(b) exact rational check of the eps^2 coefficient in n = 4 and 6;
(c) 60-digit numerics for n up to 10, and the size of the eps^3 coefficient relative to the eps^2 gap (uniformity)."""
import sympy as sp, numpy as np, mpmath as mp, itertools
from common import *

eps = sp.symbols('eps')

def series_gap(Q, W1, order=4):
    n = Q.shape[0]; I = sp.eye(n)
    P = I - eps * Q; W = eps * W1; U = W - P
    A = sp.expand((I + U * U.T).det()); B = sp.expand((I + W).det()); C = sp.expand((I - U).det())
    Gs = -sp.Rational(1, 2) * (sp.log(A) - sp.log(B) - sp.log(C))
    t = ((P - P * P).trace()) / 4
    return sp.series(Gs - t, eps, 0, order).removeO()

def frob2(M):
    return sum(x**2 for x in M)

for n in (2, 3):
    qs = sp.symbols(f'q0:{n*(n+1)//2}'); ws = sp.symbols(f'w0:{n*(n-1)//2}')
    Q = sp.zeros(n, n); k = 0
    for i in range(n):
        for j in range(i, n):
            Q[i, j] = Q[j, i] = qs[k]; k += 1
    W1 = sp.zeros(n, n); k = 0
    for i in range(n):
        for j in range(i + 1, n):
            W1[i, j] = ws[k]; W1[j, i] = -ws[k]; k += 1
    ser = series_gap(Q, W1, order=3)
    c1 = sp.simplify(ser.coeff(eps, 1)); c2 = sp.simplify(ser.coeff(eps, 2))
    claim = sp.Rational(1, 16) * (3 * frob2(Q) + frob2(W1))
    print(f'n={n}: eps^1 coefficient = {c1};  eps^2 coefficient - claim = {sp.simplify(sp.expand(c2 - claim))}')

# exact eps^3 coefficient in n = 2 (for the uniformity discussion)
q0, q1, q2, w = sp.symbols('q0 q1 q2 w')
Q = sp.Matrix([[q0, q1], [q1, q2]]); W1 = sp.Matrix([[0, w], [-w, 0]])
ser = series_gap(Q, W1, order=4)
print('n=2 eps^3 coefficient:', sp.factor(sp.expand(ser.coeff(eps, 3))))

# (b) exact rationals, n = 4 and 6
rng = np.random.default_rng(7)
for n in (4, 6):
    for trial in range(2):
        A = sp.Matrix(n, n, lambda i, j: sp.Rational(int(rng.integers(-5, 6)), int(rng.integers(1, 5))))
        Q = A * A.T / n
        B = sp.Matrix(n, n, lambda i, j: sp.Rational(int(rng.integers(-5, 6)), int(rng.integers(1, 5))))
        W1 = (B - B.T) / 3
        ser = series_gap(Q, W1, order=3)
        c1 = sp.nsimplify(ser.coeff(eps, 1)); c2 = ser.coeff(eps, 2)
        claim = sp.Rational(1, 16) * (3 * frob2(Q) + frob2(W1))
        print(f'exact n={n}: eps^1 coeff = {c1}, eps^2 coeff - claim = {sp.simplify(c2 - claim)}')

# (c) 60-digit numerics: eps^2 coefficient by polynomial fit, and eps^3/eps^2 ratio, n up to 10
mp.mp.dps = 60
def mp_gap(Q, Th, e):
    n = Q.shape[0]
    w, V = np.linalg.eigh(Q)
    Qm = mp_from_np(Q); Vm = mp_from_np(V)
    Qh = Vm * mp.diag([mp.sqrt(mp.mpf(max(x, 0.0))) for x in w]) * Vm.T     # consistent within rounding of V
    Thm = mp_antisym_contraction(Th)
    I = mp.eye(n); P = I - e * Qm; W = e * (Qh * Thm * Qh)
    W = (W - W.T) / 2
    g = mpG(P, W); t = sum((P - P * P)[i, i] for i in range(n)) / 4
    W1 = Qh * Thm * Qh; W1 = (W1 - W1.T) / 2
    claim = (3 * sum(x**2 for x in Qm) + sum(x**2 for x in W1)) / 16
    return g - t, claim

worst_rel2 = 0; worst_c3 = 0
for trial in range(60):
    n = [2, 4, 6, 8, 10][trial % 5]
    A = rng.normal(size=(n, n)); Q = A @ A.T; Q /= np.linalg.norm(Q, 2)           # ||Q||_op = 1
    if trial % 3 == 0:
        Th = rand_complex_structure(n, rng)
    else:
        Th = rand_antisym(n, rng, norm=rng.uniform(0, 1))
    es = [mp.mpf(2) ** (-k) for k in range(12, 17)]
    vals = []; claim = None
    for e in es:
        gp, claim = mp_gap(Q, Th, e); vals.append(gp / e**2)
    # vals = c2 + c3 e + c4 e^2 + ...  -> fit c2, c3, c4 exactly through 3 points then check with others
    M = mp.matrix([[1, e, e**2, e**3] for e in es[:4]]); c = mp.lu_solve(M, mp.matrix(vals[:4]))
    rel2 = abs(c[0] - claim) / claim
    worst_rel2 = max(worst_rel2, rel2)
    worst_c3 = max(worst_c3, abs(c[1]) / claim)
print(f'60-digit fits, n in 2..10, ||Q||_op = 1: max |c2 - claim|/claim = {mp.nstr(worst_rel2, 3)}; '
      f'max |c3|/claim = {mp.nstr(worst_c3, 4)}')
