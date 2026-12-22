"""Learned mapping onto a fixed geometry (development stage), as fixed in
obelisk-v2 lab/specs/learned-mapping-protocol.md (sealed in SEAL.txt before any fit).

Imported from obelisk-v2/lab/iv_hunt/learned_map.py. It is a legacy stand-in, not an ObeliskSystem
trainer (mask footprints, Gaussian rival couplings, CMA-ES); see
theory/dynamics/pre-benchmark-engineering-spec.md section 3.1.

Its two domains need obelisk-v2 data that is not vendored here:
  * Umpire: <v2 root>/lab/umpire_boundary/perimeter/calls.npz
  * Vol:    <v2 root>/lab/iv_hunt/surface_loop.py (and its feedback, hunt, data_surface* siblings)
The v2 root is $OBELISK_V2_ROOT, or the sibling checkout ../obelisk-v2 by default. Both are resolved
only when a domain is constructed, so the geometry, parametrisation and optimizer import without v2.

Run: PYTHONPATH=. .venv/bin/python -m engine.learned_map.learned_map umpire|vol [budget_per_start]
"""
import importlib
import json
import os
import sys
import time

import numpy as np
from scipy.special import expit

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))


def v2_root():
    """The obelisk-v2 checkout that holds this trainer's domain data."""
    return os.environ.get("OBELISK_V2_ROOT", os.path.join(os.path.dirname(ROOT), "obelisk-v2"))


def surface_loop():
    """Import obelisk-v2's iv_hunt/surface_loop.py (the Vol domain), or explain what is missing."""
    iv_hunt = os.path.join(v2_root(), "lab", "iv_hunt")
    if not os.path.isfile(os.path.join(iv_hunt, "surface_loop.py")):
        raise ImportError(
            f"surface_loop.py not found under {iv_hunt}; the Vol domain needs obelisk-v2 "
            "(set OBELISK_V2_ROOT to its checkout)")
    if iv_hunt not in sys.path:
        sys.path.insert(0, iv_hunt)
    return importlib.import_module("surface_loop")

GEOMS = ("cone", "cone_sym", "cylinder", "sphere", "disk", "plane", "r3")
RES = 64
CHECKPOINTS = (30, 60, 120, 240, 480)


# ---------- geometry ----------

_H = (np.arange(RES)[:, None] + 0.5) / RES
_TH = (np.arange(RES)[None, :] + 0.5) * 2 * np.pi / RES
_AREA = np.broadcast_to(1 - _H, (RES, RES)).ravel()


def cone_masks(theta, a, b):
    """Umpire footprint geometry (lab/umpire_boundary/feedback/run.py) at continuous angle theta."""
    M = np.zeros((len(theta), RES * RES), bool)
    for i, (t, aa, bb) in enumerate(zip(theta, a, b)):
        angle = _TH - t
        radius = 1 - bb
        inward = radius - (1 - _H) * np.cos(angle)
        down = aa - _H
        transverse = (1 - _H) * np.sin(angle)
        cone = (inward + down >= 0) & (2 * inward * down >= transverse ** 2)
        visible = radius * np.cos(angle) + aa >= 1
        M[i] = ((bb <= _H) & (_H <= aa) & cone & visible).ravel()
    return M


def cone_coupling(theta, m, w, sym):
    a = np.minimum(m + w, 0.99); b = np.maximum(m - w, 0.01)
    M = cone_masks(theta, a, b).astype(np.float32)
    S = (M * _AREA.astype(np.float32)) @ M.T
    d = np.diag(S).astype(np.float64).copy()
    empty = d <= 0
    d[empty] = 1.0
    S = S.astype(np.float64)
    if sym:
        C = S / np.sqrt(np.outer(d, d))
    else:
        C = S / d[:, None]          # read of i per unit write of k
    C[empty, :] = 0; C[:, empty] = 0
    C[np.diag_indices_from(C)] = 1.0
    return C


def gaussian(D2, ell):
    return np.exp(-D2 / (2 * ell * ell))


