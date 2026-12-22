"""Practice evaluation of the repaired Unified Law on the five practice movements' daily channels.
Agent-written 2026-11-09 on Billy's order of 19:57 CST (DECISIONS.md). Contract: ../PREREGISTRATION.md.

Stages (run from notes/practice-evaluation-20261109/, with the boyd-jeff venv, -I -B so nothing is written into the
model folder):
    python -I -B py/evaluate.py train      # fits on 2017-2022 only, in-sample checks, the 04_ figure; no validation day
    python -I -B py/evaluate.py freeze     # sha256 of the contract, this file, the data and the model files
    python -I -B py/evaluate.py validate   # scores 2023-01-01 .. 2025-12-22 once; Q1-Q3; tables and figures

Only the five practice files are read. No held-out movement is named here. Nothing is committed.

The candidate is the four-pole mean field of the law (PREREGISTRATION §4): each quadrant of the 24-cell ring is one
pole, Trig at outer (E), M at output (O), Inst at inner (I), K at input (S); the moment clock is GatedClock's
(k0 = 0, kappa = 0.25, S_max = 6) fed by the mean-field uptake, with calendar relaxation (Ruling 1); persuadability
is the law's own pi_update (close_then_open, multiplicative); M answers newly read K content and K answers newly read
M content under one parameter (Ruling 2); O and S have their own baselines (Ruling 3).
"""
import copy
import hashlib
import json
import math
import os
import sys
import time
from collections import deque

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
NOTES = os.path.dirname(ROOT)
MODEL = os.path.join(NOTES, "model-update-20261109", "py")
DATA = os.path.join(NOTES, "empirical-prep-20261109", "data")
sys.path.insert(0, MODEL)
sys.path.insert(0, os.path.join(ROOT, "ml_pipeline"))

import numpy as np
from scipy.optimize import minimize
from scipy.special import gammaln, expit
from scipy.stats import nbinom, poisson

from clock_gate import KAPPA, S_MAX, TAU_F_CAL, LAM_CAL          # declared clock constants (read-only import)
from field_law import quadrant_cells
from kinetic_ising import natural_params, pi_update

MOVEMENTS = ["blm", "gun", "abortion", "immigration", "israel_palestine"]
TRAIN_END = "2022-12-31"
VAL_START, VAL_END = "2023-01-01", "2025-12-22"
RES = os.path.join(ROOT, "results")
FIG = os.path.join(ROOT, "figures")

# ------------------------------------------------------------------ declared constants (UNIFIED-MODEL §5.9)
R_REF = 3                 # refractory moments
TAU_F = 100.0             # fatigue decay per moment
PHI_GATE = 0.15           # fatigue's physical scale in the gate (gamma*phi is what the gate identifies, pi-E4)
TRIG_AMP = 2.0            # declared trigger amplitude
PI_LAW = dict(pi0=0.3, alpha=3.0, kappa_pi=0.1, gamma=0.05, lam=0.05, order="close_then_open",
              excitation="multiplicative")
E, O, I, S = 0, 1, 2, 3   # poles in increasing cell index: outer, output, inner, input
POLE_CH = {E: "Trig", O: "M", I: "Inst", S: "K"}
QUAD = quadrant_cells(24)
assert QUAD["E"][0] == 21 and QUAD["O"] == [3, 4, 5, 6, 7, 8] and QUAD["I"] == [9, 10, 11, 12, 13, 14]
DIST = [[6 * min(abs(p - q), 4 - abs(p - q)) for q in range(4)] for p in range(4)]   # quadrant-centre distance, cells

NAMES = ["beta*wS", "beta*wK", "beta*(G-theta)_O", "beta*(G-theta)_S", "beta*kappa_E", "beta*kappa_K", "beta*phi"]
_np = natural_params(6, 0.5, 0.3)          # the declared law at beta = 6: [wS, wK, G-theta, kE, kK, phi, trigger]
THETA_DECLARED = [_np[0], _np[1], _np[2], _np[2], _np[3], _np[4], _np[5]]
LOWER = [0.0, -50.0, -50.0, -50.0, 0.0, 0.0, 0.0]
UPPER = [50.0] * 7


def poisson_clock(lam):
    """E[min(S_max, N)] and the refractory ceiling E[ceil(min(S_max, N) / (R + 1))], N ~ Poisson(lam)."""
    if lam <= 0:
        return 0.0, 0.0
    pk = [math.exp(-lam)]
    for k in range(1, S_MAX):
        pk.append(pk[-1] * lam / k)
    tail = max(0.0, 1.0 - sum(pk))                        # P(N >= S_max)
    e_ticks = sum(k * p for k, p in enumerate(pk)) + S_MAX * tail
    cap = 0.0
    for k in range(1, S_MAX):
        cap += math.ceil(k / (R_REF + 1)) * pk[k]
    cap += math.ceil(S_MAX / (R_REF + 1)) * tail
    return e_ticks, cap


