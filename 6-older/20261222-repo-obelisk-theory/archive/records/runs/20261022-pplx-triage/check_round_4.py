# SPDX-License-Identifier: MIT
"""Round 4 check: support function of conv(K ∪ {p}) equals max(h_K(u), <u, p>).

K is the repo's solid truncated cone (apex (0,0,1), base disc radius 1 at z = 0).
h_K(u) = max over K of <u, x>, attained at the apex or on the base rim, so
h_K(u) = max(u_z, |u_xy|). The check compares the formula against a brute-force
maximum over sampled points of the hull, for random directions and cells.
No obelisk import. Run:  python3 records/runs/20261022-pplx-triage/check_round_4.py
"""
import math
import random

rng = random.Random(11)


def h_cone(u):
    return max(u[2], math.hypot(u[0], u[1]))


def main():
    worst = 0.0
    for _ in range(200):
        h = rng.uniform(0.05, 0.95)
        r = (1 - h) + rng.uniform(0.01, 2.0)
        ph = rng.uniform(0, 2 * math.pi)
        p = (r * math.cos(ph), r * math.sin(ph), h)
        # random unit direction
        g = [rng.gauss(0, 1) for _ in range(3)]
        n = math.sqrt(sum(x * x for x in g))
        u = tuple(x / n for x in g)
        formula = max(h_cone(u), sum(u[i] * p[i] for i in range(3)))
        # brute force: max of <u, .> over the hull is attained at an extreme point:
        # the apex, the base rim, or p. Sample the rim finely and compare.
        best = max(u[2], sum(u[i] * p[i] for i in range(3)))
        for k in range(3600):
            a = 2 * math.pi * k / 3600
            best = max(best, u[0] * math.cos(a) + u[1] * math.sin(a))
        # also random interior points of the hull, which must not exceed the formula
        for _ in range(200):
            z = rng.uniform(0, 1)
            rad = (1 - z) * math.sqrt(rng.random())
            b = rng.uniform(0, 2 * math.pi)
            c = (rad * math.cos(b), rad * math.sin(b), z)
            mu = rng.random()
            w = tuple(mu * p[i] + (1 - mu) * c[i] for i in range(3))
            val = sum(u[i] * w[i] for i in range(3))
            worst = max(worst, val - formula)
        worst = max(worst, abs(best - formula))
    print(f"support-function formula max(h_K(u), <u,p>) vs brute force over 200 random (p, u):"
          f" largest discrepancy {worst:.2e} (rim sampled at 0.1 degree; expect ~1e-6)")


if __name__ == "__main__":
    main()