def coupling(geom, o, width):
    o1, o2, o3 = o[:, 0], o[:, 1], o[:, 2]
    if geom in ("cone", "cone_sym"):
        th = np.arctan2(o2, o1) % (2 * np.pi)
        m = 0.05 + 0.9 * expit(o3)
        return cone_coupling(th, m, width, geom == "cone_sym")
    if geom == "cylinder":
        th = np.arctan2(o2, o1)
        dth = np.angle(np.exp(1j * (th[:, None] - th[None, :])))
        return gaussian(dth ** 2 + (o3[:, None] - o3[None, :]) ** 2, width)
    if geom == "sphere":
        th = np.arctan2(o2, o1); ph = np.pi * expit(o3)
        v = np.stack([np.sin(ph) * np.cos(th), np.sin(ph) * np.sin(th), np.cos(ph)], 1)
        ang = np.arccos(np.clip(v @ v.T, -1, 1))
        return gaussian(ang ** 2, width)
    if geom == "disk":
        th = np.arctan2(o2, o1); r = 0.95 * expit(o3)
        p = np.stack([r * np.cos(th), r * np.sin(th)], 1)
        sq = ((p[:, None, :] - p[None, :, :]) ** 2).sum(-1)
        den = (1 - r[:, None] ** 2) * (1 - r[None, :] ** 2)
        dist = np.arccosh(1 + 2 * sq / den)
        return gaussian(dist ** 2, width)
    if geom == "plane":
        p = np.stack([o1, o2], 1)
        return gaussian(((p[:, None] - p[None, :]) ** 2).sum(-1), width)
    if geom == "r3":
        return gaussian(((o[:, None] - o[None, :]) ** 2).sum(-1), width)
    raise ValueError(geom)


# ---------- domains ----------

class Umpire:
    n_units = 512

    def __init__(self):
        path = os.path.join(v2_root(), "lab", "umpire_boundary", "perimeter", "calls.npz")
        if not os.path.isfile(path):
            raise FileNotFoundError(f"{path} not found; the Umpire domain needs obelisk-v2 "
                                    "(set OBELISK_V2_ROOT to its checkout)")
        d = np.load(path)
        self.d = {k: d[k] for k in d.files}
        s = np.arange(512) // 16; k = np.arange(512) % 16
        dd = (k - 7.5) / 7.5
        self.F = np.stack([np.cos(2 * np.pi * s / 32), np.sin(2 * np.pi * s / 32),
                           np.cos(4 * np.pi * s / 32), np.sin(4 * np.pi * s / 32), dd, dd ** 2], 1)
        self.targets = {"S1": (2 * np.pi * (s + 0.5) / 32, 0.3 + 0.4 * (k + 0.5) / 16),
                        "S2": (np.pi * (k + 0.5) / 16, 0.3 + 0.4 * (s + 0.5) / 32)}
        yr = self.d["date"] // 10000
        dev = yr == 2020
        cnt = np.bincount(self.d["cell"][dev], minlength=512)
        st = np.bincount(self.d["cell"][dev], weights=self.d["y"][dev], minlength=512)
        self.base = np.log((st + 1) / (cnt - st + 1))
        self.splits = {"dev": self._prep(yr == 2020), "test": self._prep(yr == 2021)}

    def _prep(self, mask):
        idx = np.flatnonzero(mask)
        order = np.lexsort((self.d["pitch"][idx], self.d["pa"][idx], self.d["game"][idx],
                            self.d["date"][idx], self.d["ump"][idx]))
        idx = idx[order]
        ump = self.d["ump"][idx]
        umps, start, counts = np.unique(ump, return_index=True, return_counts=True)
        T = counts.max()
        cell = np.full((len(umps), T), -1, int); y = np.zeros((len(umps), T))
        for i, (s0, c) in enumerate(zip(start, counts)):
            cell[i, :c] = self.d["cell"][idx[s0:s0 + c]]
            y[i, :c] = self.d["y"][idx[s0:s0 + c]]
        return {"cell": cell, "y": y, "n": counts, "umps": umps}

    def run(self, C, gain, rho, split, per_unit=False):
        sp = self.splits[split]
        cell, y = sp["cell"], sp["y"]
        U, T = cell.shape
        R = np.zeros((U, 512))
        se = np.zeros(U)
        rows = np.arange(U)
        for t in range(T):
            act = cell[:, t] >= 0
            if not act.any():
                break
            u = rows[act]; k = cell[act, t]; yy = y[act, t]
            L = self.base[k] + R[u, k]
            p = expit(L)
            se[u] += (p - yy) ** 2
            s = np.zeros(len(u)); h = gain / 4
            em = lambda s_: yy - expit(L + s_)
            for _ in range(4):
                k1 = em(s); k2 = em(s + h * k1 / 2); k3 = em(s + h * k2 / 2); k4 = em(s + h * k3)
                s = s + h * (k1 + 2 * k2 + 2 * k3 + k4) / 6
            R[u] += C[:, k].T * s[:, None]
            R[u] *= rho
        per = se / sp["n"]
        return per if per_unit else float(per.mean())


