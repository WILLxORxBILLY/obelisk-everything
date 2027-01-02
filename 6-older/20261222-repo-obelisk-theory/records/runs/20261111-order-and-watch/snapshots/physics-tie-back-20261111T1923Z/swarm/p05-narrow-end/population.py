"""Arrival profiles from a whole population of places, per unit height, per unit surface, and
in the cap near A, under the four media: S3 alone, S3 + removal S6(a), S3 + smearing S6(b),
spreading beam 3(d).

Population: places fill the region outside the cone with 0 <= h <= 1, 1-h < r <= R, uniformly
per unit volume (volume element 2 pi r dr dh), each emitting 1 per unit volume, half per arm.
By rotational symmetry, arriving per unit surface at height h' = T(h') / (2 pi (1 - h')),
the brief's measure (true area carries an extra constant factor sqrt 2 that cancels in ratios).
Rays/walkers that do not reach the lateral surface 'land on nothing' and are reported.

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> population.py
"""
import numpy as np
from walk import landing_distribution

RNG = np.random.default_rng(7)
NB = 20                       # height bins of width 0.05
EDGES = np.linspace(0, 1, NB + 1)
MID = 0.5 * (EDGES[:-1] + EDGES[1:])
EPS = 0.1


def s3_profile(R, gamma=0.0):
    """Exact (quadrature) per-unit-height arrival T(h') for S3, optionally with removal."""
    D = 1 - MID
    T = np.zeros(NB)
    for i, Di in enumerate(D):
        r = np.linspace(Di, R, 4001)
        across = np.trapezoid(2 * np.pi * r * np.exp(-gamma * (r - Di)), r) / 2
        s = np.linspace(0, Di, 2001)            # s = h - h' = departure of the down arm
        down = 2 * np.pi * Di * np.trapezoid(np.exp(-gamma * s), s) / 2 if Di <= R else 0.0
        T[i] = across + down
    return T


def smear_profile(R, N=80, lam=10.0):
    """Lattice S6(b): places on cell centres, weight 2 pi r / N^2, switching chance a = lam/N."""
    a = lam / N
    T = np.zeros(NB)
    cache = {}
    nothing = 0.0
    total = 0.0
    for i in range(1, int(R * N) + 1):
        r = i / N
        for j in range(0, N + 1):
            h = j / N
            n = i + j - N               # departure in cells
            if n <= 0:
                continue
            w = 2 * np.pi * r / N**2
            total += w
            if n not in cache:
                cache[n] = landing_distribution(n, a)
            p = cache[n]
            land = h - np.arange(n + 1) / N
            ok = land >= -1e-12
            nothing += w * p[~ok].sum()
            idx = np.clip(np.searchsorted(EDGES, land[ok], side="right") - 1, 0, NB - 1)
            np.add.at(T, idx, w * p[ok] * N / 1.0 / (N * (EDGES[1] - EDGES[0])))
    return T, nothing / total


def sample_places(m, R):
    out = []
    while sum(len(o) for o in out) < m:
        r = R * np.sqrt(RNG.uniform(0, 1, 4 * m))     # uniform per area in the disc of radius R
        h = RNG.uniform(0, 1, 4 * m)
        keep = r > 1 - h
        out.append(np.c_[r[keep], h[keep]])
    P = np.vstack(out)[:m]
    return P[:, 0], P[:, 1]


def land_many(px, pz, V):
    py = np.zeros_like(px)
    vx, vy, vz = V[:, 0], V[:, 1], V[:, 2]
    w0 = 1 - pz
    A = vx**2 + vy**2 - vz**2
    B = 2 * (px * vx + py * vy + w0 * vz)
    C = px**2 + py**2 - w0**2
    out = np.full(len(V), np.nan); best = np.full(len(V), np.inf)
    disc = B * B - 4 * A * C
    with np.errstate(invalid="ignore", divide="ignore"):
        sq = np.sqrt(np.where(disc >= 0, disc, np.nan))
        t1 = (-B - sq) / (2 * A); t2 = (-B + sq) / (2 * A)
    for t in (t1, t2):
        z = pz + t * vz; w = 1 - z
        ok = (t > 1e-12) & (w >= 0) & (w <= 1) & np.isfinite(t)
        upd = ok & (t < best); best[upd] = t[upd]; out[upd] = z[upd]
    return out


def dirs(axis, beta, n):
    axis = np.asarray(axis, float)
    c = RNG.uniform(np.cos(beta), 1.0, n); s = np.sqrt(1 - c * c)
    ph = RNG.uniform(0, 2 * np.pi, n)
    u = np.array([0, 1.0, 0]); v = np.cross(axis, u)
    return c[:, None] * axis + s[:, None] * (np.cos(ph)[:, None] * u + np.sin(ph)[:, None] * v)


