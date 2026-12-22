"""Full-construction Obelisk on umpire calls. Every canon element is in the loop (see README checklist).

A ([R-001]): the rulebook strike zone, fixed and external. It defines the frame: rulebook-normalized
  (u, v), polarity angle theta = atan2(v, u) about A's centre ([R-007]), and the signed distance
  delta = max(|u|, |v|) - 1 to A's edge. A's edge is the cone boundary Gamma (delta = 0 <-> d = 0).
Interior field (facts, falsifiable, [R-018], [R-023]): x = Q a on the cone interior. A pitch inside A
  is a fact located at the interior point Phi(P) of its expression site P, and is read there: x(Phi(P)).
Exterior field (expressions, [R-009]): cells are fixed exterior sites with two setpoints
  ([R-004], [R-005]). An umpire's call is an expression at site P = (1 - b, theta, a) with
  a = h(context) and departure d = a - b = kappa |delta|. A pitch outside A is read at its expression
  site through the native returns of the cells it sits in: sum_i w_i(P) (S a)_i.
Cells ([R-027], [R-033], [R-034]): sites come from a populated expression space (k-means on 2023
  expression sites); profiles are the smooth two-anchor native profiles (peaks at P_r, P_v; wide-span
  allowed). Placement heights h(context) and kappa are learned on 2023 (league log-loss).
Paired bridge ([R-031], [R-032]): complex exterior amplitude a, interior x = Q a; between calls
  a_dev <- exp(-(gamma + lam L + i th L) dtau) a_dev with dtau = days + c_pitch (classical time),
  L = S^+ A S^+ the cells' 3D stiffness (whitened), phase carried in Im a.
Cast-footprint loop ([R-025]): each call writes back through the same footprint row it was read
  with, under the persistent evidence-holding binary law (tracked precision = the loop's exact
  equilibrium, theory/dynamics/constraint-field.md Theorem 1), never a single forgetful step.
L1: 1 on every regular-season call. L2 ([R-026]): per umpire, a cell writes only once that umpire has
  expressed at it. L3 ([R-008]): departure readouts (implied 50% crossing vs A's edge) per face.
The league field (all umpires, 2023) is the field's own prior state: no non-Obelisk baseline sits
  underneath, and the readout is sigma(c_side + Re(row . a)) with one intercept per field.
"""
from __future__ import annotations

import math
from typing import Dict, List, Tuple

import numpy as np

from engine.coherent_bridge.roughness import roughness
from engine.coherent_bridge.smooth_profiles import SmoothCell, normalized_values, smooth_operators

TAU = 2.0 * math.pi
BALL_R, HALF_W = 0.121, 0.708
DATA = "/private/tmp/obelisk-umpire-zone-field/calls_{}.npz"


# ------------------------------------------------------------------------------------ data and A's frame


def load(year: int) -> Dict[str, np.ndarray]:
    d = dict(np.load(DATA.format(year)))
    u = d["plate_x"] / (HALF_W + BALL_R)
    v = (d["plate_z"] - 0.5 * (d["sz_bot"] + d["sz_top"])) / (0.5 * (d["sz_top"] - d["sz_bot"]) + BALL_R)
    d["u"], d["v"] = u, v
    d["delta"] = np.maximum(np.abs(u), np.abs(v)) - 1.0
    d["theta"] = np.arctan2(v, u) % TAU
    horiz = np.abs(u) >= np.abs(v)
    d["face"] = np.where(horiz, np.where(u >= 0, 0, 2), np.where(v >= 0, 1, 3)).astype(np.int64)
    b, s = d["balls"], d["strikes"]
    d["count_bucket"] = np.where(s > b, 0, np.where(s == b, 1, 2)).astype(np.int64)
    d["context"] = d["count_bucket"] * 2 + d["stand_left"]
    d["inside"] = d["delta"] < 0.0
    return d