class Field:
    """The four-pole mean field of the integrated law, stepped one calendar day (one clock window) at a time."""

    def __init__(self, C_M, C_K, relax=True):
        self.C = {O: float(C_M), S: float(C_K)}
        self.relax = relax
        self.pi = [PI_LAW["pi0"]] * 4
        self.h = [0.0] * 4
        self.a = [0.0] * 4                    # shares of the last day
        self.Send = 0.0                       # moment index at the end of the last window
        self.acc = 0.0                        # the deterministic clock's accumulator
        self.waiting = [0.0] * 4              # outside-event amplitude waiting for a tick, per pole
        self.dep = [[deque() for q in range(4)] for p in range(4)]   # dep[p][q]: (arrival moment, amount) q -> p
        self.ticks_log = []

    def clone(self):
        f = Field.__new__(Field)
        f.C, f.relax = self.C, self.relax
        f.pi, f.h, f.a, f.waiting = list(self.pi), list(self.h), list(self.a), list(self.waiting)
        f.Send, f.acc = self.Send, self.acc
        f.dep = [[deque(self.dep[p][q]) for q in range(4)] for p in range(4)]
        f.ticks_log = []
        return f

    def shares(self, trig, m, inst, k):
        return [min(1.0, trig), min(1.0, m / self.C[O]), min(1.0, inst), min(1.0, k / self.C[S])]

    def uptake(self, a, waiting):
        p = self.pi
        U = sum(a[q] * (10 * p[q] ** 2 + p[q] * p[(q + 1) % 4] + p[q] * p[(q - 1) % 4]) for q in range(4))
        return U + sum(p[q] * waiting[q] for q in range(4))

    def reads(self, lo, hi, pop):
        """Newly read content at each pole from deposits arriving in [lo, hi): (n_all, n_M, n_K) per pole."""
        n_all, n_M, n_K = [0.0] * 4, [0.0] * 4, [0.0] * 4
        for p in range(4):
            for q in range(4):
                dq = self.dep[p][q]
                tot = 0.0
                if pop:
                    while dq and dq[0][0] < hi:
                        tot += dq.popleft()[1]
                else:
                    for arr, amt in dq:
                        if arr >= hi:
                            break
                        tot += amt
                n_all[p] += tot
                if q == O:
                    n_M[p] += tot
                if q == S:
                    n_K[p] += tot
        return n_all, n_M, n_K

    def window(self, trig, m, inst, k):
        """Realize one calendar day with observed (or, in a free run, forecast) counts."""
        a_now = self.shares(trig, m, inst, k)
        self.waiting[E] += TRIG_AMP * trig
        self.waiting[I] += TRIG_AMP * inst
        U = self.uptake(self.a, self.waiting)            # uptake at the start of the window (GatedClock.window)
        self.acc += KAPPA * U                            # k0 = 0
        mt = int(math.floor(self.acc))
        self.acc -= mt
        mt = min(S_MAX, mt)
        lo, hi = self.Send, self.Send + mt
        if mt > 0:
            n_all, _, _ = self.reads(lo, hi, pop=True)
            lit = [(5 / 3) * a_now[q] + (1 / 6) * (a_now[(q + 1) % 4] + a_now[(q - 1) % 4]) for q in range(4)]
            for j in range(mt):
                ext = list(self.waiting) if j == 0 else [0.0] * 4
                self.pi = pi_update(self.pi, PI_LAW, lit, [v / mt for v in n_all], ext, list(self.h), PHI_GATE)
            self.waiting = [0.0] * 4                     # delivered at the first moment ticked
        self.Send = hi
        for p in range(4):                               # deposits at the window's last moment
            for q in range(4):
                if a_now[q] > 0:
                    self.dep[p][q].append((self.Send + DIST[p][q], a_now[q]))
        dk = (1 - 1 / TAU_F) ** mt
        self.h = [self.h[q] * dk + a_now[q] for q in range(4)]
        if self.relax:                                   # Ruling 1: one calendar window of relaxation
            keep = 1 - 1 / TAU_F_CAL
            self.h = [v * keep for v in self.h]
            self.pi = [PI_LAW["pi0"] + (1 - LAM_CAL) * (v - PI_LAW["pi0"]) for v in self.pi]
        self.a = a_now
        self.ticks_log.append(mt)

    def features(self):
        """Features of tomorrow's M and K decisions, the firing ceiling, and the expected ticks, from today's state."""
        U = self.uptake(self.a, self.waiting)
        e_ticks, cap = poisson_clock(KAPPA * U)
        n_all, n_M, n_K = self.reads(self.Send, self.Send + e_ticks, pop=False) if e_ticks > 0 else ([0.0] * 4,) * 3
        p, a = self.pi, self.a
        gp, gm = p[O] * p[I], p[O] * p[E]
        xM = [(5 / 3) * p[O] ** 2 * a[O] + (gp * a[I] + gm * a[E]) / 6, (gp * a[I] - gm * a[E]) / 6, 1.0, 0.0,
              p[O] * n_all[O], p[O] * n_K[O], -self.h[O]]
        gp, gm = p[S] * p[E], p[S] * p[I]
        xK = [(5 / 3) * p[S] ** 2 * a[S] + (gp * a[E] + gm * a[I]) / 6, (gp * a[E] - gm * a[I]) / 6, 0.0, 1.0,
              0.0, p[S] * n_M[S], -self.h[S]]
        return xM, xK, cap, e_ticks


# ------------------------------------------------------------------ data
def load(m):
    import csv
    with open(os.path.join(DATA, "daily_%s.csv" % m)) as fh:
        rows = list(csv.DictReader(fh))
    d = {"date": np.array([r["date"] for r in rows])}
    for c in ("M", "K", "Trig", "Inst"):
        d[c] = np.array([float(r[c]) for r in rows])
    return d


def build(d, C_M, C_K, relax=True, snapshots=None):
    """Run the field over the observed record. Row t of the output holds tomorrow's (t + 1) features from the state
    at the end of day t. snapshots: set of day indices at whose end a clone of the state is kept (for free runs)."""
    T = len(d["M"])
    f = Field(C_M, C_K, relax)
    XM, XK, cap, et, pi_O, h_O, ticks = (np.zeros((T, 7)), np.zeros((T, 7)), np.zeros(T), np.zeros(T), np.zeros(T),
                                         np.zeros(T), np.zeros(T))
    snaps = {}
    for t in range(T):
        f.window(d["Trig"][t], d["M"][t], d["Inst"][t], d["K"][t])
        xm, xk, c, e = f.features()
        XM[t], XK[t], cap[t], et[t] = xm, xk, c, e
        pi_O[t], h_O[t], ticks[t] = f.pi[O], f.h[O], f.ticks_log[-1]
        if snapshots is not None and t in snapshots:
            snaps[t] = f.clone()
    return dict(XM=XM, XK=XK, cap=cap, e_ticks=et, pi_O=pi_O, h_O=h_O, ticks=ticks, snaps=snaps)


# ------------------------------------------------------------------ likelihoods
def nb_logpmf(y, mu, r):
    mu = np.maximum(mu, 1e-12)
    return gammaln(y + r) - gammaln(r) - gammaln(y + 1) + r * np.log(r / (r + mu)) + y * np.log(mu / (r + mu))


def expand(theta, variant):
    th = np.array(theta, float)
    if variant == "quad_shared":                     # A-quad: one baseline for O and S
        th = np.array([th[0], th[1], th[2], th[2], th[3], th[4], th[5]])
    return th


def law_mean(th, F, C_M, C_K, variant, nu_M, nu_K):
    XM = F["XM"]
    if variant == "poles_off":                       # A-poles: no newly read K content in M's margin
        XM = XM.copy()
        XM[:, 5] = 0.0
    lawM = C_M * F["cap"] * expit(XM @ th)
    lawK = C_K * F["cap"] * expit(F["XK"] @ th)
    return nu_M + lawM, nu_K + lawK, lawM, lawK


def n_theta(variant):
    return 6 if variant == "quad_shared" else 7


def unpack(z, variant):
    k = n_theta(variant)
    th = expand(z[:k], variant)
    nu_M, nu_K, r_M, r_K = np.exp(z[k:k + 4])
    return th, nu_M, nu_K, r_M, r_K


def neg_ll_law(z, F, d, idx, C_M, C_K, variant):
    th, nu_M, nu_K, r_M, r_K = unpack(z, variant)
    muM, muK, _, _ = law_mean(th, F, C_M, C_K, variant, nu_M, nu_K)
    # row t forecasts day t + 1
    yM, yK = d["M"][idx + 1], d["K"][idx + 1]
    ll = nb_logpmf(yM, muM[idx], r_M).sum() + nb_logpmf(yK, muK[idx], r_K).sum()
    return -ll if np.isfinite(ll) else 1e18