class Vol:
    def __init__(self):
        SL = self.SL = surface_loop()
        self.n_units = SL.N_CELLS
        mer = np.array([m for m, _ in SL.CELLS]); h = np.array([hh for _, hh in SL.CELLS])
        e = mer // 2; om = np.where(mer % 2 == 1, 1.0, -1.0); ax = (0.9 - h) / 0.25; u = ax / 3
        self.F = np.stack([om, e / 2, om * u, u, u ** 2, e * u], 1)
        self.targets = {"S1": (mer * np.pi / 3, h), "S2": (np.pi * u, 0.15 + 0.75 * mer / 5)}
        self.splits = {}
        for split, d in (("dev", "data_surface"), ("test", "data_surface_test")):
            stocks, windows, chains = SL.load(d)
            self.splits[split] = SL.streams(SL.build_windows(windows, chains))

    def run(self, C, gain, rho, split, per_unit=False):
        st = self.splits[split]
        out = {}
        for sym in sorted(st):
            p = self.SL.run_stock(st[sym], C, gain, rho, "closed")
            if not p.size:
                continue
            yv = np.concatenate([o[2] for o in st[sym] if len(o[1])])
            out[sym] = (float(((p - yv) ** 2).sum()), len(yv))
        if per_unit:
            return out
        return sum(v[0] for v in out.values()) / sum(v[1] for v in out.values())


# ---------- parametrisation ----------

def chart_targets(geom, theta, h):
    c, s = np.cos(theta), np.sin(theta)
    lg = lambda x: np.log(np.clip(x, 1e-3, 1 - 1e-3) / (1 - np.clip(x, 1e-3, 1 - 1e-3)))
    if geom in ("cone", "cone_sym"):
        return np.stack([c, s, lg((h - 0.05) / 0.9)], 1)
    if geom == "cylinder":
        return np.stack([c, s, 2 * (h - 0.5)], 1)
    if geom in ("sphere", "disk"):
        return np.stack([c, s, lg(h)], 1)
    if geom == "plane":
        return np.stack([(0.3 + h) * c, (0.3 + h) * s, np.zeros_like(h)], 1)
    if geom == "r3":
        return np.stack([c, s, 2 * (h - 0.5)], 1)


def init_params(dom, geom, start):
    th, h = dom.targets[start]
    T = chart_targets(geom, th, h)
    X = np.hstack([dom.F, np.ones((len(dom.F), 1))])
    A = np.linalg.lstsq(X, T, rcond=None)[0]            # 7 x 3
    w0 = 0.15 if geom.startswith("cone") else 0.5
    return np.concatenate([A.T.ravel(), [np.log(w0), np.log(0.03), np.log(0.995 / 0.005)]])


