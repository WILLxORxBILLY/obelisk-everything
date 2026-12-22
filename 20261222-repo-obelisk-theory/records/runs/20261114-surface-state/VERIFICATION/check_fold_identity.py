"""Statement S10: the exact law of the folded density (each vertical column of the cone summed).

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics; adopts nothing.

The identity behind S10, for a density rho depending on the distance r from the centre line and
the depth D below the top point, in d horizontal dimensions (d = 1 a flat slice, d = 2 the cone):

    integral_{D=r}^{1} (rho_rr + (d-1)/r rho_r + rho_DD) dD
        = sigma'' + (d-1)/r sigma' + c' + (d-1)/r c + rho_D(r,1) + (rho_r - rho_D)(r,r),

with sigma(r) = integral_{r}^{1} rho(r,D) dD (the fold) and c(r) = rho(r,r) (the density on the
slanted surface).  It is checked exactly, on random polynomials with rational coefficients, after
multiplying through by r.  A float check covers a density that is not the same all round the axis.

Run:  python -B check_fold_identity.py
"""
import random
import sys
from fractions import Fraction as F

import numpy as np

from lattice import Tally

random.seed(20261114)


# ---- polynomials in (r, D) as {(a, b): coefficient}, and in r alone as {a: coefficient} ----

def padd(p, q, s=1):
    out = dict(p)
    for k, v in q.items():
        out[k] = out.get(k, 0) + s * v
    return {k: v for k, v in out.items() if v != 0}


def d_r(p):
    return {(a - 1, b): v * a for (a, b), v in p.items() if a > 0}


def d_D(p):
    return {(a, b - 1): v * b for (a, b), v in p.items() if b > 0}


def times_r(p):
    return {(a + 1, b): v for (a, b), v in p.items()}


def int_D_r_to_1(p):
    """integral over D from r to 1; a polynomial in r alone."""
    out = {}
    for (a, b), v in p.items():
        out[a] = out.get(a, 0) + v / (b + 1)
        out[a + b + 1] = out.get(a + b + 1, 0) - v / (b + 1)
    return {k: v for k, v in out.items() if v != 0}


def at_D_equals_r(p):
    out = {}
    for (a, b), v in p.items():
        out[a + b] = out.get(a + b, 0) + v
    return {k: v for k, v in out.items() if v != 0}


def at_D_equals_1(p):
    out = {}
    for (a, b), v in p.items():
        out[a] = out.get(a, 0) + v
    return {k: v for k, v in out.items() if v != 0}


def d1(p):
    return {a - 1: v * a for a, v in p.items() if a > 0}


def t1(p):
    return {a + 1: v for a, v in p.items()}


def add1(*ps, signs=None):
    out = {}
    signs = signs or [1] * len(ps)
    for p, s in zip(ps, signs):
        for k, v in p.items():
            out[k] = out.get(k, 0) + s * v
    return {k: v for k, v in out.items() if v != 0}


def identity_holds(rho, d, error=None):
    """r x (left side) == r x (right side), exactly."""
    lap = padd(padd(times_r(d_r(d_r(rho))), {k: v * (d - 1) for k, v in d_r(rho).items()}), times_r(d_D(d_D(rho))))
    left = int_D_r_to_1(lap)
    sigma = int_D_r_to_1(rho)
    c = at_D_equals_r(rho)
    cs = -1 if error == 'trace_sign' else 1
    right = add1(t1(d1(d1(sigma))), {k: v * (d - 1) for k, v in d1(sigma).items()},
                 {k: cs * v for k, v in t1(d1(c)).items()}, {k: cs * v * (d - 1) for k, v in c.items()},
                 t1(at_D_equals_1(d_D(rho))),
                 t1(at_D_equals_r(padd(d_r(rho), d_D(rho), -1 if error != 'normal_sign' else 1))))
    return left == right


def random_poly(deg, even_in_r):
    p = {}
    for a in range(deg + 1):
        for b in range(deg + 1 - a):
            if even_in_r and a % 2:
                continue
            if random.random() < 0.7:
                p[(a, b)] = F(random.randint(-9, 9), random.randint(1, 5))
    return {k: v for k, v in p.items() if v != 0}


