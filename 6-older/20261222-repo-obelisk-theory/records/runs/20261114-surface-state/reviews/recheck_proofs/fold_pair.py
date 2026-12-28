# tracker #226. Recheck of the explicit pair after Proposition 8 (d = 2, radial), exact.
# A polynomial is a dict {(a, b): Fraction} for r^a D^b.  Radial in x in R^2: Laplacian of r^a is a^2 r^(a-2).
from fractions import Fraction as Fr

def P(terms):
    out = {}
    for c, a, b in terms:
        out[(a, b)] = out.get((a, b), 0) + Fr(c)
    return {k: v for k, v in out.items() if v != 0}

def add(*ps):
    out = {}
    for p in ps:
        for k, v in p.items():
            out[k] = out.get(k, 0) + v
    return {k: v for k, v in out.items() if v != 0}

def scale(p, s):
    return {k: v * s for k, v in p.items() if v * s != 0}

def mul(p, q):
    out = {}
    for (a, b), v in p.items():
        for (c, d), w in q.items():
            out[(a + c, b + d)] = out.get((a + c, b + d), 0) + v * w
    return {k: v for k, v in out.items() if v != 0}

def dD(p):
    return {(a, b - 1): v * b for (a, b), v in p.items() if b > 0}

def dr(p):
    return {(a - 1, b): v * a for (a, b), v in p.items() if a > 0}

def lap_x(p):   # radial Laplacian in two dimensions
    out = {}
    for (a, b), v in p.items():
        if a >= 2:
            out[(a - 2, b)] = out.get((a - 2, b), 0) + v * a * a
        elif a == 1:
            raise ValueError("odd power of r: not smooth in x")
    return {k: v for k, v in out.items() if v != 0}

def subst_D_eq_r(p):     # D -> r
    out = {}
    for (a, b), v in p.items():
        out[(a + b, 0)] = out.get((a + b, 0), 0) + v
    return {k: v for k, v in out.items() if v != 0}

def subst_D_eq_1(p):
    out = {}
    for (a, b), v in p.items():
        out[(a, 0)] = out.get((a, 0), 0) + v
    return {k: v for k, v in out.items() if v != 0}

def col_int(p):          # integral from D = r to D = 1
    F = {(a, b + 1): v / (b + 1) for (a, b), v in p.items()}
    return add(subst_D_eq_1(F), scale(subst_D_eq_r(F), -1))

delta = P([(8, 0, 3), (60, 0, 4), (-162, 0, 5), (91, 0, 6),
           (24, 2, 1), (-216, 2, 2), (396, 2, 3), (-195, 2, 4),
           (60, 4, 0), (-138, 4, 1), (69, 4, 2), (3, 6, 0)])

one_minus_r = P([(1, 0, 0), (-1, 1, 0)])
def pw(p, k):
    out = {(0, 0): Fr(1)}
    for _ in range(k):
        out = mul(out, p)
    return out

print("only even powers of r (smooth in x):", all(a % 2 == 0 for (a, b) in delta))
print("column sums vanish:", col_int(delta) == {})
print("normal derivative on slanted surface (d_r - d_D at D = r) vanishes:",
      subst_D_eq_r(add(dr(delta), scale(dD(delta), -1))) == {})
print("normal derivative on flat face (d_D at D = 1) vanishes:", subst_D_eq_1(dD(delta)) == {})
target_c = scale(mul(P([(1, 3, 0)]), pw(one_minus_r, 3)), 32)
print("on the slanted surface delta = 32 r^3 (1-r)^3:", subst_D_eq_r(delta) == target_c)
# rate of the fold computed directly: (1/2) * integral_r^1 (Lap_x + d_D^2) delta dD
direct = scale(col_int(add(lap_x(delta), dD(dD(delta)))), Fr(1, 2))
claim = scale(mul(mul(P([(1, 2, 0)]), pw(one_minus_r, 2)), P([(4, 0, 0), (-7, 1, 0)])), 16)
print("direct fold-rate difference = 16 r^2 (1-r)^2 (4 - 7r):", direct == claim)
print("direct fold-rate difference, coefficients:", sorted(direct.items()))
# also through Proposition 8's right-hand side: (1/2) div(c x/|x|) = (1/2)(c' + c/r) in d = 2
c = subst_D_eq_r(delta)
cp = dr(c)
c_over_r = {(a - 1, b): v for (a, b), v in c.items()}
via8 = scale(add(cp, c_over_r), Fr(1, 2))
print("Proposition 8's surface term gives the same:", via8 == claim)
# nonzero for some 0 < r < 1: value at r = 1/2
val = sum(v * Fr(1, 2) ** a for (a, b), v in claim.items())
print("value at r = 1/2:", val)
