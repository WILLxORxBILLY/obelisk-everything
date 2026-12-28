# SPDX-License-Identifier: MIT
"""Timing and validation measurements for PROTOCOL.md §5.2, §8 and the predictions of §7.

Usage: /usr/bin/python3 -u timing.py CACHE_0.01.json CACHE_0.02.json  (a few minutes, one process)
Output: timing-output.txt (committed). Seeds 0-299 (C, D, F) overlap the run's default stratum
(seeds 0-199) on purpose, and 950-989 (B); noise from random.Random(900..905). No decision is formed
and no error rate is computed on any noisy record (PROTOCOL §12).
"""
import math
import os
import random
import statistics
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lik  # noqa: E402
from obelisk.flow import FlowCell, FlowSetting, run  # noqa: E402
from obelisk.worlds.flow_world import _start, generate_flow_world  # noqa: E402

T0 = time.time()
DRW = lik.DRAWINGS
fine = lik.SectorCache.load(sys.argv[1])
coarse = lik.SectorCache.load(sys.argv[2])
M_fine, M_coarse, M_exact = lik.Model(fine), lik.Model(coarse), lik.Model(None)


def pkg_end(xyz, d, dt=None, speed_law="gradient", to_landing=False):
    """The package's own run from a (projected) place; returns end (x, y, h), status, time."""
    r, th, h = lik.to_rh(xyz)
    r, h, landed = lik.onto_domain(r, h)
    if landed:
        return lik.to_xyz(r, th, h), "landed", 0.0
    x, y, _ = lik.to_xyz(r, th, h)
    t = time.time()
    out = run([FlowCell("x", x, y, h)], FlowSetting(drawing=d, speed_law=speed_law),
              max_time=50.0 if to_landing else dt, max_steps=200000 if to_landing else 20000)
    _, ex, ey, eh, _ = out.trajectory["x"][-1]
    return (ex, ey, eh), out.status, time.time() - t