def unpack(dom, p):
    A = p[:21].reshape(3, 7)
    X = np.hstack([dom.F, np.ones((len(dom.F), 1))])
    o = X @ A.T
    width = float(np.clip(np.exp(p[21]), 1e-3, 10))
    gain = float(np.clip(np.exp(p[22]), 1e-5, 2.0))
    rho = float(np.clip(expit(p[23]), 0.5, 1.0))
    return o, width, gain, rho


def evaluate(dom, geom, p, split="dev", per_unit=False, hand=None):
    if hand is not None:      # fixed hand placement; p holds only width, gain, rho
        th, h = hand
        width = float(np.clip(np.exp(p[0]), 1e-3, 0.4)); gain = float(np.clip(np.exp(p[1]), 1e-5, 2))
        rho = float(np.clip(expit(p[2]), 0.5, 1.0))
        C = cone_coupling(th % (2 * np.pi), h, width, False)
    else:
        o, width, gain, rho = unpack(dom, p)
        if geom.startswith("cone"):
            width = min(width, 0.4)
        C = coupling(geom, o, width)
    with np.errstate(all="ignore"):
        v = dom.run(C, gain, rho, split, per_unit)
    if not per_unit and not np.isfinite(v):
        return 1e3
    return v


# ---------- separable CMA-ES ----------

def sep_cmaes(f, x0, sigma, budget, seed):
    rng = np.random.default_rng(seed)
    n = len(x0); lam = 4 + int(3 * np.log(n)); mu = lam // 2
    wts = np.log(mu + 0.5) - np.log(np.arange(1, mu + 1)); wts /= wts.sum(); mueff = 1 / (wts ** 2).sum()
    cs = (mueff + 2) / (n + mueff + 5); ds = 1 + cs + 2 * max(0, np.sqrt((mueff - 1) / (n + 1)) - 1)
    cc = 4 / (n + 4); c1 = 2 / ((n + 1.3) ** 2 + mueff) * (n + 2) / 3
    cmu = min(1 - c1, 2 * (mueff - 2 + 1 / mueff) / ((n + 2) ** 2 + mueff) * (n + 2) / 3)
    chi = np.sqrt(n) * (1 - 1 / (4 * n) + 1 / (21 * n * n))
    m = x0.copy(); D = np.ones(n); ps = np.zeros(n); pc = np.zeros(n)
    best = (f(m), m.copy()); evals = 1; trace = [(1, best[0])]
    while evals < budget:
        k = min(lam, budget - evals)
        z = rng.standard_normal((k, n)); xs = m + sigma * D * z
        fs = np.array([f(x) for x in xs]); evals += k
        for x, fx in zip(xs, fs):
            if fx < best[0]:
                best = (fx, x.copy())
        trace.append((evals, best[0]))
        if k < lam:
            break
        order = np.argsort(fs)[:mu]
        zsel = z[order]; old = m
        m = m + sigma * D * (wts @ zsel)
        zw = wts @ zsel
        ps = (1 - cs) * ps + np.sqrt(cs * (2 - cs) * mueff) * zw
        hs = np.linalg.norm(ps) / np.sqrt(1 - (1 - cs) ** (2 * evals / lam)) < (1.4 + 2 / (n + 1)) * chi
        pc = (1 - cc) * pc + hs * np.sqrt(cc * (2 - cc) * mueff) * (m - old) / sigma
        D2 = (1 - c1 - cmu) * D ** 2 + c1 * pc ** 2 + cmu * (wts @ (D * zsel) ** 2)
        D = np.sqrt(np.maximum(D2, 1e-12))
        sigma *= np.exp((cs / ds) * (np.linalg.norm(ps) / chi - 1))
    return best, trace