def sites(d, heights: np.ndarray, kappa: float) -> Dict[str, np.ndarray]:
    """Expression site P = (1 - b, theta, a) of every pitch, its partner Phi(P) and Cartesian forms."""
    a = heights[d["context"]]
    dep = np.minimum(kappa * np.abs(d["delta"]), 0.95 * a)
    b = a - dep
    th = d["theta"]
    c, s = np.cos(th), np.sin(th)
    p_cart = np.stack([(1 - b) * c, (1 - b) * s, a], -1)          # exterior site P
    partner = np.stack([(1 - a) * c, (1 - a) * s, b], -1)          # Phi(P), inside the cone
    return {"a": a, "b": b, "theta": th, "dep": dep, "P": p_cart, "Phi": partner}


# ------------------------------------------------------------------------------------ cells from the expression space


def kmeans_cells(st, m: int, seed: int = 0, iters: int = 40) -> List[SmoothCell]:
    """Cells = k-means centres of populated expression sites (Cartesian P plus departure)."""
    rng = np.random.default_rng(seed)
    X = np.column_stack([st["P"], st["dep"]])
    cen = X[rng.choice(len(X), m, replace=False)]
    for _ in range(iters):
        d2 = ((X[:, None, :] - cen[None, :, :]) ** 2).sum(-1) if len(X) < 60000 else None
        if d2 is None:
            lab = np.concatenate([((X[i:i + 50000, None, :] - cen[None]) ** 2).sum(-1).argmin(1)
                                  for i in range(0, len(X), 50000)])
        else:
            lab = d2.argmin(1)
        for k in range(m):
            sel = lab == k
            cen[k] = X[sel].mean(0) if sel.any() else X[rng.integers(len(X))]
    cells = []
    for x, y, a, dep in cen:
        th = math.atan2(y, x) % TAU
        dep = min(max(dep, 0.0), 0.95 * a)
        cells.append(SmoothCell(a=float(a), b=float(a - dep), theta=th))
    return cells


# ------------------------------------------------------------------------------------ operators and reading rows


class Construction:
    """Cells, their exact 3D operators, and the reading rows of every pitch."""

    def __init__(self, cells: List[SmoothCell], orders=(24, 20, 48)):
        self.cells = cells
        self.ops = smooth_operators(cells, orders=orders)
        r = roughness(self.ops.G, self.ops.A)
        self.G, self.A, self.S, self.Sp, self.L = self.ops.G, self.ops.A, r["S"], r["S_pinv"], r["L"]
        lam = np.linalg.eigvalsh(self.L)
        self.L = self.L / np.median(lam[lam > 1e-9 * lam.max()])
        self.mu, self.V = np.linalg.eigh(0.5 * (self.L + self.L.T))
        self.rank = r["rank"]
        self.site_xyz = np.array([[(1 - c.b) * math.cos(c.theta), (1 - c.b) * math.sin(c.theta), c.a, c.a - c.b]
                                  for c in cells])
        nn = np.sort(((self.site_xyz[:, None] - self.site_xyz[None]) ** 2).sum(-1), 1)[:, 1]
        self.bandwidth = float(np.sqrt(np.median(nn)))

    def rows(self, st, inside: np.ndarray, chunk: int = 20000) -> np.ndarray:
        """Reading row g per pitch so that the reading is Re(g . a).

        inside: g = S^+ phi(Phi(P))       (interior fact field at the partner point)
        outside: g = S w(P)               (native returns of the cells the expression site sits in)
        """
        n, m = len(inside), len(self.cells)
        out = np.zeros((n, m))
        idx_in = np.flatnonzero(inside)
        for s in range(0, len(idx_in), chunk):
            sl = idx_in[s:s + chunk]
            out[sl] = normalized_values(st["Phi"][sl], self.ops) @ self.Sp
        idx_out = np.flatnonzero(~inside)
        X = np.column_stack([st["P"], st["dep"]])
        for s in range(0, len(idx_out), chunk):
            sl = idx_out[s:s + chunk]
            d2 = ((X[sl, None, :] - self.site_xyz[None]) ** 2).sum(-1)
            w = np.exp(-0.5 * d2 / self.bandwidth ** 2)
            keep = np.argsort(d2, 1)[:, :4]
            mask = np.zeros_like(w, dtype=bool)
            np.put_along_axis(mask, keep, True, 1)
            w = np.where(mask, w, 0.0)
            w /= np.maximum(w.sum(1, keepdims=True), 1e-300)
            out[sl] = w @ self.S
        return out

    def home_cell(self, st, inside: np.ndarray) -> np.ndarray:
        """The cell an expression lands in (nearest site), for L2 activation."""
        X = np.column_stack([st["P"], st["dep"]])
        return np.concatenate([((X[i:i + 50000, None, :] - self.site_xyz[None]) ** 2).sum(-1).argmin(1)
                               for i in range(0, len(X), 50000)])