def fit_law(F, d, idx, C_M, C_K, variant="full", extra_starts=0, seed=0):
    k = n_theta(variant)
    th0s = [list(THETA_DECLARED), [0.0] * 7]
    rng = np.random.default_rng(seed)               # Amendment 1: seeded random restarts at the chosen capacities
    for _ in range(extra_starts):
        th0s.append([float(rng.uniform(lo_, min(hi_, lo_ + 20) if lo_ == 0 else 10.0) if lo_ == 0 else
                           rng.uniform(-10, 10)) for lo_, hi_ in zip(LOWER, UPPER)])
    if variant == "quad_shared":
        th0s = [[t[0], t[1], t[2], t[4], t[5], t[6]] for t in th0s]
    lo = LOWER if variant != "quad_shared" else LOWER[:3] + LOWER[4:]
    hi = UPPER if variant != "quad_shared" else UPPER[:3] + UPPER[4:]
    yM, yK = d["M"][idx + 1], d["K"][idx + 1]
    tail = [math.log(max(yM.mean() * 0.5, 1e-3)), math.log(max(yK.mean() * 0.5, 1e-3)), math.log(0.5), math.log(0.5)]
    big = [math.log(max(yM.max(), 1) * 10), math.log(max(yK.max(), 1) * 10)]
    bounds = list(zip(lo, hi)) + [(-12, big[0]), (-12, big[1]), (-6, 6), (-6, 6)]
    best = None
    for th0 in th0s:
        z0 = np.array([min(max(v, b[0]), b[1]) for v, b in zip(th0 + tail, bounds)])
        res = minimize(neg_ll_law, z0, args=(F, d, idx, C_M, C_K, variant), method="L-BFGS-B", bounds=bounds,
                       options=dict(maxiter=3000, maxfun=60000))
        if best is None or res.fun < best.fun:
            best = res
    return best


def fit_B1(d, idx):
    y, mu = d["M"][idx + 1], np.maximum(d["M"][idx], 0.5)
    yk, muk = d["K"][idx + 1], np.maximum(d["K"][idx], 0.5)
    out = {}
    for name, yy, mm in (("M", y, mu), ("K", yk, muk)):
        res = minimize(lambda z: -nb_logpmf(yy, mm, math.exp(z[0])).sum(), [0.0], method="L-BFGS-B", bounds=[(-6, 6)])
        out[name] = dict(r=float(math.exp(res.x[0])), ll=float(-res.fun))
    return out


def ar_mean(a, b, y):
    return np.exp(a + b * np.log1p(y))


def fit_B2(d, idx):
    out = {}
    for ch in ("M", "K"):
        x, y = d[ch][idx], d[ch][idx + 1]

        def nll_nb(z):
            return -nb_logpmf(y, ar_mean(z[0], z[1], x), math.exp(z[2])).sum()

        def nll_p(z):
            mu = ar_mean(z[0], z[1], x)
            return -(y * np.log(mu) - mu - gammaln(y + 1)).sum()

        a0 = math.log(max(y.mean(), 1e-3))
        r1 = minimize(nll_nb, [a0, 0.0, 0.0], method="L-BFGS-B", bounds=[(-20, 20), (-5, 5), (-6, 6)])
        r2 = minimize(nll_p, [a0, 0.0], method="L-BFGS-B", bounds=[(-20, 20), (-5, 5)])
        out[ch] = dict(nb=dict(a=float(r1.x[0]), b=float(r1.x[1]), r=float(math.exp(r1.x[2])), ll=float(-r1.fun)),
                       pois=dict(a=float(r2.x[0]), b=float(r2.x[1]), ll=float(-r2.fun)))
    return out


# ------------------------------------------------------------------ train stage
def train_stage():
    os.makedirs(RES, exist_ok=True)
    t0 = time.time()
    fits = {"created": time.strftime("%Y-%m-%d %H:%M:%S %Z"), "movements": {}}
    feats = {}
    for m in MOVEMENTS:
        d = load(m)
        idx = np.where(d["date"][1:] <= TRAIN_END)[0]           # rows t whose target day t + 1 is in train
        maxM, maxK = max(d["M"][idx + 1].max(), 1.0), max(d["K"][idx + 1].max(), 1.0)
        rec = {"max_train": {"M": maxM, "K": maxK}, "q95_train_M": float(np.percentile(d["M"][: idx[-1] + 2], 95)),
               "B1": fit_B1(d, idx), "B2": fit_B2(d, idx), "grid": []}
        best = {}
        for relax, arm in ((True, "L"), (False, "A-cal")):
            for fM in (0.25, 0.5, 1.0, 2.0):
                for fK in (0.25, 0.5, 1.0, 2.0):
                    C_M, C_K = maxM * fM, maxK * fK
                    F = build(d, C_M, C_K, relax)
                    res = fit_law(F, d, idx, C_M, C_K, "full")
                    rec["grid"].append(dict(arm=arm, C_M=C_M, C_K=C_K, ll=float(-res.fun), conv=bool(res.success)))
                    if arm not in best or -res.fun > best[arm]["ll"]:
                        best[arm] = dict(C_M=C_M, C_K=C_K, z=res.x.tolist(), ll=float(-res.fun),
                                         conv=bool(res.success), msg=str(res.message))
                        feats[(m, arm)] = F
            res = fit_law(build(d, best[arm]["C_M"], best[arm]["C_K"], relax), d, idx, best[arm]["C_M"],
                          best[arm]["C_K"], "full", extra_starts=10, seed=1)
            if -res.fun > best[arm]["ll"]:
                best[arm].update(z=res.x.tolist(), ll=float(-res.fun), conv=bool(res.success), msg=str(res.message))
            print("%s %s best C=(%.1f, %.1f) ll=%.1f  [%.0fs]" % (m, arm, best[arm]["C_M"], best[arm]["C_K"],
                                                                  best[arm]["ll"], time.time() - t0), flush=True)
        F = feats[(m, "L")]
        for var, arm in (("poles_off", "A-poles"), ("quad_shared", "A-quad")):
            res = fit_law(F, d, idx, best["L"]["C_M"], best["L"]["C_K"], var, extra_starts=10, seed=1)
            best[arm] = dict(C_M=best["L"]["C_M"], C_K=best["L"]["C_K"], z=res.x.tolist(), ll=float(-res.fun),
                             conv=bool(res.success), msg=str(res.message), variant=var)
        for arm in ("L", "A-cal"):
            best[arm]["variant"] = "full"
        rec["law"] = best
        fits["movements"][m] = rec
        print("%s B1 ll=%.1f B2 ll=%.1f L ll=%.1f A-cal %.1f A-poles %.1f A-quad %.1f" % (
            m, rec["B1"]["M"]["ll"] + rec["B1"]["K"]["ll"], rec["B2"]["M"]["nb"]["ll"] + rec["B2"]["K"]["nb"]["ll"],
            best["L"]["ll"], best["A-cal"]["ll"], best["A-poles"]["ll"], best["A-quad"]["ll"]), flush=True)

    # Lp: one theta shared by the five, each movement's own nu and r, C fixed at L's choice
    data = {m: load(m) for m in MOVEMENTS}
    idxs = {m: np.where(data[m]["date"][1:] <= TRAIN_END)[0] for m in MOVEMENTS}
    Cs = {m: (fits["movements"][m]["law"]["L"]["C_M"], fits["movements"][m]["law"]["L"]["C_K"]) for m in MOVEMENTS}

    def nll_pool(z):
        tot = 0.0
        for j, m in enumerate(MOVEMENTS):
            zz = np.concatenate([z[:7], z[7 + 4 * j: 11 + 4 * j]])
            tot += neg_ll_law(zz, feats[(m, "L")], data[m], idxs[m], Cs[m][0], Cs[m][1], "full")
        return tot

    z0, bounds = list(THETA_DECLARED), list(zip(LOWER, UPPER))
    for m in MOVEMENTS:
        zm = fits["movements"][m]["law"]["L"]["z"]
        z0 += zm[7:11]
        bounds += [(-12, 12), (-12, 12), (-6, 6), (-6, 6)]
    best = None
    for start in (z0, [float(np.median([fits["movements"][m]["law"]["L"]["z"][k] for m in MOVEMENTS])) for k in range(7)]
                  + z0[7:]):
        res = minimize(nll_pool, np.array(start), method="L-BFGS-B", bounds=bounds,
                       options=dict(maxiter=5000, maxfun=200000))
        if best is None or res.fun < best.fun:
            best = res
    fits["Lp"] = dict(theta=best.x[:7].tolist(), ll=float(-best.fun), conv=bool(best.success),
                      per_movement={m: best.x[7 + 4 * j: 11 + 4 * j].tolist() for j, m in enumerate(MOVEMENTS)})
    print("Lp ll=%.1f (sum of L: %.1f)" % (-best.fun, sum(fits["movements"][m]["law"]["L"]["ll"] for m in MOVEMENTS)))
    with open(os.path.join(RES, "fits.json"), "w") as fh:
        json.dump(fits, fh, indent=1)
    print("train stage done in %.0fs" % (time.time() - t0))


