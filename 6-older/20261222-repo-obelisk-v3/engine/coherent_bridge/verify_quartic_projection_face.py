"""Exact margin on the projection face of the critical nine-filter Gram matrix."""

from itertools import combinations_with_replacement
from flint import fmpq_mpoly_ctx

from critical_quartic_completion import (
    Poly,
    R,
    defect,
    inv,
    mul,
    negative_probe,
    nodes,
    norm,
    overlap,
    star,
)


def verify():
    # v=(1,t)/sqrt(1+t^2), u=(t,-1)/sqrt(1+t^2).
    T = Poly([0, 1])
    N = 1 + T * T
    count = 0
    for y1, y2 in combinations_with_replacement(nodes, 2):
        y1, y2 = sorted([R(y1), R(y2)])
        c1, c2 = overlap(y1), overlap(y2)
        K = inv((1, y1 - y2))
        r1 = norm(c1)
        r2 = norm(c2)
        S = r1 + r2 * T * T
        # X=(1/N)[ T^2-1, -2TK ; -2T conj(K),1-T^2].
        d = (T * T - 1) * (r1 - r2 * T * T) - 4 * T * T * mul(mul(star(c1), K), c2)[0]
        lam = (T * T - 1) ** 2 + 4 * T * T * norm(K)
        D = defect(y1, 1, T * T, (T, 0)) + defect(y2, T * T, 1, (-T, 0))
        top = -(lam * (d + N * S / 3) + R(1, 12) * D * N**3)
        # denominator N^4. Compactify [0,infinity) via t=x/(1-x).
        co = top.coeffs()
        compact = sum(a * T**i * (1 - T) ** (8 - i) for i, a in enumerate(co))
        compact = compact((T + 1) / 2)
        probe = negative_probe(compact)
        if probe is not None:
            raise ArithmeticError((y1, y2, probe))
        count += 1
    print(f"Certified F9 <= -D/12 on all {count} node pairs, including repeated nodes.")


ring = fmpq_mpoly_ctx.get(("L", "N", "d"))
L, N, d = ring.gens()
S = L + 1 + N
Y = [L - 1 - N, L + 1 - N]


def two_level_polynomial(t, u):
    # u and t are homogeneous port amplitudes, v=(u,t), positive port=(t,-u).
    norm = t * t + u * u
    den = []
    c = []
    r = []
    dn = []
    for y, v, p in zip(Y, (u, t), (t, -u)):
        a = S**2 + 2 * (y + S) ** 2
        b = S**2 + 2 * (y - S) ** 2
        D = a * b
        den.append(D)
        c.append(mul((2 * S * S, y * S), (3 * S * S - 2 * y * y, -2 * S * y)))
        r.append(S * S * (4 * S * S + 2 * y * y))
        dn.append(
            norm * (S * S * (a + b) / 2 - D / 9)
            + v * p * S * S * (a - b)
            + (v * v - p * p) * 2 * (S * S - y * y) * (2 * y * y - S * S) / 3
        )
    K = S * S + 2 * (Y[0] - Y[1]) ** 2
    cross = mul(mul((c[0][0], -c[0][1]), (S * S, S * (Y[1] - Y[0]))), c[1])[0]
    lam = (t * t - u * u) ** 2 * K + 4 * t * t * u * u * S * S
    left = r[0] * den[1] * u * u
    right = r[1] * den[0] * t * t
    p = -lam * (
        (t * t - u * u) * (left - right) * K
        - 4 * t * t * u * u * cross
        + norm * (left + right) * K / 3
    )
    return p - (dn[0] * den[1] + dn[1] * den[0]) * norm**3 * K**2 / 16


def verify_arbitrary_pair():
    for t, u in ((1 + d, 1), (1, 1 + d)):
        coefficients = two_level_polynomial(t, u).coeffs()
        if len(coefficients) != 817 or min(coefficients) != R(63, 2):
            raise ArithmeticError("Two-level spacing certificate failed.")
    print("Certified F <= -D/16 on the entire ordered two-level spacing triangle.")


if __name__ == "__main__":
    verify_arbitrary_pair()
    verify()
