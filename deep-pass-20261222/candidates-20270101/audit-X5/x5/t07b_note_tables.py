"""Reproduce the coordinating lane's two Bernstein tables exactly (F(1) bidegree (4,3) x36; F(2-p) bidegree (5,3) x30)."""
import sympy as sp
p, q, a, r = sp.symbols('p q a r')
s = p + q; t = p * q; delta = s - s**2 + 2 * t
F = sp.expand(2 * (a * (s - t) + 4 * t - s**2 - t**2) - delta * a * (a + s + t))
def bern(poly, d, e):
    P_ = sp.Poly(sp.expand(poly), p, r)
    c = [[sp.Integer(0)] * (e + 1) for _ in range(d + 1)]
    for (h, k), coef in P_.terms():
        for i in range(h, d + 1):
            for j in range(k, e + 1):
                c[i][j] += coef * sp.binomial(i, h) * sp.binomial(j, k) / (sp.binomial(d, h) * sp.binomial(e, k))
    return c
F1 = sp.expand(F.subs(a, 1).subs(q, p * r)); F2 = sp.expand(F.subs(a, 2 - p).subs(q, p * r))
c1 = bern(F1, 4, 3); c2 = bern(F2, 5, 3)
print('F(1), bidegree (4,3), x36:'); [print('  ', [sp.nsimplify(36 * x) for x in row]) for row in c1]
print('F(2-p), bidegree (5,3), x30:'); [print('  ', [sp.nsimplify(30 * x) for x in row]) for row in c2]
note1 = [[0,0,0,0],[9,12,15,18],[6,12,14,12],[0,9,6,0],[0,24,0,0]]
note2 = [[0,0,0,0],[0,0,0,0],[6,4,2,0],[12,9,3,0],[12,16,6,12],[0,20,0,0]]
print('matches note table F(1):', all(36 * c1[i][j] == note1[i][j] for i in range(5) for j in range(4)))
print('matches note table F(2-p):', all(30 * c2[i][j] == note2[i][j] for i in range(6) for j in range(4)))