def inputs_stage():
    """The 04_ figure, before any fit: the law's inputs on the training window (expected moments per day, the output
    pole's persuadability and fatigue) at capacities equal to the training maxima. Nothing is fitted or scored."""
    data = {m: load(m) for m in MOVEMENTS}
    caps = {}
    for m in MOVEMENTS:
        tr = data[m]["date"] <= TRAIN_END
        caps[m] = dict(C_M=max(data[m]["M"][tr].max(), 1.0), C_K=max(data[m]["K"][tr].max(), 1.0))
    in_sample_figure(caps, data)


def in_sample_figure(caps, data):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import guard
    f, axes = plt.subplots(5, 1, figsize=(11, 13), sharex=True)
    for ax, m in zip(axes, MOVEMENTS):
        d, L = data[m], caps[m]
        F = build(d, L["C_M"], L["C_K"], True)
        tr = d["date"] <= TRAIN_END
        x = np.array(d["date"][tr], dtype="datetime64[D]")
        ax.plot(x, F["e_ticks"][tr], lw=0.5, color="#3b6ea8", label="expected moments tomorrow (clock)")
        ax.plot(x, F["pi_O"][tr], lw=0.7, color="#2ca02c", label="persuadability of the M pole")
        ax2 = ax.twinx()
        ax2.plot(x, F["h_O"][tr], lw=0.7, color="#c0504d", label="fatigue trace h of the M pole")
        ax.set_title("%s  (C_M = %.0f, C_K = %.0f)" % (m, L["C_M"], L["C_K"]), loc="left", fontsize=10)
        ax.legend(loc="upper left", fontsize=7)
        ax2.legend(loc="upper right", fontsize=7)
    f.tight_layout()
    guard.fig(4, "law_inputs_train", f,
              "The law's internal clock and state on the 2017-2022 training days, before any fit, with each capacity set "
              "to the channel's training maximum: "
              "expected moments per day (k0 = 0, so quiet days tick none), the M pole's persuadability and its fatigue "
              "trace, which rises in surges and decays by calendar relaxation in quiet. These are the inputs every "
              "forecast of the law is built from; nothing here is scored.")