def main():
    which = sys.argv[1]
    budget = int(sys.argv[2]) if len(sys.argv) > 2 else 240
    dom = Umpire() if which == "umpire" else Vol()
    out = {"domain": which, "budget_per_start": budget, "arms": {}}
    base_eval = dom.run(np.eye(dom.n_units), 0.0, 1.0, "test", per_unit=True)
    out["base_test"] = float(np.mean(base_eval)) if which == "umpire" else \
        sum(v[0] for v in base_eval.values()) / sum(v[1] for v in base_eval.values())
    t0 = time.time()
    results = {}
    for geom in GEOMS + ("hand_cone",):
        runs = []
        for si, start in enumerate(("S1", "S2")):
            if geom == "hand_cone":
                if start == "S2":
                    continue
                th, h = dom.targets["S1"]
                f = lambda p: evaluate(dom, geom, p, hand=(th, h))
                x0 = np.array([np.log(0.15), np.log(0.03), np.log(0.995 / 0.005)])
                (bv, bx), trace = sep_cmaes(f, x0, 0.3, 2 * budget, seed=si)
            else:
                f = lambda p: evaluate(dom, geom, p)
                (bv, bx), trace = sep_cmaes(f, init_params(dom, geom, start), 0.3, budget, seed=si)
            runs.append({"start": start, "dev": bv, "x": bx, "trace": trace})
            print(f"[{time.time() - t0:.0f}s] {which} {geom} {start} dev={bv:.6f}", flush=True)
        best = min(runs, key=lambda r: r["dev"])
        hand = (dom.targets["S1"] if geom == "hand_cone" else None)
        per = evaluate(dom, geom, best["x"], "test", per_unit=True, hand=hand)
        tests = {r["start"]: float(np.mean(evaluate(dom, geom, r["x"], "test", per_unit=True, hand=hand)))
                 if which == "umpire" else None for r in runs}
        results[geom] = {"per": per, "best_start": best["start"], "dev": float(best["dev"]),
                         "x": best["x"].tolist(), "runs": [{"start": r["start"], "dev": float(r["dev"]),
                                                             "trace": r["trace"]} for r in runs],
                         "test_by_start_umpire": tests}
    # scores and paired intervals against cone
    rng = np.random.default_rng(2000)
    if which == "umpire":
        keys = np.arange(len(results["cone"]["per"]))
        val = lambda g, idx: float(np.mean(results[g]["per"][idx]))
    else:
        keys = np.array(sorted(results["cone"]["per"]))
        val = lambda g, idx: sum(results[g]["per"][k][0] for k in keys[idx]) / sum(results[g]["per"][k][1] for k in keys[idx])
    full = np.arange(len(keys))
    boots = [rng.integers(0, len(keys), len(keys)) for _ in range(2000)]
    for g, r in results.items():
        r["test"] = val(g, full)
        if g != "cone":
            diffs = [val("cone", b) - val(g, b) for b in boots]
            r["cone_minus_this"] = [val("cone", full) - r["test"], [float(np.quantile(diffs, 0.025)), float(np.quantile(diffs, 0.975))]]
        out["arms"][g] = {k: v for k, v in r.items() if k != "per"}
    if which == "umpire":
        for g in ("cone", "cone_sym"):
            o, w, gain, rho = unpack(dom, np.array(results[g]["x"]))
            th = np.arctan2(o[:, 1], o[:, 0]); s = np.arange(512) // 16; k = np.arange(512) % 16
            out["arms"][g]["placement_check"] = {
                "corr_cos_theta_with_cos_sector": float(np.corrcoef(np.cos(th), np.cos(2 * np.pi * s / 32))[0, 1]),
                "corr_height_logit_with_distance": float(np.corrcoef(o[:, 2], k)[0, 1]),
                "corr_height_logit_with_sector_cos": float(np.corrcoef(o[:, 2], np.cos(2 * np.pi * s / 32))[0, 1]),
                "width": w, "gain": gain, "rho": rho}
    print(json.dumps({g: {"dev": a["dev"], "test": a["test"], "cone_minus_this": a.get("cone_minus_this")}
                      for g, a in out["arms"].items()}, indent=1), "\nbase_test", out["base_test"], flush=True)
    json.dump(out, open(os.path.join(HERE, f"learned_map_{which}.json"), "w"), indent=1, default=float)


if __name__ == "__main__":
    main()
