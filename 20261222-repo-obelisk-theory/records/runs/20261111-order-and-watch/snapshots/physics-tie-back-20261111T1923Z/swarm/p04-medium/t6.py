"""T6: a synthetic measurement that tells removal, smearing and both apart.

Design: places on one direction theta at cast lengths d = 2, 4, ..., 40, each emitting the same
known amount E (counted in quanta), record arrivals per surface cell of its strip with Poisson
counting noise. Fit (gamma, a) by maximum likelihood on (i) the full strip record and (ii) the
cast-point record only, and classify by likelihood-ratio tests of gamma = 0 and a = 0.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python t6.py
"""
import numpy as np
from math import exp, log
from scipy.optimize import minimize
from scipy.stats import chi2
import importlib.util, os, sys

here = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("walk_core", os.path.join(here, "walk_core.py"))
wc = importlib.util.module_from_spec(spec); spec.loader.exec_module(wc)
dist_dp = wc.dist_dp

rng = np.random.default_rng(20261111)
DS = list(range(2, 41, 2))
E = 400.0  # quanta emitted per place

def expected(gamma, a, full=True):
    out = []
    for d in DS:
        P = dist_dp(d, a, 0.5, gamma)
        out.append(E * P if full else E * np.array([P[0], P[d]]))
    return out

def nll(params, data, full):
    g, a = params
    if g < 0 or not (0 <= a < 1):
        return 1e18
    mu = expected(g, a, full)
    s = 0.0
    for m, n in zip(mu, data):
        m = np.maximum(m, 1e-300)
        s += (m - n * np.log(m)).sum()
    return s

def fit(data, full, fix_g=None, fix_a=None):
    best = None
    for g0 in [0.0, 0.02, 0.08]:
        for a0 in [0.0, 0.05, 0.2]:
            if fix_g is not None: g0 = fix_g
            if fix_a is not None: a0 = fix_a
            f = lambda p: nll([fix_g if fix_g is not None else p[0],
                               fix_a if fix_a is not None else p[1]], data, full)
            r = minimize(f, [g0 + 1e-3, a0 + 1e-3], method="Nelder-Mead",
                         options=dict(xatol=1e-6, fatol=1e-8, maxiter=4000))
            if best is None or r.fun < best.fun:
                best = r
    g = fix_g if fix_g is not None else best.x[0]
    a = fix_a if fix_a is not None else best.x[1]
    return g, a, best.fun

truths = {"removal": (0.05, 0.0), "smearing": (0.0, 0.1), "both": (0.05, 0.1)}
for full in [True, False]:
    print("=" * 78)
    print("record:", "full strip" if full else "cast points only")
    for name, (g, a) in truths.items():
        res = []
        for rep in range(20):
            data = [rng.poisson(m) for m in expected(g, a, full)]
            gh, ah, L = fit(data, full)
            _, _, L0g = fit(data, full, fix_g=0.0)   # no removal
            _, _, L0a = fit(data, full, fix_a=0.0)   # no smearing
            pg = chi2.sf(2 * (L0g - L), 1); pa = chi2.sf(2 * (L0a - L), 1)
            call = {(True, True): "both", (True, False): "removal",
                    (False, True): "smearing", (False, False): "neither"}[(pg < 0.01, pa < 0.01)]
            res.append((gh, ah, call))
        gs = np.array([r[0] for r in res]); as_ = np.array([r[1] for r in res])
        calls = {c: sum(r[2] == c for r in res) for c in ["removal", "smearing", "both", "neither"]}
        print(f" truth {name:9s} (gamma={g}, a={a}): gamma_hat {gs.mean():.4f}+-{gs.std():.4f}, "
              f"a_hat {as_.mean():.4f}+-{as_.std():.4f}; calls {calls}")

print("=" * 78)
print("confound on the cast points: sharp arrival per unit emitted, removal gamma* = -ln(1-a) vs smearing a")
a = 0.1; gs = -log(1 - a)
for d in [2, 8, 32]:
    P = dist_dp(d, a, 0.5, 0.0); Q = dist_dp(d, 0.0, 0.5, gs)
    print(f" d={d:3d}: smearing a=0.1 -> {P[0]+P[d]:.6f};  removal gamma*={gs:.5f} -> {Q[0]+Q[d]:.6f};"
          f"  ratio {(P[0]+P[d])/(Q[0]+Q[d]):.6f} = 1/(1-a) = {1/(1-a):.6f}")