def default_start(seed):
    c = _start(seed, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
    return (c.x, c.y, c.height)


def noisy(p, sigma, rng):
    return tuple(v + rng.gauss(0.0, sigma) for v in p)


def q(xs, p):
    xs = sorted(xs)
    return xs[min(len(xs) - 1, int(p * len(xs)))]


print("Timing and validation for the identifiability protocol (tracker #27)")
print(f"python {sys.version.split()[0]}; cache fine dq=dh={fine.dq} ({len(fine.q)}x{len(fine.h)} nodes), "
      f"coarse dq=dh={coarse.dq}")

# ---- A. gradient: cache against the package, far sector points ----------------------------
print("\nA. sector gradient, cache vs package quadrature, 600 random points needing quadrature")
rng = random.Random(900)
pts = []
while len(pts) < 600:
    h = rng.uniform(0.0, lik.H_MAX)
    d = rng.uniform(0.0, 3.0) ** 2 / 3.0 if rng.random() < 0.3 else rng.uniform(0.0, 3.0)
    r = 1.0 - h + d
    if lik.needs_quadrature(r, h) and fine.covers(r, h):
        pts.append((r, h))
t = time.time()
ex = [lik.exact_grad(r, h, "sector") for r, h in pts]
t_ex = (time.time() - t) / len(pts)
for name, M in (("fine", M_fine), ("coarse", M_coarse)):
    t = time.time()
    ap = [M.grad(r, h, "sector") for r, h in pts]
    t_ap = (time.time() - t) / len(pts)
    err = [math.hypot(a[0] - e[0], a[1] - e[1]) for a, e in zip(ap, ex)]
    rel = [e_ / max(1e-12, math.hypot(*e)) for e_, e in zip(err, ex)]
    worst = max(range(len(pts)), key=lambda k: err[k])
    print(f"   {name:6s}: |grad error| median {statistics.median(err):.2e}, 99% {q(err, 0.99):.2e}, max {max(err):.2e} "
          f"at (r,h)=({pts[worst][0]:.3f},{pts[worst][1]:.3f}) dep={pts[worst][0] - 1 + pts[worst][1]:.4f}; "
          f"relative max {max(rel):.2e}; {t_ap * 1e6:.0f} us/call vs package {t_ex * 1e3:.2f} ms/call")

# ---- B. the integrator copy, exact gradients, against the package -------------------------
print("\nB. lik.flow with package gradients (no cache) vs package run, one window dt = 0.25")
rng = random.Random(901)
for d in DRW:
    errs, n = [], 0
    for k in range(12 if d == "sector" else 40):
        s = noisy(default_start(950 + k), 0.05, rng)
        pe, _, _ = pkg_end(s, d, 0.25)
        le = lik.predict_end(M_exact, s, d, 0.25)
        errs.append(math.dist(pe, le))
    print(f"   {d:6s}: {len(errs)} starts, max end-place difference {max(errs):.2e}")

# ---- C. the emulator (cache) against the package -------------------------------------------
print("\nC. lik with the sector cache vs package run, sector only (tent and sweep never use the cache)")
for label, sigma, n in (("one window, default starts + blur 0.01", 0.01, 60),
                        ("one window, default starts + blur 0.1", 0.1, 60)):
    rng = random.Random(902)
    errs = {"fine": [], "coarse": []}
    tp = []
    for k in range(n):
        s = noisy(default_start(k), sigma, rng)
        pe, _, tt = pkg_end(s, "sector", 0.25)
        tp.append(tt)
        for name, M in (("fine", M_fine), ("coarse", M_coarse)):
            errs[name].append(math.dist(pe, lik.predict_end(M, s, "sector", 0.25)))
    print(f"   {label}: package sector {statistics.mean(tp):.3f} s/window mean, {max(tp):.2f} max; "
          + "; ".join(f"{nm} max {max(v):.2e}, 99% {q(v, 0.99):.2e}" for nm, v in errs.items()))
rng = random.Random(903)
grid = [(1 - h + dep, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for dep in (0.05, 0.2, 0.5, 1.0, 2.0)]
errs, tp = [], []
for k, (r, h) in enumerate(grid):
    s = noisy((r, 0.0, h), 0.01, rng)
    pe, _, tt = pkg_end(s, "sector", 0.25)
    tp.append(tt)
    errs.append(math.dist(pe, lik.predict_end(M_fine, s, "sector", 0.25)))
print(f"   one window, 25-start grid + blur 0.01: package sector {statistics.mean(tp):.3f} s/window mean; "
      f"fine max {max(errs):.2e}")
rng = random.Random(904)
errs, tp, tl = [], [], []
for k in range(15):
    s = noisy(default_start(k), 0.01, rng)
    pe, st, tt = pkg_end(s, "sector", to_landing=True)
    tp.append(tt)
    t = time.time()
    le, _ = lik.predict_landing(M_fine, s, "sector")
    tl.append(time.time() - t)
    errs.append(math.dist(pe, le))
print(f"   to landing, 15 default starts + blur 0.01: package sector {statistics.mean(tp):.2f} s/run mean "
      f"({max(tp):.2f} max), cache {statistics.mean(tl) * 1e3:.1f} ms; fine max landing-place difference {max(errs):.2e}")
print(f"   (quadrature calls outside the cache so far: {M_fine.outside_cache})")

# ---- D. per-run cost of the likelihood side ---------------------------------------------------
print("\nD. likelihood-side cost per forward run (fine cache), 300 noisy default starts per cell")
for sigma in (0.001, 0.01, 0.1):
    rng = random.Random(905)
    starts = [noisy(default_start(k), sigma, rng) for k in range(300)]
    row = []
    for d in DRW:
        t = time.time()
        ends = [lik.predict_end(M_fine, s, d, 0.25) for s in starts]
        t_clock = (time.time() - t) / len(starts)
        t = time.time()
        for s, e in zip(starts, ends):
            lik.route_distance(M_fine, s, noisy(e, sigma, rng), d, sigma)
        t_route = (time.time() - t) / len(starts)
        t = time.time()
        for s in starts[:100]:
            lik.predict_end(M_fine, s, d, 0.25, "gradient_x_departure")
        t_dep = (time.time() - t) / 100
        t = time.time()
        for s in starts[:60]:
            lik.predict_landing(M_fine, s, d)
        t_land = (time.time() - t) / 60
        row.append(f"{d} clock {t_clock * 1e3:.2f} / route {t_route * 1e3:.2f} / dep-speed {t_dep * 1e3:.2f} / landing {t_land * 1e3:.1f} ms")
    print(f"   blur {sigma}: " + "; ".join(row))
print(f"   (quadrature calls outside the cache: {M_fine.outside_cache}; lik steps shortened by the move bound "
      f"so far, all sections: {lik.bound_shortened[0]}, bound exhausted: {lik.bound_exhausted[0]})")

# ---- E. generating side (package) -------------------------------------------------------------
print("\nE. generating side (package): lone-cell worlds, 6 records, interval 0.25; and runs to landing")
for d in DRW:
    tg, tl = [], []
    for k in range(20):
        t = time.time()
        generate_flow_world(seed=k, n_cells=1, n_records=6, interval=0.25, setting=FlowSetting(drawing=d))
        tg.append(time.time() - t)
    for k in range(8):
        _, _, tt = pkg_end(default_start(k), d, to_landing=True)
        tl.append(tt)
    print(f"   {d:6s}: world {statistics.mean(tg):.3f} s mean, {max(tg):.2f} max; to landing {statistics.mean(tl):.2f} s mean, {max(tl):.2f} max")
tl = []
for r, h in grid:
    _, _, tt = pkg_end((r, 0.0, h), "sector", to_landing=True)
    tl.append(tt)
print(f"   sector to landing, 25-start grid: {sum(tl):.1f} s total, {max(tl):.1f} max")

# ---- F. prediction from the planning formula, development seeds 0-199, window 0 ---------------
print("\nF. planning-formula prediction (SCOPE §2.2), development seeds 0-199, window 0, package ends")
ends = []
t = time.time()
for k in range(200):
    s = default_start(k)
    ends.append({d: pkg_end(s, d, 0.25)[0] for d in DRW})
print(f"   ({time.time() - t:.1f} s)")
Phi = lambda z: 0.5 * math.erfc(-z / math.sqrt(2.0))  # noqa: E731
pairs = [("tent", "sector"), ("tent", "sweep"), ("sector", "sweep")]
for a, b in pairs:
    ds = [math.dist(e[a], e[b]) for e in ends]
    print(f"   {a}-{b}: smallest {min(ds):.4f}, median {statistics.median(ds):.4f}")
for sigma in (0.001, 0.003, 0.01, 0.03, 0.05, 0.1):
    tot, per = [], {p: [] for p in pairs}
    for e in ends:
        for x in DRW:
            s = 0.0
            for y in DRW:
                if y != x:
                    s += Phi(-math.dist(e[x], e[y]) / (2.0 * math.sqrt(2.0) * sigma))
            tot.append(min(2.0 / 3.0, s))
        for a, b in pairs:
            per[(a, b)].append(Phi(-math.dist(e[a], e[b]) / (2.0 * math.sqrt(2.0) * sigma)))
    print(f"   blur {sigma:5}: three-way one-window error {statistics.mean(tot) * 100:.3f}%  "
          + "  ".join(f"{a}-{b} {statistics.mean(v) * 100:.3f}%" for (a, b), v in per.items()))
print(f"\n[{time.time() - T0:.1f} s]")