# ------------------------------------------------------------------------------------ league field (the prior state)


def fit_league_field(rows: np.ndarray, inside: np.ndarray, y: np.ndarray, ridge: float = 1e-2,
                     iters: int = 30) -> Dict[str, np.ndarray]:
    """MAP of the binary cast-footprint law on pooled calls: logit = c_side + rows . a (real a)."""
    n, m = rows.shape
    X = np.column_stack([inside.astype(float), (~inside).astype(float), rows])
    beta = np.zeros(m + 2)
    reg = np.r_[1e-6, 1e-6, np.full(m, ridge)]
    for _ in range(iters):
        z = X @ beta
        p = 1.0 / (1.0 + np.exp(-z))
        H = X.T @ (X * (p * (1 - p))[:, None]) + np.diag(reg)
        step = np.linalg.solve(H, X.T @ (y - p) - reg * beta)
        beta += step
        if np.max(np.abs(step)) < 1e-8:
            break
    return {"c": beta[:2], "a": beta[2:]}


def logloss(p, y):
    p = np.clip(p, 1e-12, 1 - 1e-12)
    return float(-np.mean(y * np.log(p) + (1 - y) * np.log(1 - p)))


def brier(p, y):
    return float(np.mean((p - y) ** 2))


# ------------------------------------------------------------------------------------ online per-umpire paired field


def sequences(d):
    order = np.lexsort((d["pitch"], d["pa"], d["start"], d["umpire"]))
    ump = d["umpire"][order]
    uniq, slot = np.unique(ump, return_inverse=True)
    step = np.zeros(len(order), dtype=np.int64)
    starts = np.r_[0, np.flatnonzero(np.diff(slot)) + 1]
    for s, e in zip(starts, np.r_[starts[1:], len(order)]):
        step[s:e] = np.arange(e - s)
    days = d["date"][order]
    dd = np.array([np.datetime64(f"{x // 10000:04d}-{x // 100 % 100:02d}-{x % 100:02d}") for x in days])
    gap = np.zeros(len(order))
    gap[1:] = (dd[1:] - dd[:-1]).astype("timedelta64[D]").astype(float)
    gap[starts] = 0.0
    return {"order": order, "slot": slot, "step": step, "n_ump": len(uniq), "gap": gap, "umpires": uniq}