def main():
    T = Tally("check_fold_identity")
    print("S10 the fold of a density on the cone")
    for d in (1, 2, 3):
        ok = True
        for trial in range(60):
            ok &= identity_holds(random_poly(random.randint(1, 7), even_in_r=(d > 1)), d)
        T.check(f"S10 identity, d={d}: exact on 60 random polynomials (degree up to 7)", ok)
    caught_t = caught_n = False
    for trial in range(20):
        rho = random_poly(5, True)
        caught_t |= not identity_holds(rho, 2, 'trace_sign')
        caught_n |= not identity_holds(rho, 2, 'normal_sign')
    T.planted("S10 identity with the sign of the surface-density term reversed", not caught_t)
    T.planted("S10 identity with (rho_r + rho_D) in place of (rho_r - rho_D) on the slanted surface", not caught_n)

    # an explicit pair with the same fold and different rates (d = 2): rho and rho + delta
    delta = {(0, 3): F(8), (0, 4): F(60), (0, 5): F(-162), (0, 6): F(91),
             (2, 1): F(24), (2, 2): F(-216), (2, 3): F(396), (2, 4): F(-195),
             (4, 0): F(60), (4, 1): F(-138), (4, 2): F(69), (6, 0): F(3)}
    zero_columns = int_D_r_to_1(delta) == {}
    flat_face = at_D_equals_1(d_D(delta)) == {}
    slanted = at_D_equals_r(padd(d_r(delta), d_D(delta), -1)) == {}
    lap = padd(padd(times_r(d_r(d_r(delta))), d_r(delta)), times_r(d_D(d_D(delta))))        # r x Laplacian, d = 2
    rate = int_D_r_to_1(lap)                                                                # r x (twice the fold's rate)
    want = {3: F(128), 4: F(-480), 5: F(576), 6: F(-224)}                                   # r x 32 r^2 (1-r)^2 (4-7r)
    surface = at_D_equals_r(delta) == {3: F(32), 4: F(-96), 5: F(96), 6: F(-32)}            # c = 32 r^3 (1-r)^3
    T.check("S10 witness (exact): the polynomial delta has zero column sums, zero normal derivative on the cone and on "
            "the flat face, surface density 32 r^3 (1-r)^3, and changes the fold's rate by 16 r^2 (1-r)^2 (4-7r): "
            "two densities with one fold and different rates", zero_columns and flat_face and slanted and surface and rate == want)
    bad = dict(delta)
    bad[(6, 0)] = F(4)
    T.planted("S10 witness with one coefficient altered",
              int_D_r_to_1(bad) == {} and at_D_equals_r(padd(d_r(bad), d_D(bad), -1)) == {})

    # a density that is not the same all round the axis (d = 2), by finite differences
    rng = np.random.default_rng(3)
    coef = rng.normal(size=(4, 4, 4))

    def rho(x, y, D):
        return sum(coef[a, b, c] * x ** a * y ** b * D ** c for a in range(4) for b in range(4) for c in range(4))

    def lap3(x, y, D, h=1e-3):
        return ((rho(x + h, y, D) + rho(x - h, y, D) + rho(x, y + h, D) + rho(x, y - h, D) + rho(x, y, D + h) + rho(x, y, D - h)
                 - 6 * rho(x, y, D)) / h ** 2)

    gx, gw = np.polynomial.legendre.leggauss(12)

    def col(fn, x, y):
        r = np.hypot(x, y)
        D = 0.5 * (1 - r) * gx + 0.5 * (1 + r)
        return 0.5 * (1 - r) * np.sum(gw * np.array([fn(x, y, t) for t in D]))

    def sigma(x, y):
        return col(rho, x, y)

    def flux_div(x, y, h=1e-4):
        def vec(x, y):
            r = np.hypot(x, y)
            cc = rho(x, y, r)
            return cc * x / r, cc * y / r
        return (vec(x + h, y)[0] - vec(x - h, y)[0] + vec(x, y + h)[1] - vec(x, y - h)[1]) / (2 * h)

    worst = 0.0
    for _ in range(12):
        ang = rng.uniform(0, 2 * np.pi)
        r = rng.uniform(0.2, 0.7)
        x, y = r * np.cos(ang), r * np.sin(ang)
        h = 2e-4
        lap_sigma = (sigma(x + h, y) + sigma(x - h, y) + sigma(x, y + h) + sigma(x, y - h) - 4 * sigma(x, y)) / h ** 2
        left = col(lap3, x, y)
        hh = 1e-5
        rho_D_top = (rho(x, y, 1 + hh) - rho(x, y, 1 - hh)) / (2 * hh)
        rho_D_s = (rho(x, y, r + hh) - rho(x, y, r - hh)) / (2 * hh)
        rho_r_s = (rho(x + hh * x / r, y + hh * y / r, r) - rho(x - hh * x / r, y - hh * y / r, r)) / (2 * hh)
        right = lap_sigma + flux_div(x, y) + rho_D_top + rho_r_s - rho_D_s
        worst = max(worst, abs(left - right) / (1 + abs(left)))
    T.check(f"S10 identity, d=2, density not the same all round the axis: 12 points, largest relative gap {worst:.1e} "
            f"(finite differences; tolerance 1e-5)", worst < 1e-5)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