# ------------------------------------------------------------------ freeze
def sha(path):
    with open(path, "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()


def freeze_stage():
    files = [os.path.join(ROOT, "PREREGISTRATION.md"), os.path.abspath(__file__), os.path.join(RES, "fits.json")]
    files += [os.path.join(DATA, "daily_%s.csv" % m) for m in MOVEMENTS]
    files += [os.path.join(MODEL, f) for f in ("clock_gate.py", "kinetic_ising.py", "field_law.py",
                                               "integrated_law.py", "quadrant_inference.py")]
    rec = {"frozen": time.strftime("%Y-%m-%d %H:%M:%S %Z"),
           "sha256": {os.path.relpath(f, NOTES): sha(f) for f in files}}
    with open(os.path.join(RES, "freeze.json"), "w") as fh:
        json.dump(rec, fh, indent=1)
    print(json.dumps(rec, indent=1))


# ------------------------------------------------------------------ validation stage
def free_run_law(f, th, C_M, C_K, nu_M, nu_K, variant, H=14):
    f = f.clone()
    out = np.zeros((H, 2))
    for k in range(H):
        xm, xk, cap, _ = f.features()
        xm = list(xm)
        if variant == "poles_off":
            xm[5] = 0.0
        muM = nu_M + C_M * cap * expit(np.dot(xm, th))
        muK = nu_K + C_K * cap * expit(np.dot(xk, th))
        out[k] = muM, muK
        f.window(0.0, muM, 0.0, muK)
    return out


def free_run_ar(a, b, y0, H=14):
    out, mu = np.zeros(H), y0
    for k in range(H):
        try:                                       # Amendment 2: with b > 1 the iterated mean can overflow; it is
            mu = math.exp(a + b * math.log1p(mu))  # then infinite (the baseline's own blow-up), counted, not capped
        except OverflowError:
            mu = math.inf
        out[k] = mu
    return out


def nb_crps(y, mu, r):
    """CRPS of a negative binomial forecast for count y: sum_k (F(k) - 1{k >= y})^2."""
    p = r / (r + mu)
    top = int(max(y, nbinom.ppf(0.99999, r, p))) + 2
    k = np.arange(0, top + 1)
    Fk = nbinom.cdf(k, r, p)
    return float(np.sum((Fk - (k >= y)) ** 2))


def episodes(d, q95, lo_idx, hi_idx):
    """Onsets: M above the training 95th percentile after 7 days at or below it. Returns onset indices in
    [lo_idx, hi_idx] and the union of their windows (onset - 3 .. onset + 14) clipped to that range."""
    M = d["M"]
    on = [t for t in range(7, len(M)) if M[t] > q95 and all(M[t - j] <= q95 for j in range(1, 8))]
    days = set()
    for t in on:
        for u in range(t - 3, t + 15):
            if lo_idx <= u <= hi_idx:
                days.add(u)
    return on, sorted(days)


def validate_stage():
    with open(os.path.join(RES, "fits.json")) as fh:
        fits = json.load(fh)
    with open(os.path.join(RES, "freeze.json")) as fh:
        frz = json.load(fh)
    for rel, h in frz["sha256"].items():
        assert sha(os.path.join(NOTES, rel)) == h, "changed since the freeze: " + rel
    t0 = time.time()
    out = {"run": time.strftime("%Y-%m-%d %H:%M:%S %Z"), "movements": {}}
    traces = {}
    for m in MOVEMENTS:
        d = load(m)
        fm = fits["movements"][m]
        dates = d["date"]
        T = len(dates)
        vday = np.where((dates >= VAL_START) & (dates <= VAL_END))[0]          # target days in validation
        vrow = vday - 1                                                          # forecast rows
        tr22 = np.where((dates >= "2022-01-01") & (dates <= TRAIN_END))[0] - 1
        onsets, ep_days = episodes(d, fm["q95_train_M"], vday[0], vday[-1])
        ep_rows = np.array(ep_days) - 1
        origins = set(range(vrow[0], T - 1)) | set(range(tr22[0], tr22[-1] + 1))
        # models' one-step means for every row
        models, builds = {}, {}
        for arm in ("L", "A-cal", "A-poles", "A-quad"):
            L = fm["law"][arm]
            F = build(d, L["C_M"], L["C_K"], arm != "A-cal", snapshots=origins if arm in ("L", "A-cal") else None)
            builds[arm] = F
            th, nu_M, nu_K, r_M, r_K = unpack(np.array(L["z"]), L["variant"])
            muM, muK, lawM, lawK = law_mean(th, F, L["C_M"], L["C_K"], L["variant"], nu_M, nu_K)
            models[arm] = dict(M=muM, K=muK, rM=r_M, rK=r_K, lawM=lawM, th=th, nu=(nu_M, nu_K), C=(L["C_M"], L["C_K"]),
                               variant=L["variant"])
        Fp = builds["L"]
        zp = np.concatenate([fits["Lp"]["theta"], fits["Lp"]["per_movement"][m]])
        th, nu_M, nu_K, r_M, r_K = unpack(zp, "full")
        muM, muK, lawM, _ = law_mean(th, Fp, fm["law"]["L"]["C_M"], fm["law"]["L"]["C_K"], "full", nu_M, nu_K)
        models["Lp"] = dict(M=muM, K=muK, rM=r_M, rK=r_K, lawM=lawM)
        y_prev = {c: np.concatenate([d[c][:-1], [d[c][-1]]]) for c in ("M", "K")}
        models["B1"] = dict(M=d["M"].copy(), K=d["K"].copy(), rM=fm["B1"]["M"]["r"], rK=fm["B1"]["K"]["r"])
        b2 = fm["B2"]
        models["B2"] = dict(M=ar_mean(b2["M"]["nb"]["a"], b2["M"]["nb"]["b"], d["M"]),
                            K=ar_mean(b2["K"]["nb"]["a"], b2["K"]["nb"]["b"], d["K"]),
                            rM=b2["M"]["nb"]["r"], rK=b2["K"]["nb"]["r"])
        models["B2p"] = dict(M=ar_mean(b2["M"]["pois"]["a"], b2["M"]["pois"]["b"], d["M"]),
                             K=ar_mean(b2["K"]["pois"]["a"], b2["K"]["pois"]["b"], d["K"]))

        def score(rows, ch):
            y = d[ch][rows + 1]
            res = {}
            for name, mo in models.items():
                mu = mo[ch][rows]
                mu_ll = np.maximum(mu, 0.5) if name == "B1" else mu
                if name == "B2p":
                    ll = float(np.mean(y * np.log(mu) - mu - gammaln(y + 1)))
                else:
                    ll = float(np.mean(nb_logpmf(y, mu_ll, mo["r" + ch])))
                res[name] = dict(mse=float(np.mean((mu - y) ** 2)), ll=ll)
            return res

        sc = {"all": {c: score(vrow, c) for c in ("M", "K")},
              "episodes": {c: score(ep_rows, c) for c in ("M", "K")} if len(ep_rows) else None,
              "train2022": {c: score(tr22, c) for c in ("M", "K")}}
        # CRPS, M, one-step, validation, L / Lp / B1 / B2
        crps = {}
        for name in ("L", "Lp", "B1", "B2"):
            mo = models[name]
            mu = np.maximum(mo["M"][vrow], 0.5) if name == "B1" else mo["M"][vrow]
            crps[name] = float(np.mean([nb_crps(y, u, mo["rM"]) for y, u in zip(d["M"][vrow + 1], mu)]))
        sc["crps_M_all"] = crps
        # law's share of its forecast
        share = float(np.mean(models["L"]["lawM"][vrow] / models["L"]["M"][vrow]))
        # multi-step
        H = 14
        hz = [1, 3, 7, 14]
        ms = {}
        Lm, Ac = models["L"], models["A-cal"]
        paths = {"L": {}, "A-cal": {}}
        for arm in ("L", "A-cal"):
            mo = models[arm]
            for t in sorted(origins):
                paths[arm][t] = free_run_law(builds[arm]["snaps"][t], mo["th"], mo["C"][0], mo["C"][1], mo["nu"][0],
                                             mo["nu"][1], mo["variant"], H)
        for setname, rows in (("all", vrow), ("episodes", ep_rows), ("train2022", tr22)):
            if not len(rows):
                continue
            acc = {k: {h: [] for h in hz} for k in ("L", "A-cal", "B1", "B2")}
            for t in rows:
                for h in hz:
                    if t + h >= T:
                        continue
                    y = d["M"][t + h]
                    acc["L"][h].append((paths["L"][t][h - 1, 0] - y) ** 2)
                    acc["A-cal"][h].append((paths["A-cal"][t][h - 1, 0] - y) ** 2)
                    acc["B1"][h].append((d["M"][t] - y) ** 2)
                    acc["B2"][h].append((free_run_ar(b2["M"]["nb"]["a"], b2["M"]["nb"]["b"], d["M"][t], h)[-1] - y) ** 2)
            ms[setname] = {k: {str(h): float(np.mean(v[h])) for h in hz} for k, v in acc.items()}
        # Q2: blow-up days
        q2 = {}
        for setname, rows in (("train2022", tr22), ("validation", vrow)):
            maxM = fm["max_train"]["M"]
            res = {}
            for name in ("L", "Lp", "B2"):
                mu = models[name]["M"][rows]
                y = d["M"][rows + 1]
                blow = (mu > 10 * np.maximum(y, 1)) & (mu > maxM)
                res[name] = dict(blowup_days_1step=int(blow.sum()), max_mu=float(mu.max()),
                                 max_ratio=float(np.max(mu / np.maximum(y, 1))))
            for arm in ("L",):
                blow14, mx = 0, 0.0
                for t in rows:
                    p = paths[arm][t][:, 0]
                    for h in range(1, H + 1):
                        if t + h < T:
                            y = d["M"][t + h]
                            blow14 += int(p[h - 1] > 10 * max(y, 1) and p[h - 1] > maxM)
                            mx = max(mx, p[h - 1])
                res[arm]["blowup_days_14step"] = blow14
                res[arm]["max_mu_14step"] = float(mx)
            blowb2, mxb2 = 0, 0.0
            for t in rows:
                p = free_run_ar(b2["M"]["nb"]["a"], b2["M"]["nb"]["b"], d["M"][t], H)
                for h in range(1, H + 1):
                    if t + h < T:
                        y = d["M"][t + h]
                        blowb2 += int(p[h - 1] > 10 * max(y, 1) and p[h - 1] > maxM)
                        mxb2 = max(mxb2, p[h - 1])
            res["B2"]["blowup_days_14step"] = blowb2
            res["B2"]["max_mu_14step"] = float(mxb2)
            res["observed_max"] = float(d["M"][rows + 1].max())
            res["train_max"] = maxM
            res["law_bound"] = float(models["L"]["nu"][0] + 2 * models["L"]["C"][0])
            q2[setname] = res
        # validation repeats (Q3, report only)
        reps = []
        allon = onsets
        for j, t in enumerate(allon):
            if not (vday[0] <= t <= vday[-1]):
                continue
            prev = allon[j - 1] if j > 0 else None
            rows = np.arange(max(t - 4, 0), min(t + 14, T - 1))
            y = d["M"][rows + 1]
            llL = float(np.mean(nb_logpmf(y, Lm["M"][rows], Lm["rM"])))
            llA = float(np.mean(nb_logpmf(y, Ac["M"][rows], Ac["rM"])))
            rec = dict(onset=str(dates[t]), gap_days=(int(t - prev) if prev is not None else None), llL=llL, llAcal=llA)
            if prev is not None:
                pw = slice(prev, min(prev + 15, T))
                for arm in ("L", "A-cal"):
                    hO = builds[arm]["h_O"]
                    rec["h_ratio_" + arm] = float(hO[t - 1] / max(hO[pw].max(), 1e-12))
            reps.append(rec)
        out["movements"][m] = dict(scores=sc, multistep=ms, q2=q2, val_repeats=reps, law_share_M=share,
                                   n_val_days=int(len(vrow)), n_episode_days=int(len(ep_rows)),
                                   onsets_val=[str(dates[t]) for t in onsets if vday[0] <= t <= vday[-1]])
        traces[m] = dict(dates=dates, y=d["M"], models=models, builds=builds, vrow=vrow, paths=paths, d=d)
        print("%s scored [%.0fs]" % (m, time.time() - t0), flush=True)
    out["Q3"] = q3_pairs(traces)
    with open(os.path.join(RES, "validation.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    figures(out, traces, fits)
    tables(out, fits)
    print("validation stage done in %.0fs" % (time.time() - t0))


Q3_PAIRS = [("gun", "2018-02-14", "2022-05-24"), ("abortion", "2021-09-01", "2022-05-02"),
            ("abortion", "2021-09-01", "2022-06-24")]


def q3_pairs(traces):
    res = []
    for m, d1, d2 in Q3_PAIRS:
        tr = traces[m]
        dates, d = tr["dates"], tr["d"]
        i1, i2 = int(np.where(dates == d1)[0][0]), int(np.where(dates == d2)[0][0])
        rec = dict(movement=m, first=d1, second=d2, gap_days=i2 - i1)
        w2 = np.arange(i2 - 4, i2 + 30)           # rows forecasting second - 3 .. second + 30
        for arm in ("L", "A-cal"):
            mo, F = tr["models"][arm], tr["builds"][arm]
            hO = F["h_O"]
            rec["h_ratio_" + arm] = float(hO[i2 - 1] / max(hO[i1:i1 + 61].max(), 1e-12))
            rec["ll2_" + arm] = float(np.mean(nb_logpmf(d["M"][w2 + 1], mo["M"][w2], mo["rM"])))
            rec["mse2_" + arm] = float(np.mean((mo["M"][w2] - d["M"][w2 + 1]) ** 2))
            for tag, i in (("first", i1), ("second", i2)):
                f = Field(mo["C"][0], mo["C"][1], arm != "A-cal")
                for t in range(i + 1):
                    f.window(d["Trig"][t], d["M"][t], d["Inst"][t], d["K"][t])
                p = free_run_law(f, mo["th"], mo["C"][0], mo["C"][1], mo["nu"][0], mo["nu"][1], mo["variant"], 14)
                rec["fc14_%s_%s" % (tag, arm)] = float(p[:, 0].sum())
                rec["obs14_" + tag] = float(d["M"][i + 1:i + 15].sum())
        rec["pass_a"] = rec["h_ratio_L"] < 0.2 and rec["h_ratio_L"] < rec["h_ratio_A-cal"]
        rec["pass_b"] = rec["ll2_L"] > rec["ll2_A-cal"]
        res.append(rec)
    return res


# ------------------------------------------------------------------ figures and tables
def figures(out, traces, fits):
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import guard
    os.makedirs(FIG, exist_ok=True)
    col = {"L": "#d62728", "B1": "#7f7f7f", "B2": "#1f77b4", "A-cal": "#9467bd"}
    # 1. forecast vs actual, validation, per movement
    f, axes = plt.subplots(5, 1, figsize=(12, 15), sharex=True)
    for ax, m in zip(axes, MOVEMENTS):
        tr = traces[m]
        r = tr["vrow"]
        x = np.array(tr["dates"][r + 1], dtype="datetime64[D]")
        ax.semilogy(x, tr["y"][r + 1] + 1, color="black", lw=0.7, label="observed M + 1")
        for name in ("B1", "B2", "L"):
            ax.semilogy(x, tr["models"][name]["M"][r] + 1, color=col[name], lw=0.6, alpha=0.8,
                        label={"L": "law L", "B1": "stays-put B1", "B2": "NegBin AR(1) B2"}[name] + " + 1")
        ax.set_title(m, loc="left", fontsize=10)
        ax.legend(fontsize=7, loc="upper left", ncol=4)
    f.tight_layout()
    f.savefig(os.path.join(FIG, "forecast_vs_actual_validation.png"), dpi=110)
    plt.close(f)
    # 2. squared-error ratio distributions vs stays-put (one-step, validation)
    f, axes = plt.subplots(1, 5, figsize=(16, 3.6), sharey=True)
    for ax, m in zip(axes, MOVEMENTS):
        tr = traces[m]
        r = tr["vrow"]
        y = tr["y"][r + 1]
        e1 = (tr["models"]["B1"]["M"][r] - y) ** 2
        for name in ("L", "B2"):
            e = (tr["models"][name]["M"][r] - y) ** 2
            ax.hist(np.log10((e + 1) / (e1 + 1)), bins=60, range=(-4, 4), histtype="step", color=col[name],
                    label=name + " / B1")
        ax.axvline(0, color="black", lw=0.6)
        ax.set_title(m, fontsize=9)
        ax.set_xlabel("log10 ((sq. error + 1) / (B1 sq. error + 1))", fontsize=7)
    axes[0].legend(fontsize=7)
    f.tight_layout()
    f.savefig(os.path.join(FIG, "error_ratio_vs_staysput.png"), dpi=110)
    plt.close(f)
    # 3. MSE ratio to stays-put by horizon (validation, all origins)
    f, axes = plt.subplots(1, 5, figsize=(16, 3.6))
    for ax, m in zip(axes, MOVEMENTS):
        ms = out["movements"][m]["multistep"]["all"]
        hz = [1, 3, 7, 14]
        for name in ("L", "A-cal", "B2"):
            ax.plot(hz, [ms[name][str(h)] / ms["B1"][str(h)] for h in hz], marker="o", color=col[name], label=name)
        ax.axhline(1, color="black", lw=0.6)
        ax.set_yscale("log")
        ax.set_title(m, fontsize=9)
        ax.set_xlabel("days ahead")
    axes[0].set_ylabel("MSE / stays-put MSE")
    axes[0].legend(fontsize=7)
    f.tight_layout()
    f.savefig(os.path.join(FIG, "mse_ratio_by_horizon.png"), dpi=110)
    guard.fig(12, "mse_ratio_by_horizon", f,
              "Validation (2023-2025) mean squared error of M forecasts 1, 3, 7 and 14 days ahead, divided by "
              "stays-put's, for the law L, the law without calendar relaxation (A-cal) and the NegBin AR(1). Below "
              "the line is better than stays-put.")
    plt.close(f)
    # 4. Q2 traces: immigration and Israel-Palestine, 2022 and validation, law vs B2 vs observed
    f, axes = plt.subplots(2, 1, figsize=(12, 7), sharex=True)
    for ax, m in zip(axes, ("immigration", "israel_palestine")):
        tr = traces[m]
        r = np.where(tr["dates"][1:] >= "2022-01-01")[0]
        x = np.array(tr["dates"][r + 1], dtype="datetime64[D]")
        ax.semilogy(x, tr["y"][r + 1] + 1, color="black", lw=0.6, label="observed M + 1")
        ax.semilogy(x, tr["models"]["L"]["M"][r] + 1, color=col["L"], lw=0.6, label="law L, one-step + 1")
        ax.semilogy(x, tr["models"]["B2"]["M"][r] + 1, color=col["B2"], lw=0.6, alpha=0.7, label="B2 + 1")
        bound = out["movements"][m]["q2"]["validation"]["law_bound"]
        ax.axhline(bound + 1, color=col["L"], ls="--", lw=0.8, label="law's ceiling nu + 2C")
        ax.axhline(fits["movements"][m]["max_train"]["M"] + 1, color="grey", ls=":", lw=0.8, label="training max")
        ax.axvline(np.datetime64(VAL_START), color="black", ls="--", lw=0.6)
        ax.set_title(m + " (2022 in-sample, then validation)", loc="left", fontsize=10)
        ax.legend(fontsize=7, loc="upper left", ncol=3)
    f.tight_layout()
    f.savefig(os.path.join(FIG, "q2_bounded_forecasts.png"), dpi=110)
    plt.close(f)
    # 5. Q3: fatigue and one-step forecasts across the declared pairs, L vs A-cal
    f, axes = plt.subplots(2, 2, figsize=(13, 7))
    for row, (m, d1, d2) in enumerate(Q3_PAIRS[:2]):
        tr = traces[m]
        dates = tr["dates"]
        i1, i2 = int(np.where(dates == d1)[0][0]), int(np.where(dates == d2)[0][0])
        sl = np.arange(max(i1 - 30, 0), min(i2 + 60, len(dates) - 1))
        x = np.array(dates[sl], dtype="datetime64[D]")
        ax = axes[row][0]
        for arm in ("L", "A-cal"):
            ax.plot(x, tr["builds"][arm]["h_O"][sl], color=col[arm], label="fatigue h of M pole, " + arm)
        ax.set_title("%s: fatigue, %s to %s" % (m, d1, d2), loc="left", fontsize=9)
        ax.legend(fontsize=7)
        ax = axes[row][1]
        w = np.arange(i2 - 10, i2 + 40)
        xw = np.array(dates[w + 1], dtype="datetime64[D]")
        ax.semilogy(xw, tr["y"][w + 1] + 1, color="black", lw=0.8, label="observed M + 1")
        for arm in ("L", "A-cal", "B1"):
            ax.semilogy(xw, tr["models"][arm]["M"][w] + 1, color=col[arm], lw=0.8, label=arm + " one-step + 1")
        ax.set_title("%s: second surge from %s" % (m, d2), loc="left", fontsize=9)
        ax.legend(fontsize=7)
        for lab in ax.get_xticklabels():
            lab.set_rotation(30)
    f.tight_layout()
    f.savefig(os.path.join(FIG, "q3_reignition.png"), dpi=110)
    plt.close(f)


def fmt(v, nd=2):
    if v is None:
        return "—"
    if isinstance(v, float) and (abs(v) >= 1e4 or (0 < abs(v) < 1e-2)):
        return "%.3g" % v
    return ("%." + str(nd) + "f") % v


def tables(out, fits):
    L = []
    L.append("# Tables: practice evaluation of the repaired Unified Law (generated by `py/evaluate.py validate`)\n")
    L.append("Agent-generated from `results/validation.json` and `results/fits.json`, run %s. Validation window "
             "2023-01-01 to 2025-12-22; fits on 2017–2022. M is the primary target. Ratios are to B1 (stays-put); "
             "below 1 is better for MSE and CRPS. Log score: mean negative-binomial log-likelihood per day (higher "
             "is better), Poisson for B2p.\n" % out["run"])
    for setname, title in (("episodes", "Table 1. One-step, M, active-episode days (the Q1 rule)"),
                           ("all", "Table 2. One-step, M, all validation days")):
        L.append("## %s\n" % title)
        L.append("| Movement | days | MSE B1 | MSE B2 | MSE L | L/B1 | B2/B1 | Lp/B1 | log score B1 | B2 | B2p | L | Lp | Q1 win |")
        L.append("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")
        wins = 0
        for m in MOVEMENTS:
            mm = out["movements"][m]
            s = mm["scores"][setname]
            if s is None:
                L.append("| %s | 0 | — |" % m)
                continue
            s = s["M"]
            win = (s["L"]["mse"] < s["B1"]["mse"] and s["L"]["mse"] < s["B2"]["mse"] and
                   s["L"]["ll"] > s["B1"]["ll"] and s["L"]["ll"] > s["B2"]["ll"])
            wins += win
            n = mm["n_episode_days"] if setname == "episodes" else mm["n_val_days"]
            L.append("| %s | %d | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
                m, n, fmt(s["B1"]["mse"], 1), fmt(s["B2"]["mse"], 1), fmt(s["L"]["mse"], 1),
                fmt(s["L"]["mse"] / s["B1"]["mse"]), fmt(s["B2"]["mse"] / s["B1"]["mse"]),
                fmt(s["Lp"]["mse"] / s["B1"]["mse"]), fmt(s["B1"]["ll"]), fmt(s["B2"]["ll"]), fmt(s["B2p"]["ll"]),
                fmt(s["L"]["ll"]), fmt(s["Lp"]["ll"]), "yes" if win else "no"))
        L.append("\nLaw wins (MSE below both baselines and log score above both): **%d of 5**%s.\n" % (
            wins, " (declared rule: 4 of 5)" if setname == "episodes" else " (no rule)"))
    L.append("## Table 3. One-step, K (counter), all validation days\n")
    L.append("| Movement | MSE B1 | MSE B2 | MSE L | L/B1 | log score B1 | B2 | L |")
    L.append("|---|---|---|---|---|---|---|---|")
    for m in MOVEMENTS:
        s = out["movements"][m]["scores"]["all"]["K"]
        L.append("| %s | %s | %s | %s | %s | %s | %s | %s |" % (m, fmt(s["B1"]["mse"], 3), fmt(s["B2"]["mse"], 3),
                 fmt(s["L"]["mse"], 3), fmt(s["L"]["mse"] / s["B1"]["mse"]), fmt(s["B1"]["ll"]), fmt(s["B2"]["ll"]),
                 fmt(s["L"]["ll"])))
    L.append("\n## Table 4. Ablations, one-step M, all validation days (MSE ratio to B1; log score)\n")
    L.append("| Movement | L | A-cal (no calendar relaxation) | A-poles (no M←K term) | A-quad (one baseline) | L log score | A-cal | A-poles | A-quad |")
    L.append("|---|---|---|---|---|---|---|---|---|")
    for m in MOVEMENTS:
        s = out["movements"][m]["scores"]["all"]["M"]
        b = s["B1"]["mse"]
        L.append("| %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (m, fmt(s["L"]["mse"] / b), fmt(s["A-cal"]["mse"] / b),
                 fmt(s["A-poles"]["mse"] / b), fmt(s["A-quad"]["mse"] / b), fmt(s["L"]["ll"]), fmt(s["A-cal"]["ll"]),
                 fmt(s["A-poles"]["ll"]), fmt(s["A-quad"]["ll"])))
    L.append("\n## Table 5. Multi-step, M, MSE ratio to stays-put by days ahead (validation, all origins / episode origins)\n")
    L.append("| Movement | set | L h1 | h3 | h7 | h14 | A-cal h1 | h3 | h7 | h14 | B2 h1 | h3 | h7 | h14 |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")
    for m in MOVEMENTS:
        for setname in ("all", "episodes"):
            ms = out["movements"][m]["multistep"].get(setname)
            if not ms:
                continue
            cells = []
            for name in ("L", "A-cal", "B2"):
                cells += [fmt(ms[name][h] / ms["B1"][h]) for h in ("1", "3", "7", "14")]
            L.append("| %s | %s | %s |" % (m, setname, " | ".join(cells)))
    L.append("\n## Table 6. CRPS of the one-step M forecast against the county-by-week model (not like-for-like)\n")
    L.append("| Movement | CRPS B1 | CRPS L | L/B1 | Lp/B1 | B2/B1 | county-by-week L3/B1 (CRPS, weekly, h 1–12, 2022–2024) |")
    L.append("|---|---|---|---|---|---|---|")
    county = {"blm": 0.919, "gun": 1.252, "abortion": 0.956, "immigration": 51.92, "israel_palestine": 2.964}
    for m in MOVEMENTS:
        c = out["movements"][m]["scores"]["crps_M_all"]
        L.append("| %s | %s | %s | %s | %s | %s | %s |" % (m, fmt(c["B1"]), fmt(c["L"]), fmt(c["L"] / c["B1"]),
                 fmt(c["Lp"] / c["B1"]), fmt(c["B2"] / c["B1"]), fmt(county[m])))
    L.append("\n## Table 7. Q2: bounded forecasts (M)\n")
    L.append("A blow-up day: forecast mean above both 10 × max(observed, 1) and the training maximum.\n")
    L.append("| Movement | period | observed max | training max | law ceiling ν+2C | L max 1-step | L max 14-step | L blow-ups 1-step | L blow-ups 14-step | B2 max 1-step | B2 blow-ups 1-step | B2 blow-ups 14-step |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|")
    for m in MOVEMENTS:
        for per in ("train2022", "validation"):
            q = out["movements"][m]["q2"][per]
            L.append("| %s | %s | %s | %s | %s | %s | %s | %d | %d | %s | %d | %d |" % (
                m, per, fmt(q["observed_max"], 0), fmt(q["train_max"], 0), fmt(q["law_bound"], 0),
                fmt(q["L"]["max_mu"], 1), fmt(q["L"]["max_mu_14step"], 1), q["L"]["blowup_days_1step"],
                q["L"]["blowup_days_14step"], fmt(q["B2"]["max_mu"], 1), q["B2"]["blowup_days_1step"],
                q["B2"]["blowup_days_14step"]))
    L.append("\n## Table 8. Q3: re-ignition at the declared pairs (training window, in-sample)\n")
    L.append("| Movement | first | second | gap (days) | h ratio L | h ratio A-cal | log score 2nd window L | A-cal | 14-day sum after 1st: obs | L | A-cal | after 2nd: obs | L | A-cal | (a) | (b) |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")
    for r in out["Q3"]:
        L.append("| %s | %s | %s | %d | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
            r["movement"], r["first"], r["second"], r["gap_days"], fmt(r["h_ratio_L"], 3), fmt(r["h_ratio_A-cal"], 3),
            fmt(r["ll2_L"]), fmt(r["ll2_A-cal"]), fmt(r["obs14_first"], 0), fmt(r["fc14_first_L"], 0),
            fmt(r["fc14_first_A-cal"], 0), fmt(r["obs14_second"], 0), fmt(r["fc14_second_L"], 0),
            fmt(r["fc14_second_A-cal"], 0), "pass" if r["pass_a"] else "fail", "pass" if r["pass_b"] else "fail"))
    L.append("\n## Table 9. Validation-window repeat surges (report only)\n")
    L.append("| Movement | onset | gap since previous onset (days) | h ratio L | h ratio A-cal | log score L | A-cal |")
    L.append("|---|---|---|---|---|---|---|")
    for m in MOVEMENTS:
        for r in out["movements"][m]["val_repeats"]:
            L.append("| %s | %s | %s | %s | %s | %s | %s |" % (m, r["onset"], r["gap_days"], fmt(r.get("h_ratio_L"), 3),
                     fmt(r.get("h_ratio_A-cal"), 3), fmt(r["llL"]), fmt(r["llAcal"])))
    L.append("\n## Table 10. Fitted values (training window), law L per movement\n")
    L.append("| Movement | C_M | C_K | " + " | ".join(NAMES) + " | ν_M | ν_K | r_M | r_K | train log-lik L | B1 | B2 | law's share of M forecast (validation mean) |")
    L.append("|" + "---|" * (19) )
    for m in MOVEMENTS:
        fm = fits["movements"][m]
        Lf = fm["law"]["L"]
        th, nu_M, nu_K, r_M, r_K = unpack(np.array(Lf["z"]), "full")
        L.append("| %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |" % (
            m, fmt(Lf["C_M"], 1), fmt(Lf["C_K"], 1), " | ".join(fmt(float(v)) for v in th), fmt(float(nu_M), 3),
            fmt(float(nu_K), 3), fmt(float(r_M), 3), fmt(float(r_K), 3), fmt(Lf["ll"], 1),
            fmt(fm["B1"]["M"]["ll"] + fm["B1"]["K"]["ll"], 1), fmt(fm["B2"]["M"]["nb"]["ll"] + fm["B2"]["K"]["nb"]["ll"], 1),
            fmt(out["movements"][m]["law_share_M"], 3)))
    L.append("\nPooled Lp, shared θ: " + ", ".join("%s %s" % (n, fmt(v)) for n, v in zip(NAMES, fits["Lp"]["theta"])) + ".\n")
    with open(os.path.join(ROOT, "TABLES.md"), "w") as fh:
        fh.write("\n".join(L) + "\n")


if __name__ == "__main__":
    stage = sys.argv[1] if len(sys.argv) > 1 else ""
    {"inputs": inputs_stage, "train": train_stage, "freeze": freeze_stage, "validate": validate_stage}[stage]()
