"""Continuum and leading-order reference values for Experiment 2 (fold residual), computed before the run.

Pair coordinates on T = {0 < x <= y <= 1}: exterior sheet radius y, depth x; mirrored interior radius x,
depth y. Generator (unit diffusivity, the repository's convention) on sector m:
    L_E = Lap + (1/y) d_y - m^2/y^2,    L_I = Lap + (1/x) d_x - m^2/x^2.
Amplitude split (seat-06 T1, seat-12 classification): beta = (1-alpha)/alpha = sqrt(w_I/w_E) = sqrt(x/y);
Lambda(p) = alpha delta_E(p) + (1-alpha) delta_I(p),  alpha = 1/(1+beta).
Rogers-Pitman residual   R h = L_E(beta h) - beta L_I h  =  beta (m^2 - 1/4)(1/x^2 - 1/y^2) h   (bulk).
Lambda-weighted residual eps(h) = alpha R h  (= -Lambda L f for the kernel element f = (-beta h, h)).

Leading-order discrete facts on the frozen equal-half sector host (derived by Taylor expansion of the
stencil; MINE, to be tested): in the bulk, n^2 R has entries
    diagonal   beta m^2 (1/x^2 - 1/y^2)
    y-neighbours  beta/(8 y^2) each,   x-neighbours  -beta/(8 x^2) each      (O(1), not O(n^2))
so  rough (checkerboard) data:  eps(h3) -> (-1)^(a+b) alpha beta (m^2 + 1/4)(1/x^2 - 1/y^2),
    row l1 norm  -> alpha beta [1/(4y^2) + 1/(4x^2) + m^2 |1/x^2 - 1/y^2|],
    at m = 1/2:  eps(1) = alpha beta n^-2 (15/(64 y^4) - 5/(64 x^4)) + O(n^-4).
Boundary rows (h = 1):
    Gamma (a = b):            eps = -n/y - 3/(16 n y^3)                      (every m)
    apex plane / axis (a = 0): eps ~ alpha n^2 beta [(sqrt3 - 1) + 4 m^2 + (1/4 - m^2)/yhat^2],
                               beta = (2 yhat)^-1/2, yhat = n y          -> n^1.5 (sqrt3-1+4m^2)/sqrt(2y)
    outer wall / base (b = n-1): eps ~ alpha beta [n/2 + 3/8 + (m^2 - 1/4)(1/x^2 - 1)],  beta = sqrt(x)
Usage: python -I -B fold_reference.py > fold_reference.txt
"""
import math

import numpy as np


def core_mask(x, y):
    return (x >= 1 / 8) & (y <= 7 / 8) & (y - x >= 1 / 8)


def main():
    n = 4096
    c = (np.arange(n) + 0.5) / n
    X, Y = np.meshgrid(c, c, indexing="ij")
    M = core_mask(X, Y)
    x, y = X[M], Y[M]
    beta = np.sqrt(x / y)
    alpha = 1 / (1 + beta)
    ab = alpha * beta
    V = 1 / x ** 2 - 1 / y ** 2
    h2 = np.cos(np.pi * x) * np.cos(np.pi * y)
    print("# Experiment 2 bulk-core B = {x >= 1/8, y <= 7/8, y - x >= 1/8}; limits of the address-uniform")
    print("# max and RMS (evaluated on bin centres of a 4096 grid; continuum to about 4 digits)")
    for m2, name in ((0.0, "0"), (0.25, "1/2"), (2.25, "3/2")):
        e1 = ab * (m2 - 0.25) * V
        e2 = e1 * h2
        e3 = ab * (m2 + 0.25) * V
        l1 = ab * (1 / (4 * y ** 2) + 1 / (4 * x ** 2) + m2 * np.abs(V))
        for lab, e in (("eps(h1=1)", e1), ("eps(h2=cos cos)", e2), ("|eps(h3=checker)|", e3),
                       ("row l1 of n^2 D_alpha R", l1)):
            print(f"m={name:>3}  {lab:<26} max|.| {np.abs(e).max():.5f}   RMS {np.sqrt((e ** 2).mean()):.5f}")
    e = ab * (15 / (64 * y ** 4) - 5 / (64 * x ** 4))
    print(f"m=1/2  n^2 * eps(h1) leading coefficient: max|.| {np.abs(e).max():.3f}   RMS {np.sqrt((e**2).mean()):.3f}")
    print("# boundary-core leading coefficients (h1 = 1), core = middle half of the boundary, [1/4, 3/4]")
    print("Gamma-core: max|eps| ~ n / y_min = 4 n (every m)")
    for m2, name in ((0.0, "0"), (0.25, "1/2"), (2.25, "3/2")):
        print(f"apex-plane/axis-core m={name}: max|eps| ~ sqrt(2) (sqrt3 - 1 + 4 m^2) n^1.5 = "
              f"{math.sqrt(2) * (math.sqrt(3) - 1 + 4 * m2):.4f} n^1.5")
    b = math.sqrt(0.75)
    print(f"outer-wall/base-core: max|eps| ~ alpha beta n/2 at x = 3/4 = {b / (1 + b) / 2:.4f} n (every m)")


if __name__ == "__main__":
    main()
