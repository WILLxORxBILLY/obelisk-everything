"""Claim 7, first half: the coordinating lane's 2 x 2 theorem (1aa2273bc: FERMIONIC-DEFECT-STABILITY-II, section 2).
(a) num/den formulas (symbolic);  (b) F(a) = 2[a(s-t) + 4t - s^2 - t^2] - delta a (a + s + t) >= 0 on 1 <= a <= 2 - p, 0 <= q <= p <= 1:
    my own certificate (sympy: Bernstein coefficients recomputed, plus an independent dense rational grid);
(c) the domain: theirs is P + W^T W <= I (a <= 2 - p); ours (W = E Theta E) is a <= 1 + (1-p)(1-q): ours is inside;
(d) numerics of G >= delta/4 on their whole domain, and where the 2 x 2 minimizer over the admissible set sits."""
import sympy as sp, numpy as np, itertools
from fractions import Fraction
from common import *
from opt import g2_of_x, g2_min

p, q, a, r = sp.symbols('p q a r', nonnegative=True)
s = p + q; t = p * q; delta = s - s**2 + 2 * t
w2 = a - 1
# (a) direct determinants with P = diag(p, q), W = w J
W = sp.Matrix([[0, sp.sqrt(w2)], [-sp.sqrt(w2), 0]]); P = sp.diag(p, q); I = sp.eye(2); U = W - P
num_direct = sp.expand((I + W).det() * (I - U).det())
den_direct = sp.expand((I + U * U.T).det())
num = a * (a + s + t); den = a**2 + s**2 - 2 * t + t**2 + 2 * t * (a - 1)
print('(a) num - det(I+W)det(I-U) =', sp.simplify(num_direct - sp.expand(num)), '; den - det(I+UU^T) =', sp.simplify(den_direct - sp.expand(den)))
print('    delta - Tr(P - P^2) =', sp.simplify(delta - (p - p**2 + q - q**2)))

F = sp.expand(2 * (a * (s - t) + 4 * t - s**2 - t**2) - delta * a * (a + s + t))
print('(b) coefficient of a^2 in F:', sp.factor(F.coeff(a, 2)), '(<= 0, so F is concave in a)')

def bernstein_coeffs(poly, x, y, d, e):
    """Bernstein coefficients of poly(x, y) on [0,1]^2 in degree (d, e)."""
    P_ = sp.Poly(sp.expand(poly), x, y)
    c = [[sp.Integer(0)] * (e + 1) for _ in range(d + 1)]
    for (h, k), coef in P_.terms():
        assert h <= d and k <= e
        for i in range(h, d + 1):
            for j in range(k, e + 1):
                c[i][j] += coef * sp.binomial(i, h) * sp.binomial(j, k) / (sp.binomial(d, h) * sp.binomial(e, k))
    return c

for label, aval in (('F(1)', 1), ('F(2-p)', 2 - p)):
    Fa = sp.expand(F.subs(a, aval).subs(q, p * r))
    # F(1) and F(2-p) vanish at p = 0; divide out the largest power of p
    Pp = sp.Poly(Fa, p, r)
    mind = min(m[0] for m in Pp.monoms())
    Fd = sp.expand(Fa / p**mind)
    degp = sp.Poly(Fd, p, r).degree(p); degr = sp.Poly(Fd, p, r).degree(r)
    c = bernstein_coeffs(Fd, p, r, degp, degr)
    mn = min(min(row) for row in c)
    print(f'(b) {label} = p^{mind} * poly of bidegree ({degp},{degr}) in (p, r = q/p); least Bernstein coefficient = {mn}; all >= 0: {mn >= 0}')
    # compare with the note's tables (scaled by 36 and 30, rows = p power)
    scale = 36 if label == 'F(1)' else 30
    print('    scaled table (rows p, cols r):', [[sp.nsimplify(x * scale) for x in row] for row in c])

# independent dense rational grid for F(a) on the full domain (a in [1, 2-p]) -- exact arithmetic
Ff = sp.lambdify((p, q, a), F, 'math')
worst = None
N = 40
for i in range(N + 1):
    pv = Fraction(i, N)
    for j in range(i + 1):
        qv = Fraction(j, N)
        for k in range(N + 1):
            av = 1 + (1 - pv) * Fraction(k, N)
            sv = pv + qv; tv = pv * qv; dv = sv - sv * sv + 2 * tv
            Fv = 2 * (av * (sv - tv) + 4 * tv - sv * sv - tv * tv) - dv * av * (av + sv + tv)
            if worst is None or Fv < worst[0]:
                worst = (Fv, pv, qv, av)
print(f'(b) exact rational grid 41x41x41 on 0<=q<=p<=1, 1<=a<=2-p: least F = {worst[0]} at p={worst[1]}, q={worst[2]}, a={worst[3]}')

# (c) domain comparison
print('(c) admissible (ours): w^2 <= (1-p)(1-q);  theirs: w^2 <= 1 - max(p,q);  (1-p)(1-q) <= 1 - p for p >= q: ours is inside theirs.')

# (d) numerics on their whole domain, and the 2x2 minimizer on ours
rng = np.random.default_rng(190107)
worst_theirs = np.inf
for trial in range(200000):
    pv, qv = np.sort(rng.uniform(0, 1, 2) ** rng.choice([1, 0.2, 5]))[::-1]
    x = rng.uniform(0, 1 - pv)
    dl = pv - pv**2 + qv - qv**2
    if dl < 1e-12: continue
    worst_theirs = min(worst_theirs, g2_of_x(pv, qv, x) / (dl / 4))
print(f'(d) 200000 samples on the larger domain a <= 2 - p: least G/(delta/4) = {worst_theirs:.6f}')
cnt = {'x=0': 0, 'x=xmax (theta=1)': 0, 'interior': 0}
minr = np.inf; arg = None
for pv in np.linspace(0.001, 0.999, 300):
    for qv in np.linspace(0.001, 0.999, 300):
        v, x = g2_min(pv, qv); xmax = (1 - pv) * (1 - qv)
        key = 'x=0' if x == 0 else ('x=xmax (theta=1)' if x == xmax else 'interior')
        cnt[key] += 1
        rr = v / ((pv - pv**2 + qv - qv**2) / 4)
        if rr < minr: minr, arg = rr, (pv, qv, x, xmax)
print(f'(d) where the 2x2 minimum over the admissible set sits (300x300 grid): {cnt}; least ratio on grid {minr:.6f} at p,q,x,xmax = {np.round(arg, 4)}')