def beam_profile(R, beta, m=2_000_000):
    r, h = sample_places(m, R)
    vol = np.pi * R**2 * 1 - np.pi / 3            # volume of the region (cylinder minus cone)
    w = vol / m
    T = np.zeros(NB); nothing = 0.0
    capd = []
    d = r + h - 1
    for axis in ([0, 0, -1.0], [-1.0, 0, 0]):
        z = land_many(r, h, dirs(axis, beta, m))
        ok = ~np.isnan(z)
        nothing += 0.5 * (~ok).mean()
        idx = np.clip(np.searchsorted(EDGES, z[ok], side="right") - 1, 0, NB - 1)
        np.add.at(T, idx, 0.5 * w / (EDGES[1] - EDGES[0]))
        capd.append(np.where(ok, z, -1) >= 1 - EPS)
    incap = 0.5 * capd[0] + 0.5 * capd[1]
    return T, nothing, d, incap


def report(name, T, extra=""):
    D = 1 - MID
    per_area = T / (2 * np.pi * D)
    mid = per_area[NB // 2]
    cap = T[MID >= 1 - EPS].sum() * (EDGES[1] - EDGES[0])
    base = T[MID <= EPS].sum() * (EDGES[1] - EDGES[0])
    print(f"{name:34s} cap total {cap:7.4f}  base-band total {base:7.4f}  "
          f"per-area: top bin/mid {per_area[-1]/mid:6.2f}, second-top/mid {per_area[-2]/mid:6.2f}, "
          f"base bin/mid {per_area[0]/mid:5.2f} {extra}")
    return per_area


def s3_cap_by_departure(R, dbins):
    """Fraction of emission landing in the cap, averaged over places with departure in a bin."""
    m = 2_000_000
    r, h = sample_places(m, R)
    d = r + h - 1
    incap = 0.5 * (h >= 1 - EPS) + 0.5 * ((1 - r) >= 1 - EPS) * (r <= 1)
    return [incap[(d >= a) & (d < b)].mean() for a, b in dbins], d, h, r


if __name__ == "__main__":
    for R in (1.0, 2.0):
        print(f"\n===== population with r <= R = {R} (0 <= h <= 1); eps = {EPS} =====")
        pa = {}
        pa["S3"] = report("S3 alone", s3_profile(R))
        for g in (2.0, 5.0):
            pa[f"rem{g}"] = report(f"S3 + removal gamma={g}", s3_profile(R, g))
        Ts, lost = smear_profile(R)
        pa["smear"] = report("S3 + smearing (lam=10/unit)", Ts, f"[nothing {lost:.3f}]")
        for beta in (0.05, 0.1, 0.2):
            Tb, lost, d, incap = beam_profile(R, beta)
            pa[f"beam{beta}"] = report(f"spreading beam beta={beta}", Tb, f"[nothing {lost:.3f}]")
        print("per unit surface profile (brief measure), bins of height, normalised to mid bin:")
        print("  h'   " + " ".join(f"{k:>9s}" for k in pa))
        for i in list(range(0, NB, 4)) + [NB - 2, NB - 1]:
            print(f" {MID[i]:5.3f} " + " ".join(f"{pa[k][i]/pa[k][NB//2]:9.3f}" for k in pa))
    # fraction of a place's emission that lands in the cap, by departure, R = 2
    print("\n===== fraction of emission landing in the cap (depth 0.1), by departure, R = 2 =====")
    dbins = [(0, .1), (.1, .25), (.25, .5), (.5, 1.0), (1.0, 2.0)]
    s3, d, h, r = s3_cap_by_departure(2.0, dbins)
    rows = {"S3": s3}
    for g in (2.0, 5.0):
        rows[f"S3+removal g={g}"] = [np.mean((0.5 * (h >= 1 - EPS) + 0.5 * ((1 - r) >= 1 - EPS) * (r <= 1))
                                              [(d >= a) & (d < b)] * np.exp(-g * d[(d >= a) & (d < b)]))
                                      for a, b in dbins]
    for beta in (0.1, 0.2):
        _, _, dB, incap = beam_profile(2.0, beta)
        rows[f"beam beta={beta}"] = [incap[(dB >= a) & (dB < b)].mean() for a, b in dbins]
    print(" departure bin   " + " ".join(f"{k:>18s}" for k in rows))
    for i, (a, b) in enumerate(dbins):
        print(f" [{a:4.2f},{b:4.2f})    " + " ".join(f"{rows[k][i]:18.5f}" for k in rows))
