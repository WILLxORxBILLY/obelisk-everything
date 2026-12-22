# SPDX-License-Identifier: MIT
"""Round 9 check: the supporting-plane inequality (2) and the expansion identity in the
reach-monotonicity proof, tested numerically on the repo's teardrop fan.

Coordinates as in the paste: A at the origin, t = depth (downward), C = {t >= |u|},
K = C ∩ {t <= 1}, D = fan(p) = Cdir{p} (polar.in_fan_of), E = D ∩ ball(R), H = conv(K ∪ E).

(a) Expansion identity: h x - |x|^2 n = lam W_f + (1 - lam) V, for random consistent data.
(b) Inequality (2) on H itself: for random non-vertical normals n, take h = max(h_K, h_E),
    the rim contact b, the E-contact f (argmax over sampled fan directions, refined), and
    x on the segment [b, f] outside C; test h x - |x|^2 n ∈ C.
(c) Why the slab clip does not matter: every below-floor point of E lies in C when R < sqrt 2.
Run: python3 records/runs/20261022-pplx-triage/check_round_9.py
"""
import math
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)
from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import in_fan_of  # noqa: E402

rng = random.Random(9)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def norm(a):
    return math.sqrt(dot(a, a))


def in_C(w, tol=1e-9):
    return w[2] >= math.hypot(w[0], w[1]) - tol


# (a) expansion identity with random consistent data: n = (1,0,m), b = (1,0,1), h = 1+m,
#     f any point with |f| = R and n·f = h (so f is on the plane), lam in [0,1].
worst = 0.0
for _ in range(2000):
    m = rng.uniform(-0.99, 0.99)
    R = rng.uniform(0.3, 1.41)
    h = 1 + m
    n = (1.0, 0.0, m)
    # f on the sphere |f| = R and plane n·f = h: pick a random point of that circle if it exists
    nn = norm(n)
    dist_plane = h / nn
    if dist_plane >= R:
        continue
    rad = math.sqrt(R * R - dist_plane ** 2)
    nhat = tuple(c / nn for c in n)
    e1 = (-nhat[2], 0.0, nhat[0])  # orthogonal to nhat
    e2 = (0.0, 1.0, 0.0)
    ph = rng.uniform(0, 2 * math.pi)
    f = tuple(dist_plane * nhat[i] + rad * (math.cos(ph) * e1[i] + math.sin(ph) * e2[i]) for i in range(3))
    b = (1.0, 0.0, 1.0)
    lam = rng.random()
    x = tuple((1 - lam) * b[i] + lam * f[i] for i in range(3))
    L = sum((b[i] - f[i]) ** 2 for i in range(3))
    W = tuple(h * f[i] - R * R * n[i] for i in range(3))
    V = (m - 1 + lam * L, 0.0, 1 - m + m * lam * L)
    lhs = tuple(h * x[i] - dot(x, x) * n[i] for i in range(3))
    rhs = tuple(lam * W[i] + (1 - lam) * V[i] for i in range(3))
    worst = max(worst, max(abs(lhs[i] - rhs[i]) for i in range(3)))
print(f"(a) expansion identity h x - |x|^2 n = lam W_f + (1-lam) V: worst residual {worst:.2e} over random data")

# (b) inequality (2) on the actual H(p) for the teardrop fan
def fan_dirs(p: Place, n_dirs):
    """Unit directions in D = fan(p): sample tilt/azimuth, keep those in_fan_of."""
    out = []
    psi_p = math.atan2(p.y, p.x)
    tilt_p = math.atan2(math.hypot(p.x, p.y), 1 - p.height)
    while len(out) < n_dirs:
        t = rng.uniform(0, tilt_p)
        psi = psi_p + rng.uniform(-math.pi, math.pi)
        d = (math.sin(t) * math.cos(psi), math.sin(t) * math.sin(psi), math.cos(t))
        if in_fan_of(d, p):
            out.append(d)
    return out


def refine_argmax(p: Place, n, d0, steps=300):
    """Local random search for the fan direction maximizing n·d."""
    best, bd = dot(n, d0), d0
    for k in range(steps):
        sc = 0.2 * (1 - k / steps) + 0.002
        cand = tuple(bd[i] + rng.gauss(0, sc) for i in range(3))
        nc = norm(cand)
        cand = tuple(c / nc for c in cand)
        if cand[2] > 0 and in_fan_of(cand, p):
            v = dot(n, cand)
            if v > best:
                best, bd = v, cand
    return best, bd


cells = [Place(0.25, 0.0, 0.875), Place(0.625, 0.0, 0.4375), Place(0.9, 0.0, 0.3), Place(0.8, 0.0, 0.4)]
for p in cells:
    R = math.sqrt(p.x ** 2 + p.y ** 2 + (1 - p.height) ** 2)
    dirs = fan_dirs(p, 3000)
    tested, fails, worst_slack = 0, 0, 1.0
    for _ in range(2000):
        # random normal with an outside (tilt > 45°) E-contact: bias n toward horizontal
        # normals near the cell's own direction give E-contacts outside C; mix with uniform ones
        if rng.random() < 0.7:
            az = math.atan2(p.y, p.x) + rng.gauss(0, 0.6)
            m = rng.uniform(-0.99, 0.95)
        else:
            az = rng.uniform(-math.pi, math.pi)
            m = rng.uniform(-0.95, 0.95)
        n = (math.cos(az), math.sin(az), m)
        # E contact
        v0, d0 = max((dot(n, d), d) for d in dirs)
        vmax, f_dir = refine_argmax(p, n, d0)
        f = tuple(R * c for c in f_dir)
        hE = R * vmax
        # K contact: rim point in direction of n_u (n non-vertical), value |n_u| + m; also apex 0 and base disc
        hK = max(0.0, math.hypot(n[0], n[1]) + m, m)  # m is the base-disc centre value, dominated
        h = max(hE, hK)
        if hE < hK - 1e-9:
            continue  # plane touches only K: no outside boundary point here
        b = (math.cos(az), math.sin(az), 1.0)
        if in_C(f):
            continue  # E contact inside C: face inside C, not an outside point
        # points of the face outside C: x on [b, f]; test (2) at several lam
        for lam in (0.0, 0.25, 0.5, 0.75, 1.0):
            x = tuple((1 - lam) * b[i] + lam * f[i] for i in range(3))
            if in_C(x, tol=-1e-9):
                continue
            w = tuple(h * x[i] - dot(x, x) * n[i] for i in range(3))
            slack = w[2] - math.hypot(w[0], w[1])
            tested += 1
            worst_slack = min(worst_slack, slack)
            if slack < -1e-6:
                fails += 1
    print(f"(b) p = ({p.x}, {p.y}, {p.height}), R = {R:.3f}: (2) tested at {tested} outside face points; "
          f"failures {fails}; smallest slack (t - |u| of h x - |x|^2 n) {worst_slack:+.4f}")

# (c) below-floor points of E are in C when R < sqrt2
print("(c) a point at distance <= R < sqrt2 with depth > 1 has horizontal radius < sqrt(2 - 1) = 1 < depth, so it lies in C;")
print("    hence the outside-C part of H is generated by K and E ∩ slab = Sec(p), and reaches in outside directions agree for H and V.")