def run_online(con: Construction, league, rows, inside, home, y, seq, prm, telemetry=None):
    """Batched over umpires; each umpire's call k is predicted, then written back.

    State per umpire: complex deviation w (L eigen-coordinates) stacked as z = [Re w, Im w] in R^{2m},
    covariance P in R^{2m x 2m}. prm keys: gamma, lam, th, q (process), p0 (prior var), c_pitch,
    phase (bool), gate (bool), persistent (bool), eta (fixed gain when not persistent).
    """
    order, slot, step, gap = seq["order"], seq["slot"], seq["step"], seq["gap"]
    m = len(con.cells)
    V, mu = con.V, con.mu
    Re0 = rows @ league["a"] + np.where(inside, league["c"][0], league["c"][1])   # league field reading
    Hrow = rows @ V                                                                 # rows in eigen-coords
    nU = seq["n_ump"]
    two = 2 * m if prm["phase"] else m
    z = np.zeros((nU, two))
    P = np.tile(np.eye(two) * prm["p0"], (nU, 1, 1))
    active = np.zeros((nU, m), dtype=bool)
    gate_vec_cache = None
    T = int(step.max()) + 1
    rbs = np.argsort(step, kind="stable")
    bounds = np.searchsorted(step[rbs], np.arange(T + 1))
    pred = np.empty(len(order))
    rate_re = prm["gamma"] + prm["lam"] * mu
    rate_im = prm["th"] * mu if prm["phase"] else np.zeros_like(mu)
    for k in range(T):
        idx = order[rbs[bounds[k]:bounds[k + 1]]]
        pos = rbs[bounds[k]:bounds[k + 1]]
        u = slot[pos]
        dtau = gap[pos] + prm["c_pitch"]
        # --- coherent propagation in classical time (paired bridge, K_H with H = th L, damping lam L)
        decay = np.exp(-np.outer(dtau, rate_re))
        if prm["phase"]:
            c, s = decay * np.cos(np.outer(dtau, rate_im)), decay * np.sin(np.outer(dtau, rate_im))
            zr, zi = z[u, :m], z[u, m:]
            z[u, :m], z[u, m:] = c * zr + s * zi, -s * zr + c * zi
            # P <- T P T^T with T = [[C, S], [-S, C]] (block-diagonal rotations): O(m^2) per umpire
            Pu = P[u]
            A11, A12, A21, A22 = Pu[:, :m, :m], Pu[:, :m, m:], Pu[:, m:, :m], Pu[:, m:, m:]
            C, Sn = c[:, :, None], s[:, :, None]
            Ct, St = c[:, None, :], s[:, None, :]
            T11 = C * Ct * A11 + C * St * A12 + Sn * Ct * A21 + Sn * St * A22
            T12 = -C * St * A11 + C * Ct * A12 - Sn * St * A21 + Sn * Ct * A22
            T22 = St * Sn * A11 - Sn * Ct * A12 - C * St * A21 + C * Ct * A22
            P[u, :m, :m], P[u, :m, m:], P[u, m:, :m], P[u, m:, m:] = T11, T12, np.transpose(T12, (0, 2, 1)), T22
        else:
            z[u] *= decay
            P[u] *= decay[:, :, None] * decay[:, None, :]
        if prm["persistent"]:
            P[u] += (prm["q"] * dtau)[:, None, None] * np.eye(two)[None]
        # --- L2 gate: an umpire's deviation reads and writes only through cells it has expressed at
        h = Hrow[idx].copy()                                     # (b, m) eigen-coordinate rows
        if prm["gate"]:
            act = active[u] | (np.arange(m)[None, :] == home[idx][:, None])
            h = (rows[idx] * act) @ V
            active[u] = act
        hfull = np.concatenate([h, np.zeros_like(h)], 1) if prm["phase"] else h
        zr = np.einsum("bi,bi->b", hfull, z[u])
        p = 1.0 / (1.0 + np.exp(-(Re0[idx] + zr)))
        pred[idx] = p
        # --- cast-footprint write-back through the same row (R-025 persistent law)
        yy = y[idx]
        if prm["persistent"]:
            Ph = np.einsum("bij,bj->bi", P[u], hfull)
            w = p * (1 - p)
            den = 1.0 + w * np.einsum("bi,bi->b", hfull, Ph)
            P[u] = P[u] - (w / den)[:, None, None] * Ph[:, :, None] * Ph[:, None, :]
            z[u] += Ph * ((yy - p) / den)[:, None]
        else:
            z[u] += prm["eta"] * hfull * (yy - p)[:, None]
    if telemetry is not None:
        telemetry["final_state_norm"] = float(np.linalg.norm(z))
        telemetry["active_fraction"] = float(active.mean()) if prm["gate"] else 1.0
        telemetry["imag_norm"] = float(np.linalg.norm(z[:, m:])) if prm["phase"] else 0.0
    return pred, z
