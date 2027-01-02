"""S10: the column-integral identity, exactly, on random polynomials (tracker #226).
Polynomials are dicts {(px, pD): Fraction}; px may be negative (Laurent in r for d = 2)."""
import random
from fractions import Fraction as F

def add(*ps):
    r = {}
    for c, p in ps:
        for k, v in p.items():
            r[k] = r.get(k, F(0)) + c * v
    return {k: v for k, v in r.items() if v != 0}
def dx(p): return {(a - 1, b): v * a for (a, b), v in p.items() if a != 0}
def dD(p): return {(a, b - 1): v * b for (a, b), v in p.items() if b != 0}
def mulx(p, k=1): return {(a + k, b): v for (a, b), v in p.items()}
def subD(p, val_sign):  # D -> sign*x  (gives a polynomial in x only; key (a, 0))
    r = {}
    for (a, b), v in p.items():
        r[(a + b, 0)] = r.get((a + b, 0), F(0)) + v * (val_sign ** b)
    return {k: v for k, v in r.items() if v != 0}
def subD1(p):
    r = {}
    for (a, b), v in p.items(): r[(a, 0)] = r.get((a, 0), F(0)) + v
    return {k: v for k, v in r.items() if v != 0}
def intD(p, sign):  # integral from D = sign*x to 1 of p dD
    prim = {(a, b + 1): v / (b + 1) for (a, b), v in p.items()}
    return add((1, subD1(prim)), (-1, subD(prim, sign)))

def rand_poly(rng, deg, even_x=False):
    p = {}
    for a in range(deg + 1):
        if even_x and a % 2: continue
        for b in range(deg + 1 - a):
            if rng.random() < 0.7:
                p[(a, b)] = F(rng.randint(-9, 9), rng.randint(1, 5))
    return {k: v for k, v in p.items() if v != 0}

def check_d1(rho, sign):
    # x on the side sign (x > 0: sign = +1, |x| = x, xhat = +1 ; x < 0: |x| = -x, xhat = -1)
    lhs = intD(add((1, dx(dx(rho))), (1, dD(dD(rho)))), sign)
    sig = intD(rho, sign)
    c = subD(rho, sign)
    rhs = add((1, dx(dx(sig))), (sign, dx(c)), (1, subD1(dD(rho))),
              (sign, subD(dx(rho), sign)), (-1, subD(dD(rho), sign)))
    return add((1, lhs), (-1, rhs)) == {}

def check_d2_axi(rho):
    # rho polynomial in r (even powers only = polynomial in r^2) and D ; r > 0
    lap = lambda p: add((1, dx(dx(p))), (1, mulx(dx(p), -1)))
    lhs = intD(add((1, lap(rho)), (1, dD(dD(rho)))), 1)
    sig = intD(rho, 1)
    c = subD(rho, 1)
    div_c = mulx(dx(mulx(c, 1)), -1)  # (1/r) d/dr (r c)
    rhs = add((1, lap(sig)), (1, div_c), (1, subD1(dD(rho))), (1, subD(dx(rho), 1)), (-1, subD(dD(rho), 1)))
    return add((1, lhs), (-1, rhs)) == {}

def check_wrong_signs(rho):
    """Planted variants that must fail: flip each boundary term's sign."""
    lap = lambda p: add((1, dx(dx(p))), (1, mulx(dx(p), -1)))
    lhs = intD(add((1, lap(rho)), (1, dD(dD(rho)))), 1)
    sig = intD(rho, 1); c = subD(rho, 1); div_c = mulx(dx(mulx(c, 1)), -1)
    out = []
    for s1, s2, s3 in [(-1, 1, 1), (1, -1, 1), (1, 1, -1)]:
        rhs = add((1, lap(sig)), (s1, div_c), (s2, subD1(dD(rho))), (s3, subD(dx(rho), 1)), (-s3, subD(dD(rho), 1)))
        out.append(add((1, lhs), (-1, rhs)) == {})
    return out

if __name__ == '__main__':
    rng = random.Random(10)
    ok1 = all(check_d1(rand_poly(rng, rng.randint(1, 7)), s) for _ in range(300) for s in (1, -1))
    ok2 = all(check_d2_axi(rand_poly(rng, rng.randint(1, 8), even_x=True)) for _ in range(300))
    planted = [check_wrong_signs(rand_poly(rng, 6, even_x=True)) for _ in range(50)]
    print('S10 identity, d=1 both sides of 0, 300 random polynomials:', ok1)
    print('S10 identity, d=2 axisymmetric, 300 random polynomials in r^2 and D:', ok2)
    print('S10 planted sign flips caught (each must be False):', all(not any(p) for p in planted))
